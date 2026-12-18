# Wallet Watch : Questions fréquentes

## Les bases

### Qu’est-ce que Wallet Watch ?
Wallet Watch est un tableau de bord privé de vos dépenses. Vous importez vos relevés bancaires, et il vous montre où va votre argent : dépenses par catégorie, mois par mois et semaine par semaine, comparées à vos revenus. Vous pouvez aussi suivre des budgets et des objectifs d’épargne.

### Faut-il un compte ou un abonnement ?
Non. Pas d’inscription, pas de compte, pas d’abonnement. Wallet Watch est gratuit et fonctionne entièrement sur votre téléphone.

### Se connecte-t-il à ma banque ?
Non. Wallet Watch ne se connecte jamais à votre banque, ni à quoi que ce soit d’autre. Vous téléchargez vous-même vos relevés auprès de votre banque et choisissez ceux à importer.

### Sur quels téléphones fonctionne-t-il ?
Android 11 ou plus récent. Il s’installe à partir du fichier APK de la page des versions du projet sur GitHub, et les versions suivantes s’installent comme des mises à jour, sans perdre vos données.

### Que montrent les données d’exemple ?
Tant que vous n’avez pas importé vos propres relevés, le tableau de bord affiche des chiffres inventés pour que vous voyiez comment tout fonctionne. Une mention « Données d’exemple » à côté du titre de chaque section vous le rappelle. L’importation de vos propres relevés remplace les données d’exemple.

---

## Importer vos relevés

### Quels fichiers puis-je importer ?
- **Relevés bancaires PDF**, y compris ceux protégés par mot de passe.
- **Fichiers CSV** téléchargés auprès de votre banque.
- **Fichiers Excel** (.xlsx) téléchargés auprès de votre banque. Un ancien fichier .xls doit d’abord être enregistré au format .xlsx ou CSV.
- **Fichiers OFX, QFX et QBO**, le téléchargement que de nombreuses banques proposent pour Quicken, QuickBooks ou Microsoft Money. Les dates, les montants et le sens de chaque opération sont lus exactement dans ces fichiers.
- **Fichiers QIF**, l’ancien format de Quicken que de nombreuses banques proposent encore.

Vous pouvez choisir jusqu’à 12 fichiers à la fois. Chaque fichier peut faire jusqu’à 20 Mo.

### Comment importer ?
Touchez **Importer** en haut du tableau de bord et choisissez vos fichiers. Sur un ordinateur, vous pouvez aussi déposer les fichiers n’importe où sur la page. Pour des données CSV, OFX ou QIF, vous pouvez aussi coller le contenu du fichier dans la zone sous **Utiliser vos propres données** puis toucher **Charger les données collées**.

### Puis-je vérifier ce qui est importé avant l’enregistrement ?
Oui. Chaque importation ouvre un écran de vérification qui liste les transactions trouvées, et rien n’est enregistré avant votre confirmation. Sur cet écran, vous pouvez :
- décocher les transactions dont vous ne voulez pas ;
- corriger une catégorie mal devinée ;
- choisir le compte où vont les transactions ;
- choisir **Ajouter à mes données** ou **Remplacer mes données**.

### Que se passe-t-il avec un PDF protégé par mot de passe ?
Wallet Watch vous demande le mot de passe. Choisissez **Ouvrir** pour lire le fichier, ou **Ignorer ce fichier** pour le laisser de côté et continuer avec les autres. Le mot de passe sert uniquement à ouvrir le fichier. Il n’est jamais enregistré.

### Puis-je arrêter une importation en cours ?
Oui. Fermez la fenêtre « Lecture des relevés » ou utilisez le geste Retour du téléphone. La lecture s’arrête aussitôt et rien de cette importation n’est enregistré.

### Et si j’importe deux fois le même relevé ?
Wallet Watch reconnaît les transactions déjà présentes dans vos données, même celles que vous avez renommées. Elles sont signalées sur l’écran de vérification et laissées décochées, donc rien n’est ajouté deux fois.

### Pourquoi certains PDF ne sont-ils pas lus ?
Les relevés numérisés, qui sont des images de pages, ne contiennent pas de texte que Wallet Watch puisse lire. Téléchargez plutôt le relevé en PDF, CSV, Excel, OFX ou QIF auprès de votre banque.

### Que doit contenir un fichier CSV ou Excel ?
Chaque transaction a besoin d’une date, d’un libellé et d’un montant :
- une colonne commerçant ou bénéficiaire peut servir de libellé ;
- une colonne débit peut servir de montant ;
- si le fichier a une colonne catégorie, Wallet Watch l’utilise ; sinon, il devine chaque catégorie à partir du libellé ;
- dans un fichier Excel, chaque feuille comportant ces colonnes est lue, et les lignes au-dessus des noms de colonnes sont ignorées.

### Comment les revenus sont-ils calculés ?
L’argent qui arrive est classé en **Salaire** et **Activité annexe**, ou dans les catégories de revenus que vous créez vous-même. Une partie de l’argent qui arrive ne compte pas comme revenu :
- **Les virements et les paiements de carte** ne sont pas comptés dans les revenus.
- **Les remboursements** ne sont pas non plus des revenus. Chacun réduit les dépenses dans la catégorie de l’achat concerné.
- **Les intérêts d’épargne** ne sont pas comptés. Chaque importation vous indique combien de versements d’intérêts elle a ignorés, pour que vous puissiez les ajouter vous-même si vous voulez qu’ils comptent.

### Puis-je ajouter des transactions à la main ?
Oui. Sous **Utiliser vos propres données**, **Ajouter une dépense ou un revenu** vous permet de saisir une dépense, un revenu ou un remboursement. Vous choisissez la date, le libellé, la catégorie et le montant, ainsi que le compte si vous en avez plusieurs.

---

## Utiliser le tableau de bord

### Comment choisir les dates affichées ?
Utilisez les boutons en haut : **30 jours**, **3 mois**, **6 mois**, **12 mois**, **Cette année** ou **Tout**. Vous pouvez aussi saisir vos propres dates de début et de fin. Toutes les sections du tableau de bord se mettent à jour.

### Comment masquer ou afficher des catégories ?
Touchez les pastilles de catégorie près du haut du tableau de bord. Une catégorie masquée est exclue de tous les graphiques et totaux jusqu’à ce que vous la touchiez à nouveau.

### Que montre chaque section ?

**Principales dépenses**
Vos quatre plus grosses catégories de dépenses sur les dates choisies, avec la part des dépenses de chacune et son montant par semaine. Vos dépenses totales, vos moyennes par mois et par semaine et votre plus grosse catégorie figurent avec **Dépenses mensuelles par catégorie**.

**Objectifs**
Vos budgets de dépenses et objectifs d’épargne, chacun avec sa progression. Voir « Objectifs et budgets » plus bas.

**Dépenses mensuelles par catégorie**
Un graphique à barres empilées pour chaque mois :
- Survolez ou touchez un mois pour voir son détail.
- Touchez une catégorie au-dessus du graphique pour la masquer ou l’afficher.
- La ligne rouge en pointillés représente vos revenus. Un interrupteur à côté de « Revenus » affiche ou masque la ligne.

**Revenus**
L’argent qui arrive face à tout ce que vous avez dépensé :
- quatre cases : Revenus, Dépensé, Reste et la part des revenus conservée ;
- un graphique circulaire de la part de chaque type de revenu (touchez ou survolez une part ou une ligne pour la mettre en évidence) ;
- **Afficher le graphique** : un graphique des revenus mois par mois ;
- **Afficher les transactions** : vos revenus reçus, où vous pouvez changer la catégorie de chaque versement ou créer une nouvelle catégorie de revenus.

**Où est passé l’argent**
La part de vos dépenses de chaque catégorie. Passez d’une vue à l’autre entre **Cercle**, **Barre** et **Carte proportionnelle**, et touchez une catégorie pour voir ses transactions.

**Résumé hebdomadaire**
Les dépenses semaine par semaine, avec votre semaine moyenne et vos revenus indiqués. Il montre aussi la dépense moyenne de chaque jour de la semaine et ce qui reste chaque semaine. Les semaines vont du lundi au dimanche.

**Semaine par semaine**
Vos semaines complètes les plus récentes (jusqu’à huit), chacune répartie par catégorie et comparée à votre semaine moyenne :
- les semaines au-dessus de la moyenne apparaissent en rouge, avec combien vous avez dépensé en plus ;
- les semaines en dessous de la moyenne apparaissent en vert, avec combien vous avez dépensé en moins.

**Transactions**
Toutes les transactions des dates choisies. Vous pouvez :
- rechercher dans les libellés ;
- filtrer par catégorie ;
- changer la catégorie de n’importe quelle transaction ;
- renommer une transaction (voir plus bas).

### Puis-je renommer une transaction ?
Oui. Renommez une seule transaction, ou cochez **Renommer aussi les transactions similaires** pour renommer toutes les transactions dont le libellé contient le texte de votre choix. Par exemple, vous pouvez renommer en une fois toutes les recharges d’une carte de transport.

---

## Catégories

### Quelles catégories sont prévues ?
**Dépenses :** Alimentation, Transport, Loisirs, Abonnements, Achats, Factures, Santé, Logement, Épargne, Investissements, Prêts, Cartes de crédit et Autres.
**Revenus :** Salaire et Activité annexe.

### Puis-je créer mes propres catégories ?
Oui. Vous pouvez en créer jusqu’à 30, chacune avec son nom, son icône et sa couleur. En la créant, vous choisissez si elle concerne les **Dépenses** ou les **Revenus**. Vous pouvez ajouter une catégorie depuis chacun de ces endroits :
- **Réglages → Vos catégories → Ajouter une catégorie** ;
- le lien **Ajouter une catégorie personnalisée** sous Où est passé l’argent ;
- le lien **Ajouter une catégorie de revenus** au-dessus de vos revenus reçus ;
- **Nouvelle catégorie de revenus…** à la fin de la liste des catégories d’un versement. Ce versement est alors déplacé dans la nouvelle catégorie.

Vos propres catégories apparaissent dans tous les graphiques, listes et exports, comme les catégories prévues.

### Que se passe-t-il si je supprime une de mes catégories ?
- Ses dépenses passent dans **Autres**.
- Ses revenus passent dans **Activité annexe**.

Avant toute suppression, on vous indique combien de transactions seront déplacées.

---

## Objectifs et budgets

### Quels types d’objectifs puis-je fixer ?
Touchez **Fixer un objectif** pour ajouter l’un ou l’autre :
- **Budget de dépenses :** une limite pour une catégorie par semaine, par mois ou par an, un budget par catégorie. Il est comparé à la semaine, au mois ou à l’année qui contient la fin des dates choisies.
- **Objectif d’épargne :** un montant cible nommé, avec une date de début et une date de fin facultative. Vous pouvez en avoir jusqu’à trois. L’argent placé en Épargne entre ces dates compte pour eux. Si vous avez plusieurs objectifs d’épargne, le plus ancien est rempli en premier.

Un trait fin sur la barre de progression de chaque objectif indique où vous en seriez à un rythme régulier. Vous pouvez modifier ou supprimer un objectif à tout moment.

---

## Comptes

### Puis-je séparer différents comptes bancaires ?
Oui. Vous pouvez avoir jusqu’à 12 comptes :
- ajoutez-en un avec le bouton **+** en haut ;
- choisissez un compte au moment d’importer, pour que ses relevés y restent ;
- nommez chaque compte dans les Réglages.

### Puis-je voir tous mes comptes ensemble ?
Oui. **Combiner les comptes** les affiche comme un seul, et **Séparer les comptes** les sépare de nouveau. Vous pouvez aussi afficher ou masquer chaque compte. Si vos comptes sont dans des devises différentes, les combiner vous demande un taux de change pour chacun et affiche tout dans une seule devise à ces taux. Ce qui est enregistré dans chaque compte ne change pas, et **Modifier les taux** vous permet de les mettre à jour. Pour voir un compte dans une autre devise, utilisez le bouton avec deux pièces et des flèches à côté de son nom (**Copier dans une autre devise**) : choisissez la devise, saisissez le taux, et une copie du compte est créée avec tous les montants convertis. L'original reste tel quel.

### Que se passe-t-il si je supprime un compte ?
Ses transactions sont supprimées avec lui. On vous demande d’abord de confirmer.

---

## À votre façon (Réglages)

### Que puis-je changer dans les Réglages ?
Ouvrez les Réglages avec le bouton en forme d’engrenage du menu (trois points) en haut du tableau de bord.

| Réglage | Ce que vous pouvez changer |
|---|---|
| **Langue** | N'importe quelle langue de l'app, chacune affichée dans sa propre langue avec un drapeau, ou **Automatique** pour suivre votre téléphone. Les langues qui s'écrivent de droite à gauche, comme l'arabe, s'affichent dans ce sens. Les dates et les montants suivent la langue. |
| **Thème de couleurs** | **Nuit** (un fond prune foncé aux couleurs vives) ou **Jour** (un fond clair et doux, facile à lire en plein jour). |
| **Taille de l’interface** | Textes, graphiques et boutons en taille Petite, Normale, Grande ou Très grande. |
| **Disposition du tableau de bord** | Montez ou descendez des sections, masquez celles que vous n’utilisez pas, ou touchez **Rétablir l’ordre**. Vous pouvez aussi réorganiser les sections directement depuis le tableau de bord avec le bouton **Réorganiser les sections**. |
| **Repères de catégorie** | Affichez les catégories par des couleurs, des icônes ou les deux dans les pastilles, les légendes, les infobulles et la liste des transactions. Les graphiques utilisent toujours la couleur. |
| **Vos catégories** | Ajoutez, modifiez ou supprimez vos propres catégories. |
| **Couleurs des catégories** | Donnez une nouvelle couleur à n’importe quelle catégorie, à partir des pastilles, de la roue chromatique ou d’un code couleur. Le changement s’applique partout, dans les deux thèmes. Si deux catégories deviennent difficiles à distinguer, vous êtes prévenu. **Rétablir toutes les couleurs** revient aux couleurs par défaut. |
| **Comptes** | Renommez ou supprimez des comptes. |
| **Logo de l’app** | Quatre logos : Portefeuille vigilant, Cadran de l’argent, Pouls WW et Loupe des dépenses. Sur le téléphone, le logo choisi est aussi l’icône de l’écran d’accueil. Chacun existe en couleur et en monochrome. L’icône de l’écran d’accueil change une fois que vous quittez l’app. |
| **Verrouillage de l’app** | La façon de déverrouiller l’app (voir « Sécurité » plus bas). |
| **Vos données** | **Supprimer toutes mes données** (voir plus bas). |
| **Réinitialiser l’app** | Remet tous les réglages par défaut et supprime les catégories ajoutées (leur contenu passe dans des catégories intégrées). Vos transactions, comptes et objectifs sont conservés. |

Toutes les devises du monde peuvent être utilisées. Une importation la définit quand le fichier indique sa devise (un fichier OFX, une colonne de devise, une devise dans le nom d'une colonne ou dans le format des nombres, ou des symboles comme € ou ₹ à côté des montants). Vous pouvez aussi choisir la **devise** sous **Utiliser vos propres données**, sur le tableau de bord. Si une importation contient des relevés dans plusieurs devises, ou dans une autre devise que vos données, l'écran de vérification propose de les convertir : choisissez la devise à utiliser et saisissez le taux de chacune des autres, par exemple celui appliqué par votre banque. Les taux ne sont pas recherchés en ligne. Convertir vos données dans une nouvelle devise convertit aussi vos budgets et vos objectifs, et le dernier taux utilisé vous est proposé la fois suivante. Si vous choisissez **Ne pas convertir**, les montants dans chaque autre devise vont dans un compte à part, dans cette devise : des devises différentes ne sont jamais additionnées. Les budgets et objectifs restent dans votre devise principale.

### Pourquoi les couleurs des catégories sont-elles celles-ci ?
Les couleurs par défaut ont été choisies par une recherche informatique pour que chaque catégorie paraisse aussi différente que possible de toutes les autres, dans les deux thèmes, y compris pour les personnes daltoniennes (rouge-vert). Les catégories ont aussi des icônes et des noms, vous ne dépendez donc jamais de la seule couleur.

---

## Exporter

### Puis-je récupérer mes données hors de Wallet Watch ?
Oui. Touchez **Partager ou exporter** et choisissez :
- **Quoi inclure :** transactions, graphiques et objectifs ;
- **Le format :** un rapport PDF, une image (PNG), un fichier CSV, un classeur Excel ou une feuille de calcul OpenDocument.

Sur le téléphone, Android vous demande où enregistrer le fichier. Pour l’envoyer directement à une autre app, comme la messagerie, touchez **Partager vers une app**.

### Les fichiers exportés sont-ils protégés ?
**Non.** Un fichier exporté est un fichier ordinaire, où que vous l’enregistriez. Il n’est pas chiffré et n’est pas couvert par le verrouillage de l’app. Traitez-le comme un relevé bancaire papier : gardez-le en lieu sûr et supprimez-le quand vous n’en avez plus besoin. Il en va de même pour un fichier partagé : l’app qui le reçoit en obtient une copie ordinaire.

---

## Stockage des données et confidentialité

### Où mes données sont-elles conservées ?
Uniquement sur votre téléphone, dans l’espace de stockage privé de Wallet Watch, que les autres apps ne peuvent pas lire. Wallet Watch n’a pas de serveurs et rien n’est jamais envoyé.

### Wallet Watch peut-il envoyer mes données quelque part ?
Non. L’app n’a pas l’autorisation d’accès à internet d’Android, donc Android bloque lui-même toute connexion que l’app pourrait tenter. Par sécurité supplémentaire, la page à l’intérieur de l’app a une politique de sécurité qui bloque aussi les requêtes réseau. L’app utilise la police de votre téléphone, et le lecteur PDF et les drapeaux des langues y sont intégrés, donc rien n’est téléchargé pendant que vous l’utilisez.

### Mes données sont-elles incluses dans les sauvegardes du téléphone ?
Non. La sauvegarde dans le cloud et le transfert d’un téléphone à l’autre sont désactivés pour Wallet Watch, donc vos données ne peuvent pas quitter le téléphone dans une sauvegarde.

**À savoir :** comme il n’y a pas de sauvegarde, vos données ne sont copiées nulle part ailleurs. Si vous perdez ou réinitialisez votre téléphone, elles sont perdues. Exportez-en une copie si vous en voulez une, et gardez-la en lieu sûr (voir « Les fichiers exportés sont-ils protégés ? »).

### Quelles données Wallet Watch conserve-t-il ?
- **Données importées :** vos transactions, comptes, catégories, budgets et objectifs.
- **Réglages d’affichage :** langue, thème, taille, disposition, repères et couleurs.

Les deux sont stockés chiffrés (voir la section suivante).

Les fichiers de vos relevés eux-mêmes ne sont pas conservés. Wallet Watch en extrait les transactions, et les fichiers d’origine restent là où vous les avez choisis.

### Wallet Watch collecte-t-il des statistiques ou affiche-t-il des publicités ?
Non. Pas de suivi, pas de statistiques d’utilisation, pas de publicités et pas de rapports de plantage.

---

## Chiffrement

### Mes données sont-elles chiffrées ?
Oui. Tout ce que Wallet Watch enregistre est chiffré avant d’être écrit dans le stockage : vos transactions, comptes, catégories, budgets, objectifs et réglages.

### Comment sont-elles chiffrées ?
- **L’algorithme :** AES-256-GCM, une norme très répandue. AES-256 garde les données secrètes. GCM détecte en plus si le fichier enregistré a été modifié, afin que des données altérées soient refusées au lieu d’être chargées.
- **La clé :** une clé de données aléatoire de 256 bits, créée sur votre téléphone quand vous configurez le verrouillage de l'app.
  - Elle n'est jamais enregistrée telle quelle. Elle reste verrouillée par votre code ou schéma et par le verrouillage de l'écran du téléphone, et n'existe en mémoire que lorsque l'app est déverrouillée.
  - Ces verrous utilisent des clés conservées dans le magasin de clés Android (Android Keystore), qui sur la plupart des téléphones s'appuie sur du matériel sécurisé, isolé du reste du système.
  - Le verrou par code ne fonctionne que lorsque le téléphone est déverrouillé. Téléphone verrouillé, les données ne peuvent pas être déchiffrées, même par Wallet Watch.
- **Un nouvel aléa à chaque enregistrement :** chaque enregistrement est chiffré avec une nouvelle valeur aléatoire, donc enregistrer deux fois les mêmes données ne produit jamais le même fichier chiffré.

### Quelqu’un pourrait-il lire mes données en copiant les fichiers de mon téléphone ?
Non. Elle n'obtiendrait que des données chiffrées. Sans votre code, votre schéma ou le verrouillage de l'écran, et sans des clés qu'on ne peut pas sortir du magasin de clés du téléphone, elles ne peuvent pas être déchiffrées.

### Mon code ou mon schéma de l’app est-il enregistré ?
Jamais. C'est lui, au contraire, qui verrouille la clé de données :
- le code ou le schéma passe d'abord par PBKDF2-SHA256 avec un sel aléatoire, réglé pour que chaque essai prenne environ 0,7 seconde sur votre téléphone, ce qui ralentit les tentatives ;
- le résultat est ensuite scellé avec HMAC-SHA256, à l’aide d’une seconde clé qui se trouve dans le magasin de clés d’Android et ne peut pas être exportée.

La clé de données est verrouillée avec ce résultat. Les tentatives ne peuvent donc se faire que sur votre téléphone, un essai lent après l'autre, et sans le bon code ou schéma la clé de données est irrécupérable, même pour quelqu'un qui contrôle entièrement le téléphone.

### Comment le déverrouillage par empreinte ou visage reste-t-il sûr ?
Le matériel sécurisé du téléphone vérifie lui-même votre empreinte, votre visage ou le verrouillage de l'écran, et ne libère qu'ensuite la clé qui ouvre vos données : simuler un message de « réussite » sur un téléphone trafiqué ne suffit donc pas. Le téléphone limite aussi les erreurs répétées. Si vous utilisez le déverrouillage par empreinte et supprimez le verrouillage de l'écran du téléphone, Android efface cette clé et les données ne peuvent plus être ouvertes.

### Que devient le chiffrement quand je supprime mes données ?
La suppression de vos données se fait en deux étapes :
1. Chaque copie des fichiers chiffrés est écrasée avec des octets aléatoires, puis supprimée.
2. La clé de données est remplacée par une nouvelle.

Le stockage du téléphone peut parfois garder d’anciens fragments après l’écrasement d’un fichier. Mais une fois la clé détruite, aucun fragment restant ne pourra jamais être déchiffré. Si vous avez choisi de garder vos réglages, ils sont enregistrés de nouveau avec une toute nouvelle clé.

---

## Sécurité

### Comment verrouiller l’app ?
Wallet Watch s’ouvre toujours verrouillé. La première fois, vous choisissez comment le déverrouiller :
- **Empreinte ou visage**, avec le verrouillage de l’écran du téléphone en secours ;
- **Un code** propre à Wallet Watch, de 6 à 8 chiffres (les codes trop simples comme 123456 sont refusés) ;
- **Un schéma** propre à Wallet Watch, reliant au moins 6 points.

Vous pourrez le changer plus tard dans **Réglages → Verrouillage de l’app**. On vous demandera d’abord de confirmer que c’est bien vous.

### Quand se verrouille-t-il à nouveau ?
Dès que vous quittez l’app : en changeant d’app, en revenant à l’écran d’accueil ou en éteignant l’écran. Il reste déverrouillé un court instant pendant que vous choisissez des fichiers à importer ou l’emplacement d’un export. C’est pareil tant que la liste de partage est ouverte. Quand vous faites Retour sur le tableau de bord, on vous demande si vous voulez **Quitter** l’app ou la **Verrouiller**, ce qui la garde ouverte derrière le verrou.

### Et si quelqu’un essaie de deviner mon code ou mon schéma ?
Après 5 essais erronés, chaque nouvelle erreur impose une attente. La première attente est de 30 secondes, et chaque attente suivante double, jusqu’à environ 32 minutes. Changer l’heure du téléphone ne raccourcit pas l’attente. Chaque essai demande aussi un calcul supplémentaire volontaire, si bien que deviner reste lent, même pour quelqu'un qui contourne les attentes.

### J’ai oublié mon code ou mon schéma. Que faire ?
Touchez **Code oublié ?** ou **Schéma oublié ?** sur l’écran de verrouillage :
- **Si votre téléphone a un verrouillage de l’écran :** confirmez avec celui-ci, puis choisissez une nouvelle façon de déverrouiller. Vos données sont conservées.
- **Si votre téléphone n’a pas de verrouillage de l’écran :** le seul moyen de revenir est d’effacer vos données de dépenses et de recommencer. Cette action est irréversible.

### Quelqu’un peut-il faire une capture d’écran de mes finances ?
Non. Les captures et l’enregistrement d’écran sont bloqués dans Wallet Watch, et l’app apparaît vide dans la vue des apps récentes. Wallet Watch masque aussi les fenêtres flottantes des autres apps tant qu’il est ouvert, pour qu’elles ne puissent pas s’afficher par-dessus et vous pousser à toucher quelque chose.

### D’autres apps ou sites web peuvent-ils accéder à Wallet Watch ?
Non. Seule la page intégrée de Wallet Watch peut s’exécuter dans l’app. Les liens vers d’autres pages et l’accès aux autres fichiers sont bloqués. Les fichiers que vous choisissez d’importer sont lus par le propre code de l’app et par rien d’autre.

### Comment tout supprimer ?
Allez dans **Réglages → Vos données → Supprimer toutes mes données**. Cela supprime définitivement et de façon sécurisée vos transactions, comptes, catégories et objectifs, comme décrit dans « Que devient le chiffrement quand je supprime mes données ? ». Vous pouvez cocher **Rétablir aussi mes réglages** pour effacer aussi votre thème, votre taille, votre disposition, vos repères et les couleurs des catégories. Cette action est irréversible.

Désinstaller Wallet Watch supprime aussi toutes ses données et ses clés.

---

## La version web

### Existe-t-il une version qui fonctionne dans un navigateur ?
Wallet Watch a commencé comme une page web, et cette version fonctionne toujours dans un navigateur. Mais les protections de l’app pour téléphone ne s’y appliquent pas :
- pas de verrouillage de l’app ;
- pas de chiffrement par le magasin de clés ;
- pas de blocage des captures d’écran.

Dans un navigateur, vos données restent dans le stockage propre à ce navigateur sur votre ordinateur et ne sont envoyées nulle part, mais elles ne sont pas chiffrées. Pour de vraies données financières, utilisez l’app Android.

---

## Aide

### Où voir ce qui a changé dans chaque version ?
Le numéro de version figure en bas des Réglages. Le journal des modifications sur la page GitHub du projet liste tous les changements de chaque version.

### Le code source de Wallet Watch est-il public ?
Oui. Tout le code source est sur GitHub sous la licence PolyForm Noncommercial License 1.0.0. Vous pouvez l’utiliser, le modifier et le partager pour un usage personnel, la recherche et d’autres fins non commerciales, mais pas le vendre ni en tirer de l’argent d’une autre manière. Il utilise deux bibliothèques tierces, toutes deux intégrées à l’app et soumises à leur propre licence : pdf.js de Mozilla (licence Apache 2.0) pour lire les PDF, et flag-icons (licence MIT) pour les drapeaux des langues.
