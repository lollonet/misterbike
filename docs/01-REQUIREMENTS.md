# MisterBike Roma - Requirements

## Functional Requirements

### FR-01: Homepage
- Hero section con immagine Caffarella/MTB
- 4 card servizi principali (Officina, Noleggio, Scuola, Catalogo)
- CTA principale: WhatsApp
- Sezione marchi (Transition, Tribe Distribution)
- Google Reviews widget
- Instagram feed (ultimi 6 post)

### FR-02: Officina
- Lista servizi (tagliando, riparazioni, setup, bike fitting)
- Prezzi indicativi
- Form prenotazione:
  - Nome, telefono, email
  - Tipo bici (MTB, Road, Gravel, E-bike, Altro)
  - Tipo intervento (dropdown)
  - Descrizione problema
  - Date preferite (3 slot)
  - Urgenza (normale/urgente)
- Conferma via email

### FR-03: Noleggio
- Griglia bici disponibili (~6)
  - Foto, modello, taglia, prezzo giorno/weekend
- **Calendario disponibilità** (must-have)
  - Vista mensile
  - Colori: verde=disponibile, rosso=prenotata
- Form prenotazione:
  - Bici selezionata
  - Data inizio/fine
  - Nome, telefono
  - Esperienza (principiante/intermedio/esperto)
- No pagamento online, conferma manuale

### FR-04: Scuola MTB
**Corsi a calendario:**
- Lista corsi prossimi (data, livello, posti)
- Livelli: Base, Intermedio, Avanzato, Kids
- Descrizione, durata, prezzo
- Bottone "Prenota posto"

**Corsi su richiesta:**
- Form richiesta lezione privata/gruppo
- Selezione livello
- Numero partecipanti
- Date preferite

### FR-05: Percorsi
- 3-5 percorsi nel Parco Caffarella
- Per ogni percorso:
  - Nome, difficoltà (facile/medio/difficile)
  - Lunghezza km, dislivello
  - Mappa interattiva (embed Komoot o GPX viewer)
  - Download traccia GPX
  - Foto gallery

### FR-06: Catalogo
- Categorie: MTB, Accessori, Abbigliamento, Ricambi
- Griglia prodotti con foto, nome, prezzo
- Click → dettaglio (no carrello)
- CTA: "Vieni in negozio" o "Chiedi info WhatsApp"

### FR-07: Chi Siamo
- Storia del negozio
- Team (foto + bio breve)
- Certificazioni/autorizzazioni marchi
- Gallery negozio/officina

### FR-08: Contatti
- Indirizzo + Google Maps embed
- Orari (fissi)
- Telefono, email, WhatsApp
- Form contatto generico
- Link social (Instagram)

### FR-09: Elementi globali
- WhatsApp floating button (sempre visibile)
- Header: logo + menu + CTA
- Footer: contatti, orari, social, privacy
- Mobile responsive (priorità mobile)

---

## Non-Functional Requirements

### NFR-01: Performance
- Tempo caricamento < 3s (mobile 4G)
- Immagini ottimizzate (WebP, lazy load)
- Cache browser attiva

### NFR-02: SEO
- Meta title/description per ogni pagina
- Schema.org LocalBusiness
- Sitemap XML
- URL parlanti (/noleggio-bici-roma/)

### NFR-03: Accessibilità
- Contrasto colori WCAG AA
- Alt text immagini
- Navigazione da tastiera

### NFR-04: Sicurezza
- HTTPS obbligatorio
- Form con protezione spam (reCAPTCHA o honeypot)
- Backup automatico settimanale

### NFR-05: Manutenibilità
- WordPress con tema child
- Documentazione plugin usati
- Accesso admin per cliente

---

## Vincoli

| Vincolo | Valore |
|---------|--------|
| Budget hosting | ~€100/anno |
| Timeline | 2-3 settimane |
| Gestore | Non tecnico (smanettone) |
| CMS | WordPress |
| Hosting | Siteground o equivalente |
| Dominio | misterbikeroma.it (esistente) |
