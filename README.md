Ce script permet d'importer massivement des enregistrements de type **A** (Hôte) et de créer automatiquement les enregistrements **PTR** (Inverse) correspondants dans un serveur DNS Windows.

## 📝 Description
Le script lit un fichier CSV contenant des noms d'hôtes et des adresses IP, puis utilise le module `DNSServer` pour mettre à jour la zone DNS spécifiée.

## 🛠️ Configuration requise

1. **Permissions** : Exécuter PowerShell en tant qu'Administrateur sur un serveur DNS ou un poste avec les RSAT (Remote Server Administration Tools) installés.
2. **Module** : Le module `DNSServer` doit être disponible.
3. **Zone DNS** : La zone (ex: `datacenter.local`) doit déjà exister sur votre serveur.

## 📂 Préparation du fichier CSV
Le fichier CSV doit être nommé `dns.csv` ou modifier la variable `$csvPath` dans le script et doit utiliser la structure suivante :

| HostName | IPAddress |
| :--- | :--- |
| esxi-01 | 192.168.1.10 |
| veeam | 192.168.1.20 |
| storage-01 | 192.168.1.30 |

> **Note :** Assurez-vous que les en-têtes correspondent exactement à `HostName` et `IPAddress`.

---

## 🚀 Utilisation

1. Modifiez les variables au début du script si nécessaire :
   ```powershell
   $zoneName = "votre.zone.local"
   $csvPath = "C:\chemin\vers\votre\dns.csv"
   ```