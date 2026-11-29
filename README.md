# DevOps projekt – Hello DevOps

## 1. A projekt bemutatása

A projekt célja a DevOps szemlélet és a hozzá kapcsolódó technológiák gyakorlati bemutatása egy egyszerű Vue.js és Vite alapú webalkalmazáson keresztül.

A projekt során megvalósításra került az alkalmazás verziókezelése, konténerizációja, automatizált buildelése, infrastruktúrájának kezelése, valamint felhőalapú telepítése.

A projekt kiegészítéseként Kubernetes segítségével több alkalmazáspéldány futtatása és skálázása is megvalósult.

## 2. Felhasznált technológiák

- **Vue.js 3 és Vite** – webalkalmazás fejlesztése
- **Git és GitHub** – verziókezelés és forráskód-tárolás
- **Docker** – konténerizáció
- **Docker Hub** – Docker image tárolása
- **GitHub Actions** – automatizált CI pipeline
- **Dev Container** – egységes fejlesztői környezet
- **Terraform** – Infrastructure as Code
- **Kubernetes** – konténerek vezénylése és skálázása
- **Render** – felhőalapú Continuous Deployment

## 3. Szükséges eszközök

A projekt futtatásához és kezeléséhez az alábbi eszközök szükségesek:

- Visual Studio Code
- Vue (Official) VS Code bővítmény
- Dev Containers VS Code bővítmény
- Git
- Node.js
- Docker Desktop
- Terraform
- Kubernetes és kubectl (Docker Desktop Kubernetes használatával)

## 4. Projekt indítása lokálisan

### 4.1. Repository klónozása

A projekt GitHub-repozitóriuma:

https://github.com/Verfurdo/DevOps

A repository klónozása:

```bash
git clone https://github.com/Verfurdo/DevOps.git
```

Lépj be a projekt könyvtárába:

```bash
cd DevOps
```

### 4.2. Függőségek telepítése

```bash
npm install
```

Ha az npm parancs PowerShell végrehajtási házirend miatt nem indul el, az alábbi parancs használható:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

Ezután újra kell indítani a VS Code terminált.

### 4.3. Fejlesztői webszerver indítása

```bash
npm run dev
```

Az alkalmazás alapértelmezés szerint az alábbi címen érhető el:

```text
http://localhost:5173
```

## 5. Build készítése

Az alkalmazás buildelése:

```bash
npm run build
```

A build során létrejövő fájlok a `dist` könyvtárba kerülnek.

A buildelt alkalmazás előnézetének indítása:

```bash
npm run preview
```

## 6. Docker konténerizáció

Az alkalmazás Docker segítségével konténerbe csomagolható.

### 6.1. Docker image létrehozása

A projekt gyökérkönyvtárában:

```bash
docker build -t hello-devops .
```

### 6.2. Konténer indítása

```bash
docker run -d --name hello-devops-container -p 5173:5173 hello-devops
```

### 6.3. Alkalmazás elérése

```text
http://localhost:5173
```

### 6.4. Konténer kezelése

Futó konténerek listázása:

```bash
docker ps
```

Konténer leállítása:

```bash
docker stop hello-devops-container
```

Konténer törlése:

```bash
docker rm hello-devops-container
```

## 7. Docker Hub Registry

A létrehozott Docker image a Docker Hub felületén is elérhető.

**Docker Hub repository:**

https://hub.docker.com/r/verfurdo/hello-devops

### 7.1. Image letöltése

```bash
docker pull verfurdo/hello-devops:latest
```

### 7.2. Konténer indítása Docker Hub image-ből

```bash
docker run -d --name hello-devops-container -p 5173:5173 verfurdo/hello-devops:latest
```

## 8. CI – Continuous Integration

A projektben GitHub Actions segítségével automatizált CI folyamat került kialakításra.

A workflow fájl helye:

```text
.github/workflows/ci.yml
```

A pipeline feladatai:

1. A GitHub-repozitórium forráskódjának letöltése.
2. Node.js környezet beállítása.
3. NPM függőségek telepítése.
4. Vue alkalmazás buildelése.
5. Bejelentkezés a Docker Hubra.
6. Docker image létrehozása.
7. Docker image feltöltése a Docker Hubra.

A folyamat a `main` branchre történő push esetén automatikusan elindul.

A Docker Hub hitelesítési adatai GitHub Secrets segítségével vannak tárolva:

- `DOCKER_USERNAME`
- `DOCKER_PASSWORD`

A jelszó helyett Docker Hub Access Token használata történik.

## 9. Dev Container

A projekt egységes fejlesztői környezetet is biztosít a VS Code Dev Containers segítségével.

A konfigurációs fájl:

```text
.devcontainer/devcontainer.json
```

### Szükséges eszközök

- Docker Desktop
- Visual Studio Code
- Dev Containers bővítmény

### Indítás

VS Code-ban:

1. Nyisd meg a projektet.
2. Nyomd meg a `Ctrl + Shift + P` billentyűkombinációt.
3. Válaszd ki a következő parancsot:

```text
Dev Containers: Reopen in Container
```

A konténer elindulása után a fejlesztői környezetben használható:

```bash
npm install
npm run dev -- --host 0.0.0.0
```

Az alkalmazás a VS Code által továbbított 5173-as porton érhető el.

## 10. Terraform – Infrastructure as Code

A projektben Terraform segítségével Docker infrastruktúra definiálása is megvalósult.

A Terraform konfigurációs fájl helye:

```text
terraform/main.tf
```

A konfiguráció Docker Provider használatával:

- Letölti a Docker Hubon található alkalmazás image-ét.
- Létrehozza a Docker konténert.
- Beállítja a szükséges porttovábbítást.

### 10.1. Terraform inicializálása

A Docker Desktop elindítása után lépj be a `terraform` könyvtárba:

```bash
cd terraform
```

Inicializálás:

```bash
terraform init
```

### 10.2. Terv megtekintése

```bash
terraform plan
```

### 10.3. Infrastruktúra létrehozása

```bash
terraform apply
```

A megerősítéshez írd be:

```text
yes
```

### 10.4. Alkalmazás elérése

A Terraform által létrehozott konténer a következő címen érhető el:

```text
http://localhost:5174
```

### 10.5. Infrastruktúra törlése

```bash
terraform destroy
```

A megerősítéshez írd be:

```text
yes
```

## 11. Kubernetes – Konténerek vezénylése

A projekt Kubernetes-támogatással is kiegészült.

A Kubernetes feladata a konténeres alkalmazások futtatásának, felügyeletének és skálázásának kezelése.

A fejlesztés során Docker Desktop Kubernetes és `kind` klaszter került alkalmazásra.

### 11.1. Kubernetes környezet

A Kubernetes klaszter elindítása:

1. Nyisd meg a Docker Desktop alkalmazást.
2. Lépj a Settings menübe.
3. Válaszd a Kubernetes beállításokat.
4. Engedélyezd az Enable Kubernetes opciót.
5. Klaszterprovisionálási módként válaszd a `kind` lehetőséget.
6. Kattints az Apply gombra.

A klaszter állapotának ellenőrzése:

```bash
kubectl get nodes
```

A sikeres működés esetén a node állapota:

```text
Ready
```

### 11.2. Kubernetes konfigurációs fájlok

A Kubernetes konfigurációk a projekt `kubernetes` könyvtárában találhatók:

```text
kubernetes/
├── deployment.yaml
└── service.yaml
```

**deployment.yaml**

A Deployment határozza meg az alkalmazás futtatását.

A konfiguráció a Docker Hubon tárolt image-et használja:

```text
verfurdo/hello-devops:latest
```

A beállított példányszám kezdetben kettő:

```yaml
replicas: 2
```

A Kubernetes két alkalmazáspéldányt, azaz két Podot indít el.

**service.yaml**

A Service hálózati elérést biztosít az alkalmazás Podjaihoz.

A konfiguráció NodePort típusú szolgáltatást használ.

Beállított portok:

- Konténerport: 5173
- Service port: 5173
- NodePort: 30080

### 11.3. Deployment létrehozása

A projekt gyökérkönyvtárából futtasd:

```bash
kubectl apply -f kubernetes/deployment.yaml
```

A Deployment ellenőrzése:

```bash
kubectl get deployments
```

A futó Podok listázása:

```bash
kubectl get pods
```

Sikeres működés esetén két `Running` állapotú Pod jelenik meg.

### 11.4. Service létrehozása

```bash
kubectl apply -f kubernetes/service.yaml
```

A szolgáltatások ellenőrzése:

```bash
kubectl get services
```

### 11.5. Alkalmazás elérése

A Docker Desktop `kind` klaszterében az alkalmazás eléréséhez port forwarding használható.

```bash
kubectl port-forward service/hello-devops 8080:5173
```

Ezután a böngészőben:

```text
http://localhost:8080
```

A port forwardingot futtató terminált nyitva kell hagyni az alkalmazás eléréséhez.

### 11.6. Kubernetes skálázás

A Kubernetes lehetőséget biztosít az alkalmazáspéldányok számának módosítására.

Például három példány indítása:

```bash
kubectl scale deployment hello-devops --replicas=3
```

A futó Podok ellenőrzése:

```bash
kubectl get pods
```

A példányszám visszaállítása kettőre:

```bash
kubectl scale deployment hello-devops --replicas=2
```

A Kubernetes automatikusan létrehozza vagy megszünteti a szükséges Podokat a megadott példányszám eléréséhez.

### 11.7. Kubernetes erőforrások ellenőrzése

Deployment:

```bash
kubectl get deployments
```

Podok:

```bash
kubectl get pods
```

Service-ek:

```bash
kubectl get services
```

A részletes állapot megtekintése:

```bash
kubectl describe deployment hello-devops
```

## 12. Cloud Deployment – Continuous Deployment

Az alkalmazás felhőalapú publikálása Render segítségével történt.

**Szolgáltató:** Render

**Telepítés típusa:** Static Site

**Publikus alkalmazás:**

https://devops-vue-app.onrender.com/

### 12.1. Render beállítások

A Render a GitHub-repozitóriumhoz kapcsolódik.

A fontosabb konfigurációs beállítások:

| Beállítás | Érték |
|---|---|
| Repository | Verfurdo/DevOps |
| Branch | main |
| Build Command | npm install && npm run build |
| Publish Directory | dist |
| Root Directory | Üres |

### 12.2. Automatikus telepítés

A Render automatikus deploy funkciójának segítségével a `main` branchre feltöltött módosítások után új build és telepítés indul.

A folyamat:

1. A fejlesztő módosítja az alkalmazás forráskódját.
2. A változtatások feltöltésre kerülnek GitHubra.
3. A Render letölti a legfrissebb forráskódot.
4. Lefuttatja az alkalmazás buildelését.
5. Publikálja az új verziót.

Ezzel a projektben a Continuous Deployment folyamat is megvalósult.

## 13. Repository struktúra

A projekt főbb könyvtárai és fájljai:

```text
DevOps/
│
├── .devcontainer/
│   └── devcontainer.json
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── kubernetes/
│   ├── deployment.yaml
│   └── service.yaml
│
├── terraform/
│   └── main.tf
│
├── src/
├── public/
│
├── Dockerfile
├── .dockerignore
├── .gitignore
├── README.md
├── package.json
└── vite.config.js
```

## 14. Teljes projekt

A projekt során egy egyszerű Vue.js webalkalmazáson keresztül több DevOps-technológia gyakorlati alkalmazása történt meg.

A verziókezelést Git és GitHub biztosítja, az alkalmazás konténerizációja Docker segítségével valósult meg. A GitHub Actions automatizálja az alkalmazás buildelését és a Docker image Docker Hubra történő feltöltését.

A Dev Container egységes fejlesztői környezetet biztosít, míg a Terraform segítségével infrastruktúra definiálható és hozható létre.

A Kubernetes lehetővé teszi az alkalmazás több példányban történő futtatását, felügyeletét és skálázását.

A Render segítségével pedig az alkalmazás felhőben történő publikálása és automatikus frissítése is megvalósult.

A projekt így bemutatja a fejlesztéstől az automatizált buildelésen át a konténerizációig és a felhőalapú telepítésig tartó DevOps-folyamatot.