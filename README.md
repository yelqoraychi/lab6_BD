# lab6_BD

Etape 1:<br>
Création du nouveau base de donnée UNIVERSITE,pour appliquer les notions du LAB 6,et la création de leurs différentes tables(ETUDIANT,PROFESSEUR,COURS,ENSEIGNEMENT).<br>
<img width="548" height="216" alt="1" src="https://github.com/user-attachments/assets/bfe56606-076a-4d13-bb43-a602eeeb40c5" /><br>
<img width="504" height="386" alt="2" src="https://github.com/user-attachments/assets/1985fe49-a97d-4eaf-b512-a8753b80547d" /><br>
Etape 2:<br>
La création de la table INSCRIPTION pour relier les tables COURS et ETUDIANT:<br><img width="553" height="152" alt="3" src="https://github.com/user-attachments/assets/bd7ce544-4c71-415f-88cb-14181f930f7f" /><br>
Un exemple d'utilisation d'un jointure INNER JOIN pour afficher les noms des étudiants et les cours qu'ils suivent<br>
<img width="521" height="358" alt="4" src="https://github.com/user-attachments/assets/688b22e6-d8a5-4769-8ee4-9c021818e81d" /><br>
Etape:3<br>
L'utilisation des jointures externes comme LEFT JOIN ou RIGHT JOIN qui retourne tous les donné d'un table méme si aucun correspandance dans l'autre table<br>
<img width="509" height="356" alt="5" src="https://github.com/user-attachments/assets/2160568d-a75e-40f7-adbd-2991086c9d30" /><br>
Etape:4<br>
On peut utiliser les jointures sur plus de deux tables , et voila un exemple de savoir quel professeur enseigne le cours suivi par chaque 
étudiant.<br>
<img width="626" height="179" alt="7" src="https://github.com/user-attachments/assets/f32ce95c-8d52-4a74-9a93-6a40e159ee8f" /><br>
<img width="483" height="383" alt="6" src="https://github.com/user-attachments/assets/ee954c36-8e1a-4c36-9271-b82809db8d94" /><br>
On peut utiliser des conditions complexes plus de = , comme dans cet exemple:<br>
<img width="506" height="334" alt="8" src="https://github.com/user-attachments/assets/34c3a9ac-130f-446a-bbc5-980bff93b06f" /><br>

Etape 5:Les vues<br>
Une vue est une table virtuelle défine par une requéte SQL ,utiliser pour simplifier les requetes complexes.<br><img width="620" height="226" alt="Create vue" src="https://github.com/user-attachments/assets/542985b3-2438-4211-8931-8bec0a981b14" /><br>
On peut utiliser la vue comme une table (Exemple de requete SELECT):<br>
<img width="488" height="191" alt="Use view" src="https://github.com/user-attachments/assets/9fe7c613-b75f-47a8-bdf5-fc8e547efe3d" /><br>
Les vues seront limitée lorsqu'on utilise avec une fonction d'aggrégation ou (GROUP BY , ORDER BY ) et la mise à jour sera difficile.<br><img width="519" height="161" alt="vue2" src="https://github.com/user-attachments/assets/aa550c75-d2b8-47ca-bf08-eba49335cb37" /><br>
La modification d'une vue se fait par ALTER VIEW:<br><img width="598" height="185" alt="modifier vue" src="https://github.com/user-attachments/assets/c1b017b3-50aa-4f35-8972-7620bd6a6695" /><br>
Etape 6:Les sous-requetes<br>
Une sous-requête est une requête SQL imbriquée à l'intérieur d'une autre requête.<br>
Exemple d'affichage les étudiants a une moyenne supérieure au moyen de classe:<br>
<img width="524" height="355" alt="sous requéte 1" src="https://github.com/user-attachments/assets/5fbcaf6d-2aeb-47c4-9db2-f1b340190f1c" /><br>
Etape 7:Sous requéte avec IN , NOT IN:<br>
<img width="418" height="299" alt="SR IN" src="https://github.com/user-attachments/assets/4ec0f5fa-9b9e-4d6e-b52c-90f877a69d1a" /><br>
<img width="567" height="352" alt="SR NOT IN" src="https://github.com/user-attachments/assets/cf82a615-61a3-4faf-abd9-0a34608aa159" /><br>
Etape 8: Sous requétes corrélées<br>
Une sous-requête corrélée est une sous-requête qui fait référence à une colonne de la table externe.<br>
<img width="539" height="310" alt="Corrélée" src="https://github.com/user-attachments/assets/589d2f4e-74ef-41ba-908d-6db280f0e3b2" /><br>
Etape 9:Sous requétes dans SELECT<br>
<img width="809" height="272" alt="SR SELECT" src="https://github.com/user-attachments/assets/67399fc8-0a90-4de4-9fa8-dc1ea8702b21" /><br>
Etape:10<br>
Pour augmenter la perfermmance du sous-requétes et jointures,on utilise des indexes avec CREATE INDEX sur une colonne.<br>
et aussi on peut utilisez la commande EXPLAIN pour voir comment le SGBD exécute la requête avec EXPLAIN.








