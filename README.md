# Réceptionniste IA : architecture hub & spoke

> Un assistant IA unique pour tous les canaux d'une petite structure : chat du site, e-mail, Telegram et téléphone. Un « cerveau » n8n partagé (agent LLM, mémoire, RAG Supabase) reçoit les messages des différents canaux, qualifie les demandes et alimente le CRM. Démonstration sur un cabinet dentaire fictif.

**Segment portfolio :** AI Receptionist · **Auteur :** Yassine Rogui · [expertiax.com](https://expertiax.com)

> Toutes les données (cabinet, praticiens, adresse, numéros) sont fictives. Les workflows sont des exports réels, assainis avec [`tools/sanitize_n8n.py`](tools/sanitize_n8n.py).

---

## Le problème

Une petite structure reçoit des demandes sur plusieurs canaux, avec les mêmes questions et des réponses incohérentes d'un canal à l'autre. Les demandes à forte valeur (urgence, nouveau patient, devis) se perdent dans le flux.

## L'architecture

```mermaid
flowchart LR
    subgraph Canaux["Canaux (spokes)"]
        W[Chat du site<br/>webhook]
        E[E-mail<br/>Outlook]
        T[Telegram]
        V[Téléphone<br/>agent vocal]
    end
    subgraph Hub["Cerveau partagé (hub)"]
        N[Normalisation] --> A[Agent LLM<br/>gpt-4o-mini · T 0.4]
        A <--> M[Mémoire<br/>conversation]
        A <--> R[(RAG Supabase<br/>pgvector)]
    end
    W & E & T -->|Execute Workflow| N
    A --> Q{Demande à<br/>forte valeur ?}
    Q -->|oui| X[Extraction LLM<br/>motif · urgence · créneau] --> CRM[(CRM Notion)] & AL[Alerte Telegram]
    V -->|outils HTTP| TL[Client connu · Agenda · Fiche de message]
    RES[Webhook Réservation] --> CRM
```

| Composant | Fichier | Rôle |
|---|---|---|
| Hub IA | `workflows/brain-hub-ia.json` | Agent unique : prompt système, mémoire, RAG utilisé comme outil, triage scripté |
| Ingestion RAG | `workflows/brain-rag-ingestion.json` | Récupère le corpus Markdown, découpe par fiche, extrait les métadonnées YAML, vectorise |
| Réservation | `workflows/brain-reservation.json` | Demande de rendez-vous : e-mail au cabinet, accusé au patient, CRM, alerte |
| Spoke chat | `workflows/spoke-chatbot-site.json` | Widget du site → hub → réponse ; qualification si la demande a de la valeur |
| Spoke e-mail | `workflows/spoke-email.json` | Boîte Outlook → hub → réponse automatique, avec filtre anti-boucle |
| Spoke Telegram | `workflows/spoke-telegram.json` | Bot Telegram → hub → réponse |
| Réceptionniste vocal | [`docs/voice-receptionist.md`](docs/voice-receptionist.md) | Contrats des trois outils n8n appelés en cours d'appel |

## Choix d'architecture

| Décision | Raison | Contrepartie |
|---|---|---|
| **Un seul hub, plusieurs spokes** | Une seule base de connaissances et un seul prompt : même réponse sur tous les canaux, et ajouter un canal ne prend que quelques nœuds | Le hub devient critique : il faut une supervision des erreurs |
| **RAG utilisé comme outil par l'agent** | L'agent ne consulte la base que lorsqu'il en a besoin, ce qui économise des tokens | Dépend de la qualité de la description de l'outil |
| **Corpus en Markdown avec en-têtes YAML** | Lisible et modifiable par le client, versionné, métadonnées (catégorie, praticien) filtrables | Format à respecter strictement : voir le [modèle](rag/corpus-example/00_template_fiche_cabinet.md) |
| **Qualification déclenchée seulement sur les demandes à valeur** | La seconde passe LLM d'extraction ne coûte que lorsqu'elle sert | Le seuil de « valeur » doit être ajusté |
| **Réponses médicales encadrées** | Triage scripté, renvoi vers le 15 en cas d'urgence vitale, aucun diagnostic | Certaines questions sont volontairement redirigées vers un humain |
| **Entrées assainies à chaque étape** | HTML et scripts retirés des e-mails, texte normalisé et tronqué avant la seconde passe LLM, adresses `noreply` et propres à la structure ignorées (anti-boucle) | Le contexte au-delà de 2 000 caractères est perdu |

## Mettre en place

1. **Supabase** : exécuter [`rag/supabase-setup.sql`](rag/supabase-setup.sql) (pgvector, table, index, fonction `match_documents`).
2. **Corpus** : remplir le [modèle de fiche](rag/corpus-example/00_template_fiche_cabinet.md) (voir l'[extrait de FAQ](rag/corpus-example/02_faq_generale_extrait.md)), le publier, puis lancer `brain-rag-ingestion`.
3. **n8n** : importer `brain-hub-ia`, recréer les credentials (OpenAI, Supabase), activer et noter son identifiant.
4. Importer les spokes et renseigner l'identifiant du hub dans chaque nœud `Call Hub`.
5. Activer un workflow de supervision des erreurs (voir [auto-n8n-workflows](https://github.com/yrogui/auto-n8n-workflows)).

## Stack

n8n · OpenAI (`gpt-4o-mini`, `text-embedding-3-small`) · Supabase pgvector · Notion · Microsoft Outlook / Graph · Telegram
