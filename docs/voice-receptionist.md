# Réceptionniste vocal IA : contrats des outils n8n

L'agent vocal (`agent.py`, non publié dans ce dépôt) répond au téléphone. Pendant l'appel, il appelle trois webhooks n8n qui lui servent d'outils. Ce document décrit leurs contrats et les choix de conception.

```mermaid
sequenceDiagram
    autonumber
    participant A as Appelant
    participant V as Agent vocal (agent.py)
    participant C as n8n · Client connu
    participant G as n8n · Agenda
    participant M as n8n · Fiche de message
    participant O as Microsoft 365<br/>(liste + agenda)
    A->>V: Appel entrant
    V->>C: POST numero
    C->>O: Lecture de la liste des clients
    C-->>V: connu : oui / non
    alt Client connu
        V-->>A: Transfert vers un humain
    else Prise de message
        V->>G: POST action=creneaux
        G->>O: Lecture des plages occupées
        G-->>V: créneaux libres
        A->>V: Choix d'un créneau
        V->>G: POST action=reserver
        G->>O: Revérification puis création « À CONFIRMER »
        G-->>V: a_confirmer / creneau_pris
        V->>M: POST fiche de fin d'appel
        M-->>V: recu : true
        M->>M: Alerte Telegram + e-mail
    end
```

Tous les webhooks exigent l'en-tête `X-Receptionniste-Secret`.

## 1. `POST /webhook/receptionniste-client`

Indique si l'appelant fait partie des clients à transférer.

| Requête | Réponse |
|---|---|
| `{ "numero": "+33 6 00 00 00 00" }` | `{ "ok": true, "connu": true, "lignes": 42 }` |
| Numéro absent ou trop court | `{ "ok": true, "connu": false, "raison": "numero_absent" }` |
| Liste illisible | `{ "ok": false, "connu": false, "raison": "liste_illisible" }` |

**Choix de conception**
- Les numéros sont normalisés (chiffres seuls, `+33` / `0033` ramenés à `0`) avant la comparaison.
- La réponse ne contient **ni le numéro ni le nom** du client : uniquement oui ou non.
- Les exécutions ne sont pas conservées dans n8n, car elles contiendraient les numéros des appelants.
- Timeout de 4 s et `continueOnFail` : un incident Microsoft 365 ne bloque pas l'appel.

## 2. `POST /webhook/receptionniste-agenda`

Propose des créneaux et en réserve un, de façon provisoire.

**Règles** (regroupées dans un seul nœud) : créneaux de 30 min, de 9 h à 18 h, pas avant J+2 ouvrés, 8 jours ouvrés proposés, jours fériés exclus.

| Action | Requête | Réponse |
|---|---|---|
| Lister | `{ "action": "creneaux" }` | `{ "ok": true, "duree_minutes": 30, "jours": [{ "date": "…", "libelle": "lundi 7 décembre", "libres": ["09:00", "09:30"] }] }` |
| Réserver | `{ "action": "reserver", "debut": "…T10:00:00", "nom": "…", "numero": "…", "motif": "…" }` | `{ "ok": true, "etat": "a_confirmer", "libelle": "…" }` ou `{ "ok": false, "raison": "creneau_pris" }` |
| Refus de validation | — | `raison` : `creneau_illisible`, `jour_non_propose`, `heure_hors_grille`, `hors_horaires` |

**Choix de conception**
- **Revérification avant écriture** : le créneau est contrôlé une seconde fois au moment de la réservation, pour couvrir le cas où il a été pris pendant l'appel.
- **Réservation provisoire** : l'événement est créé en `tentative`, avec l'objet « À CONFIRMER » et un rappel 15 min avant. Un humain garde la décision finale.
- **Minimisation** : seules les heures des rendez-vous existants sont lues, jamais leur objet.
- Les champs saisis sont tronqués (nom 60, numéro 30, motif 300 caractères).

## 3. `POST /webhook/receptionniste-message`

Reçoit la fiche de fin d'appel et prévient le destinataire.

```json
{
  "date": "…",
  "nom_epele": ["D", "U", "P", "O", "N", "T"],
  "nom_entendu": "Dupont",
  "numero": "06…",
  "demande": "Rappel au sujet d'un devis",
  "rendez_vous": { "etat": "reserve", "debut": "…", "libelle": "…" },
  "valide": "oui",
  "alertes": ["Numéro répété différemment"],
  "texte": "Transcription complète"
}
```

| `rendez_vous.etat` | Message envoyé |
|---|---|
| `reserve` | Réservé dans l'agenda, à confirmer |
| `pris` | Non réservé : créneau pris entre-temps |
| `echec` | Non réservé : agenda injoignable |
| `retenu` | Non réservé : créneau retenu pendant l'appel, à confirmer avec l'appelant |

**Choix de conception**
- **Nom épelé contre nom entendu** : la reconnaissance vocale se trompe souvent sur les noms propres, donc l'agent fait épeler le nom et les deux versions sont transmises.
- Les **alertes** remontent en tête du message (« À VÉRIFIER AVANT DE RAPPELER »).
- Accusé de réception immédiat, puis Telegram et e-mail en parallèle, avec relance automatique ; un échec Telegram n'empêche pas l'envoi de l'e-mail.
- La fiche est aussi conservée localement côté agent, même si l'envoi échoue.
