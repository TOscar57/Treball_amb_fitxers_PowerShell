============================================================
DESCRIPCIÓ DELS SCRIPTS POWERSHELL
============================================================

1. Localitzar_Element.ps1
-------------------------
Aquest script permet a l'usuari buscar un fitxer o carpeta 
per nom dins d'una ruta base. 
- Utilitza recursivitat per buscar en subcarpetes.
- Gestiona errors de permisos (SilentlyContinue) per evitar 
  missatges vermells innecessaris si no pot accedir a certes 
  carpetes del sistema.
- Utilitza un Read-Host per poder veure el resultat fins que l'usuari premi Enter.

2. Backup_Directori.ps1
-----------------------
Aquest script automatitza la creació de còpies de seguretat.
- Rep dues rutes per paràmetre: Origen i Destí.
- Crea una subcarpeta al destí amb el format "Backup_any-mes-dia_hora", 
  evitant que es sobrevisquin còpies anteriors.
- Copia tot el contingut de forma recursiva.
- Utilitza un Read-Host per poder veure el resultat fins que l'usuari premi Enter.


Instruccions d'ús:
Dins de PowerShell, pots executar-los així:
.\Backup_Directori.ps1 -Origen "C:\Dades" -Desti "D:\Backups"