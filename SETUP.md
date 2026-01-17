# MisterBike - Setup su Raspberry

## Prerequisiti
- Docker + Docker Compose installati
- Dominio mrbike.cldllt.it pointing a Raspberry

## Quick Start

### 1. Sul tuo PC (dove hai i file)
```bash
cd /Users/claudio/Code/misterbike
chmod +x setup-raspberry.sh
```

### 2. Sul Raspberry (SSH)
```bash
# Se SSH disponibile:
ssh user@raspberry.local

# Oppure copia file manualmente
cd ~/
mkdir -p mrbike-docker
# Copia docker-compose.yml in ~/mrbike-docker/
```

### 3. Avvia i container
```bash
cd ~/mrbike-docker
docker-compose up -d

# Aspetta ~30 secondi
docker-compose logs -f
```

### 4. Setup WordPress
- Vai a `http://mrbike.cldllt.it:8080`
- Completa wizard setup
- Username/password ricordare!

## Installazione Plugin Essenziali

Nel backend WordPress (after login):

```
1. Elementor Free
2. WPForms Lite
3. Simply Schedule Appointments
4. Yoast SEO
5. Smash Balloon Instagram Feed
6. Widget for Google Reviews
7. WP Google Maps
8. UpdraftPlus
9. WP WhatsApp Chat (o simile)
```

## Accesso Database

```bash
# Dentro Raspberry:
docker-compose exec db mysql -u wordpress -p wordpress

# Password: wordpresspass
```

## File Structure

```
~/mrbike-docker/
├── docker-compose.yml
├── mysql_data/        (auto-creato)
└── wordpress_data/    (auto-creato)
```

## Troubleshooting

**Porta 8080 occupata?**
```bash
# Modifica docker-compose.yml
# Cambia: "8080:80" → "8081:80"
```

**MySQL non si connette?**
```bash
docker-compose logs db
```

**Clearare tutto e ricominciare?**
```bash
docker-compose down -v
docker-compose up -d
```
