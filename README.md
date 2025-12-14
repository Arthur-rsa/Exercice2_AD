# Exercice 2: Déploiement d'Active Directory avec PowerShell

---
## Objectif
Déployer un domaine Active Directory "laplateforme.io" sur Windows Server 2022 et créer automatiquement les utilisateurs et groupes à partir d'un fichier CSV.

## Environnement
- **Système d'exploitation** : Windows Server 2022
- **Rôle** : Active Directory Domain Services (AD DS)
- **Nom de domaine** : laplateforme.io
- **Scripting** : PowerShell 5.1+

## Prérequis

## 1. Installation des rôles nécessaires

   # Installer le rôle AD Domain Services
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

# Installer les outils d'administration
Add-WindowsFeature RSAT-AD-PowerShell

## 2. Configuration réseau
- Adresse IP statique à configurer
- DNS pointant vers lui-même (127.0.0.1)

## Etape 1 : Création du domaine Active Directory

## **Promotion du serveur en contrôleur de domaine (création du domaine)**

    $sec = ConvertTo-SecureString "Azerty_2025!" -AsPlainText -Force
    Install-ADDSForest -DomainName "laplateforme.io" -CreateDnsDelegation:$false -DatabasePath "C:\Windows\NTDS" `
    -LogPath "C:\Windows\NTDS" -SysvolPath "C:\Windows\SYSVOL" -InstallDns:$true `
    -SafeModeAdministratorPassword $sec -Force

>Le serveur redémarrera.

## Etape 2 : Importation des utilisateurs depuis le fichier csv
- Powershell en mode administrateur: exécuter le contenu **script_création_utilisateurs.ps1**

## Fichier .csv source

### **utilisateurs.csv**

    nom,prénom,groupe1,groupe2,groupe3,groupe4,groupe5,groupe6
    ALEXANDRE,MARCELLINE,Animation,,,,,
    ARAGON,ISABELLE,Animation,,,,,
    AVARO,MARINA,As,Médical,,,,
    BERNARD,ISABELLE,As,Médical,,,,
    BOUFFIER,STEPHANE,ASH,Hébergement,,,,
    BOUZIANE,FATIHA,cadre de santé,Cadres,Médical,,,
    CARLIER,CHANTAL,Comptable,Administratif,,,,
    THILLOT,MARC,Directeur,Cadres,Hébergement,Technique,Administratif,Animation
    GALLIEN,CAROLE,Maîtresse de Maison,Cadres,Hébergement,,,
    GRIVEAUX,PATRICIA,Médecin,Cadres,Médical,,,
    LARGUIER,SILVANIA,Psychologue,Cadres,Médical,,,
    MALAURE,OPHYLANADRA,ASH,Hébergement,,,,
    PRATABUY,MYRIAM,Secrétaire,Administratif,,,,
    SAHTIT,OIFAA,IDE,Médical,,,,
    SALVADOR,GLADYS,IDE,Médical,,,,
    SCHNEIDER,EMILE,Technique,Cadres,,,,
    VIGNOLO,VERONIQUE,Animation,Cadres,Hébergement,Administratif,,

## Résultats attendus

1. Controleur de domaine
    - Domaine : laplateforme.io
    - Contrôleur de domaine fonctionnel
    - Services DNS actifs

2. Utilisateurs créés (17 utilisateurs)
- Mot de passe initial : **Azerty_2025!**
- Changement obligatoire à la première connexion
3. Groupes créés (10 groupes)
Animation, As, Médical, ASH, Hébergement, Cadres, Comptable, Administratif, Technique, IDE

## Vérifications

Interface graphique
- Ouvrir Active Directory Users and Computers

- Naviguer vers laplateforme.io/Users

## Vérifier les utilisateurs et groupes

- Lister les utilisateurs

      Get-ADUser -Filter * | Select Name, SamAccountName

- Lister les groupes

      Get-ADGroup -Filter * | Select Name

-  Vérifier les membres d’un groupe
           
       Get-ADGroupMember -Identity "Administratif" | Select Name
- Politique de sécurité
Mot de passe initial : **Azerty_2025!**

> Changement obligatoire à la première connexion
---

##  Contenu du dépot

 **README.md** (ce fichier)   
 **Script importation utilisateurs**   
 **Fichier utilisateur.csv**  
 **Captures d’écran**

--- 
**Auteur :** Arthur FOGUE (Laplateforme_Test_Msc_Cyber)  
**Date :** 10/12/2025  
**Version :** 1.0  
**Statut :** Complété