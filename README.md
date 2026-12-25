# Pokémon Virtual Binder

Premier prototype PWA : classeur, recherche de cartes via TCGdex, wishlist, statut possédée, estimation manuelle, export/import JSON.

## Lancer le site en local
Le service worker et l'installation PWA nécessitent `localhost` ou un hébergement HTTPS. Le plus simple :
1. Installer Visual Studio Code.
2. Ouvrir ce dossier.
3. Lancer un serveur local (par exemple l'extension Live Server).
4. Ouvrir l'adresse locale indiquée.

La recherche du catalogue nécessite une connexion Internet.

## Activer la synchronisation entre appareils
La version de départ fonctionne en local. Pour synchroniser entre PC et téléphone :
1. Créer un projet Supabase.
2. Dans SQL Editor, exécuter le contenu de `supabase.sql`.
3. Dans Project Settings > API, récupérer l'URL du projet et la clé publique (anon/publishable).
4. Dans l'onglet Paramètres du site, coller l'URL et la clé, puis saisir une adresse e-mail et un mot de passe pour créer le compte ou se connecter.
5. Déployer le dossier sur un hébergement HTTPS (par exemple GitHub Pages ou Netlify), puis ouvrir la même adresse sur les deux appareils.

Important : ne jamais mettre une clé `service_role` dans le site. Seule la clé publique est prévue ici. Active la confirmation d'e-mail dans Supabase si tu souhaites la conserver.

## Confidentialité et limites de cette V1
- Les cartes et prix sont des données de collection, pas des transactions.
- Les prix sont saisis manuellement : aucun prix de marché n'est garanti.
- La collection locale est stockée dans le navigateur. Exporte régulièrement une sauvegarde.
- Les images et données du catalogue proviennent de TCGdex via son API publique.
- Les comptes privés nécessitent le paramétrage Supabase décrit ci-dessus.
- Pour un projet personnel, ne partage pas l'URL de ton site ni tes identifiants.
