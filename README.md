# DevOps Appointment – időpontfoglaló mini alkalmazás

Egyszerű Flask + SQLite webalkalmazás, GitHub Actions CI/CD pipeline-nal és Docker-alapú Render telepítéssel.

## Funkciók

- Új időpont foglalása névvel és dátummal
- Foglalások listázása
- Foglalás törlése
- Ütköző foglalások tiltása
- `/health` egészségellenőrző végpont

## Futtatás Windows alatt

PowerShellben, a projekt gyökérmappájában:

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
python run.py
```

Böngésző: http://127.0.0.1:5000

Tesztelés:

```powershell
pytest -v
```

## Futtatás Dockerrel

```powershell
docker build -t devops-appointment .
docker run --rm -p 10000:10000 devops-appointment
```

Böngésző: http://localhost:10000

## GitHub repository

```powershell
git init
git add .
git commit -m "Initial DevOps Appointment application"
git branch -M main
git remote add origin https://github.com/SAJAT_FELHASZNALO/devops-appointment.git
git push -u origin main
```

A `remote add` parancsban cseréld ki a `SAJAT_FELHASZNALO` részt a saját GitHub-felhasználónevedre.

## GitHub Actions + Render CI/CD

1. Hozz létre egy Render Web Service-t, és csatlakoztasd ehhez a GitHub repositoryhoz.
2. A Render szolgáltatásnál a Runtime/Language értéke legyen **Docker**.
3. Kapcsold ki a Render automatikus deploy funkcióját, hogy csak a sikeres GitHub Actions pipeline indítsa a telepítést.
4. A Render szolgáltatás Settings oldalán keresd meg a Deploy Hook URL-t.
5. GitHub repository → Settings → Secrets and variables → Actions → New repository secret.
6. Secret neve: `RENDER_DEPLOY_HOOK_URL`; értéke a Render Deploy Hook URL.
7. Pusholj egy commitot a `main` branchre.

A pipeline sorrendje:
- `test`: pytest automatikus tesztek
- `docker-build`: Docker image build ellenőrzése
- `deploy`: Render deploy hook meghívása, kizárólag sikeres előző jobok után

A deploy hook a GitHub commit SHA-ját is átadja, így a Render a pipeline-t indító commitot telepíti.

## Adatbázis-megjegyzés

Az alapértelmezett SQLite adatbázis a konténer `/tmp` könyvtárába kerül. Ez bemutatóhoz megfelelő, de a Render alapértelmezett fájlrendszere nem tartós: újratelepítéskor az adatbázis elveszhet. Tartós üzemi adatokhoz PostgreSQL vagy megfelelően konfigurált tartós lemez szükséges.

## Definition of Done ellenőrzőlista

- [ ] A GitHub repository tartalmazza a forráskódot
- [ ] A GitHub Actions teszt job sikeres
- [ ] A Docker build job sikeres
- [ ] A Render deploy sikeres
- [ ] A weboldal URL-je megnyitható
- [ ] Új foglalás rögzíthető
- [ ] A dupla foglalás elutasításra kerül
- [ ] A foglalás törölhető
- [ ] A `/health` végpont HTTP 200 választ ad
