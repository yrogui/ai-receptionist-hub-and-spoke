# 📋 Template à remplir — Informations pratiques cabinet

**À destination de Dr Claire MARTIN et Dr BERNARD**

Ce document liste toutes les informations spécifiques au cabinet que notre assistant virtuel (chatbot) utilisera pour répondre aux patients. Chaque question ci-dessous correspond à un champ utilisé par l'IA.

**Instructions** :
- Répondez simplement dans les espaces prévus
- Si une question ne s'applique pas, indiquez "non concerné" ou "à ne pas mentionner"
- Pour les informations sensibles que vous préférez ne pas divulguer au chatbot, indiquez "contacter le cabinet"
- Une fois rempli, ce document sera converti en contenu RAG et ré-ingéré dans la base

**Temps estimé de remplissage** : 20-30 minutes

---

## 1. INFORMATIONS DE CONTACT

### `CABINET_TELEPHONE`
Numéro de téléphone principal du cabinet (affiché publiquement sur le site et donné par le chatbot) :

```
Réponse : _________________________________
```

### `CABINET_EMAIL_PUBLIC`
Email public de contact (si différent de `contact@example.com`) :

```
Réponse : _________________________________
```

### `CABINET_LIGNE_URGENCE`
Y a-t-il une ligne ou procédure spécifique pour les urgences en journée (différente de la ligne principale) ?

```
Réponse : _________________________________
```

---

## 2. ACCÈS ET STATIONNEMENT — `CABINET_PARKING`

### Comment se gare-t-on au cabinet ?
- [ ] Parking privé dédié (combien de places ?)
- [ ] Stationnement gratuit dans la rue
- [ ] Stationnement payant à proximité
- [ ] Autre / précisions :

```
Réponse détaillée : _________________________________
_____________________________________________________
```

### Y a-t-il une zone dépose-minute ?

```
Réponse : _________________________________
```

---

## 3. TRANSPORT EN COMMUN — `CABINET_TRANSPORT_COMMUN`

### Les patients viennent majoritairement de quelles villes/zones ?

```
Réponse : _________________________________
```

### Quelle est la gare SNCF la plus proche et son temps de trajet ?

```
Réponse : _________________________________
```

### Y a-t-il une ligne de bus ou un service de transport à la demande desservant le cabinet ?

```
Réponse : _________________________________
```

---

## 4. ACCESSIBILITÉ PMR — `CABINET_ACCESSIBILITE_PMR`

### Le cabinet est-il accessible aux personnes à mobilité réduite ?
- [ ] Accessible plain-pied
- [ ] Marche(s) à l'entrée (combien ?)
- [ ] Ascenseur
- [ ] Autre :

```
Réponse : _________________________________
```

### Y a-t-il des sanitaires adaptés PMR ?

```
Réponse : _________________________________
```

### Le fauteuil dentaire permet-il les transferts depuis un fauteuil roulant ?

```
Réponse : _________________________________
```

### Conseil à donner aux patients PMR avant leur venue ?

```
Réponse : _________________________________
```

---

## 5. ÉQUIPEMENT TECHNIQUE — `CABINET_EQUIPEMENT`

> Ces informations permettent au chatbot de répondre précisément aux patients qui demandent "avez-vous un scanner 3D ?" ou "faites-vous des implants sur place ?".

### Imagerie disponible au cabinet :
- [ ] Radiographies rétro-alvéolaires numériques (capteurs intra-oraux)
- [ ] Radiographie panoramique numérique sur place
- [ ] Panoramique en externe (adressage vers radiologie)
- [ ] Cone beam / CBCT 3D sur place
- [ ] Cone beam en externe (adressage)
- [ ] Caméra intra-orale pour photos
- [ ] Scanner 3D d'empreinte (empreinte optique)

### Stérilisation :
- [ ] Autoclave classe B aux normes européennes
- [ ] Autre (précisez) :

```
Réponse autre équipement notable : _________________________________
```

### Proposez-vous le MEOPA (gaz euphorisant pour patients anxieux) ?
- [ ] Oui, disponible
- [ ] Non
- [ ] Adressage vers confrère si besoin

```
Réponse / précisions : _________________________________
```

### Autres équipements dont vous voulez que le chatbot parle ?

```
Réponse : _________________________________
_____________________________________________________
```

---

## 6. ÉQUIPE — `CABINET_EQUIPE`

### Composition complète de l'équipe :
- Dr Claire MARTIN — chirurgien-dentiste
- Dr BERNARD — chirurgien-dentiste
- [ ] Assistante(s) dentaire(s) — combien ? :
- [ ] Secrétaire / réceptionniste :
- [ ] Autre personnel :

```
Précisions : _________________________________
```

### Le chatbot peut-il mentionner les prénoms des autres membres de l'équipe ou seulement les praticiens ?

```
Réponse : _________________________________
```

---

## 7. MUTUELLES ET TIERS PAYANT — `CABINET_MUTUELLES_PARTENAIRES`

### Le cabinet pratique-t-il le tiers payant mutuelle (pas d'avance de frais) avec :
- [ ] Oui sur toutes les mutuelles (aucune avance)
- [ ] Sur certaines mutuelles uniquement (voir liste ci-dessous)
- [ ] Non, seulement tiers payant Sécu

### Si "sur certaines" : liste des mutuelles ou réseaux de soins avec tiers payant pratiqué :
(Harmonie Mutuelle, MGEN, Santéclair, Carte Blanche, Itelis, Kalixia, Almerys, Viamedis, SP Santé, etc.)

```
Liste : _________________________________
_____________________________________________________
_____________________________________________________
```

### Cas spécifiques pris en charge à 100% (que vous acceptez au cabinet) :
- [ ] CSS (ex-CMU-C)
- [ ] AME (Aide Médicale d'État)
- [ ] ALD
- [ ] Maternité
- [ ] Accident du travail / maladie pro

```
Restrictions éventuelles : _________________________________
```

---

## 8. MOYENS DE PAIEMENT — `CABINET_MOYENS_PAIEMENT`

### Moyens de paiement acceptés au cabinet :
- [ ] Carte bancaire (sans contact, avec contact)
- [ ] Chèque bancaire
- [ ] Espèces (jusqu'à 1 000 € limite légale)
- [ ] Virement bancaire
- [ ] Autre (Apple Pay, Google Pay, etc.) :

### Cartes étrangères acceptées ?

```
Réponse : _________________________________
```

---

## 9. FACILITÉS DE PAIEMENT — `CABINET_FACILITES_PAIEMENT`

### Pour les gros traitements (implants, prothèses multiples, orthodontie) :
- [ ] Paiement en 2-3 fois sans frais (seuil de montant ?)
- [ ] Paiement en plusieurs mensualités (conditions ?)
- [ ] Acompte à la signature du devis + solde à la pose (pourcentage ?)
- [ ] Partenariat avec un organisme de crédit santé (lequel ?)
- [ ] Autre :

```
Conditions précises : _________________________________
_____________________________________________________
```

### À partir de quel montant proposez-vous un étalement ?

```
Réponse : _________________________________
```

---

## 10. ORIENTATION URGENCE — `CABINET_URGENCES`

### Le cabinet accepte-t-il les urgences de NOUVEAUX patients (non encore suivis) ?
- [ ] Oui, systématiquement
- [ ] Oui, selon disponibilités
- [ ] Non (patients du cabinet uniquement)

```
Précisions : _________________________________
```

### En cas d'urgence hors heures d'ouverture, quelle est votre consigne ?
- [ ] Appeler le 15 (SAMU) pour orientation vers dentiste de garde
- [ ] Appeler SOS Dentaire (vérifier le numéro : 01 00 00 00 00 ?)
- [ ] Urgences hospitalières (quel établissement ? Chartres, Dreux, autre ?)
- [ ] Autre procédure :

```
Consigne précise : _________________________________
_____________________________________________________
```

### Centre hospitalier de référence pour urgences graves :

```
Réponse : _________________________________
```

---

## 11. RÉPARTITION MARTIN / BERNARD — à confirmer

Nous avons supposé la répartition suivante dans le RAG :

**Dr MARTIN — esthétique, soins conservateurs, endodontie**
- Blanchiment dentaire, facettes, composites esthétiques
- Soins de caries, dévitalisations
- Détartrages, contrôles
- Orthodontie invisible adulte (aligneurs)

**Dr BERNARD — prothèse, implantologie, chirurgie**
- Implants dentaires
- Couronnes, bridges, prothèses amovibles
- Extractions (y compris dents de sagesse)
- Chirurgie pré-implantaire (greffes)

### Cette répartition est-elle correcte ?
- [ ] Oui, validée
- [ ] À ajuster (précisez ci-dessous)

```
Corrections éventuelles : _________________________________
_____________________________________________________
```

### Y a-t-il des actes que vous préférez que le chatbot ne mentionne PAS (parce que non pratiqués au cabinet, ou adressés ailleurs) ?

Par exemple : All-on-4/6, chirurgie parodontale complexe, orthodontie enfant, MEOPA, etc.

```
Actes à retirer : _________________________________
_____________________________________________________
```

---

## 12. HORAIRES — confirmation

Actuellement dans le RAG :
- Lundi : 9h - 19h
- Mardi : 9h - 19h
- Mercredi : 9h - 19h
- Jeudi : 9h - 19h
- Vendredi : 9h - 19h
- Samedi : 9h - 13h
- Dimanche : fermé

### Ces horaires sont-ils exacts ?
- [ ] Oui
- [ ] Non, corrections :

```
Horaires corrigés : _________________________________
```

### Y a-t-il des jours spécifiques de fermeture prévisibles (congés annuels, jours de formation) ?

```
Réponse : _________________________________
```

### Pause déjeuner (le cabinet est-il vraiment ouvert en continu ou y a-t-il une coupure méridienne) ?

```
Réponse : _________________________________
```

---

## 13. QUESTIONS OUVERTES

### Y a-t-il des choses que vous aimeriez que le chatbot sache mais qui ne sont pas couvertes par les questions ci-dessus ?

```
Réponse : _________________________________
_____________________________________________________
_____________________________________________________
```

### Y a-t-il au contraire des sujets sensibles sur lesquels vous préférez que le chatbot ne s'étende pas et oriente vers un appel au cabinet ?

```
Réponse : _________________________________
_____________________________________________________
```

### Positionnement du cabinet — comment voulez-vous que le chatbot présente le cabinet en 1-2 phrases ?
(Cela guidera le ton général des réponses)

Exemples :
- "Cabinet familial, ambiance chaleureuse, proximité avec les patients"
- "Cabinet moderne avec technologie de pointe"
- "Cabinet spécialisé en soins esthétiques et implantologie"
- Autre

```
Réponse : _________________________________
_____________________________________________________
```

---

## 14. RESPONSABILITÉ LÉGALE

### Validation globale
En remplissant ce document, vous validez que les informations fournies peuvent être utilisées par l'assistant virtuel du cabinet pour répondre à des questions de patients potentiels.

**Signature Dr Claire MARTIN** : ________________________  **Date** : ____________

**Signature Dr BERNARD** : ________________________  **Date** : ____________

---

## ✅ Une fois rempli

Transmettez ce document à Yanis (votre cousin). Il :
1. Remplace les placeholders dans le RAG
2. Ré-ingère le fichier `06_infos_pratiques.md` via le workflow n8n `RAG Update Single File`
3. Change le statut des documents de `placeholders` à `validated` dans le frontmatter
4. Le chatbot répond désormais avec vos informations exactes

**Aucune information fournie ici ne sera exposée publiquement sans votre accord.** Elle sert uniquement à alimenter le chatbot intelligent du cabinet.

---

*Document généré par Claude le 24 avril 2026 pour Agence Démo — Cabinet Dentaire Dr Martin & Dr Bernard*
