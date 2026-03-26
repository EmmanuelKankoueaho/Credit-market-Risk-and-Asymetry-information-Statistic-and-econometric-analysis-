***********************************APPUREMENT BASE DONNEE***********************
********************************************************************************
clear all
***Selection and recode of variable******
 cd "C:\MITACS\STAGE\DONNEES\bases"
use "ehcvm_uemoa_2021_complet.dta", clear

gen str3 grappe_r = string(grappe, "%03.0f")
gen str3 menage_r = string(menage, "%03.0f")
gen str2 numind_r = string(membres__id, "%02.0f") // ou adapte selon ton format réel
gen str IDIND = lower(pays) + grappe_r + menage_r + numind_r

*Traitement des données manquantes
duplicates report IDIND 
duplicates drop IDIND, force

*Banque
gen type_banque=1 
replace type_banque=2 if s06q12==6
replace type_banque=3 if s06q12!=6 & s06q12!=1 & s06q12!=2  & s06q12!=3 & s06q12!=5
replace type_banque=. if s06q12==.
label define type_banque 1 "Conventionnel" 2"Menages" 3"AutreB"
label values type_banque type_banque

gen conventionel=type_banque==1
gen menages=type_banque==2
gen banque=(s06q12==1 | s06q12==2)
gen ong=(s06q12==3 | s06q12==5)
replace conventionel = . if type_banque == .
replace menages = . if type_banque == .
replace ong = . if s06q12 == .
replace banque = . if s06q12 == .

* Situation matrimoniale
gen matri = mstat
replace matri = 1 if inlist(mstat, 1, 4, 5, 6)  // Seul : célibataire, veuf, divorcé, séparé
replace matri = . if missing(mstat)

capture label drop matri

label define matri 1 "Seul" 2 "Mono" 3 "Poly"
label values matri matri
label variable matri "Situation matrimoniale"

gen seul = (matri == 1)
gen mono = (matri == 2)
gen poly = (matri == 3)

replace seul = . if missing(matri)
replace mono = . if missing(matri)
replace poly = . if missing(matri)

*Religion
gen religion1=religion
replace religion1=3 if (religion > 2)
replace religion1=. if religion==.
label define religion1 1 "Islam" 2"Chris" 3"AutreR"
label values religion1 religion1 
label variable religion1 "Religion"

gen islam=religion1==1
gen chris=religion1==2
gen autrer=religion1==3
replace islam = . if religion1 == .
replace chris = . if religion1 == .
replace autrer = . if religion1 == .

*Age
gen generation=1
replace generation=2 if age>=30 & age<=64
replace generation=3 if age>=65
replace generation=. if age==.
label define generation 1 "Moins de 30 ans" 2"30 à 64 ans" 3"65 ans et plus"
label values generation generation 
label variable generation "Géneration"

gen age2=age*age

*Taille du menage
gen taille=hhsize
replace taille=1 if hhsize>=1 & hhsize<=5
replace taille=2 if hhsize>=6 & hhsize<=9
replace taille=3 if hhsize>=10
replace taille=. if hhsize==.
label define taille 1 "Moins de 5 personnes" 2"6 à 9 personnes" 3"Plus de 10 personnes"
label values taille taille 
label variable taille "taille"

*Region
gen country_group=1
replace country_group=0 if nation==1 | nation==3 | nation==7 |nation==9
replace country_group=. if nation>9 | nation==.
label define country_group 1 "Faible revenu" 0"Revenu intermediaire" 
label values country_group country_group 
label variable country_group "groupe de revenu"

gen faible_rev=country_group==1
gen rev_inter=country_group==0
replace faible_rev = . if country_group == .
replace rev_inter = . if country_group == .

* Niveau d'instruction
gen inst = 1
replace inst = 2 if diplome == 1
replace inst = 3 if diplome > 1 & diplome <= 4
replace inst = 4 if diplome >4
replace inst =. if diplome==.
label define inst 1"Aucun" 2" CEPE / CEPD" 3"BEPC ou equivalent" 4"BAC ou plus"
label values inst inst
label variable inst "Niveau d'instruction"

*Catégorie socio-professionelle
gen csp1=1
replace csp1=2 if (csp == 4|csp == 5 )
replace csp1=3 if (csp == 8)
replace csp1=4 if (csp >= 9)
replace csp1 =. if (csp==. |csp==6 | csp==7)
label define csp1 1"Employés qualifiés" 2"Employés non qualifiés " 3"Travailleur familial" 4"Patron ou TASPC"
label values csp1 csp1
label variable csp1 "Catégorie socio-professionelle"

gen employe_q=csp1==1
gen employe_nq=csp1==2
gen familial=csp1==3
gen taspc=csp1==4
replace employe_q = . if csp1 == .
replace employe_nq = . if csp1 == .
replace familial = . if csp1 == .
replace taspc = . if csp1 == .

*Secteur d'activité
gen secteur_activite=1 if (s04q30b==1 | s04q30b==2)
replace secteur_activite=2 if (s04q30b==3 | s04q30b==4 |s04q30b==5)
replace secteur_activite=3 if (s04q30b!=1 & s04q30b!=2 & s04q30b!=3 & s04q30b!=4 & s04q30b!=5)
replace secteur_activite=. if s04q30b==.
label define secteur_activite 1"Secteur primaire" 2"Secteur secondaire " 3"Secteur tertiaire"
label values secteur_activite secteur_activite
label variable secteur_activite "Secteur d'activité"

gen primaire=secteur_activite==1
gen secondaire=secteur_activite==2
gen tertiaire=secteur_activite==3
replace primaire=. if secteur_activite==.
replace secondaire=. if secteur_activite==.
replace tertiaire=. if secteur_activite==.

*Occupation
gen occupe=activ12m==1
gen trav_fam=activ12m==2
gen non_occupe=activ12m==3
replace occupe = . if activ12m == .
replace trav_fam = . if activ12m == .
replace non_occupe = . if activ12m == .

*Salaire mensuel
gen wage1=salaire
gen wage2=salaire_sec
replace wage1 =0 if salaire==. 
replace wage2 =0 if salaire_sec==. 
gen wage =wage1 + wage2
replace wage=. if wage==0
gen wage_mensuel=wage/12

**Colateral: Titre =titre foncier***
gen titre=s11q04 
replace titre=1 if (s11q04==1 | s11q04==3)
replace titre=2 if (s11q04==2 | s11q04==4)
replace titre=3 if s11q04==5
replace titre=4 if s11q04>=6
replace titre=. if s11q04==.
label define titre 1"Propriétaire avec titre" 2"Propriétaire sans titre " 3"Locataire" 4"Autres"
label values titre titre
label variable titre "Titre de propriété"

gen prop_titre=titre==1
gen sans_titre=titre==2
gen locataire=titre==3
gen autres=titre==4
replace prop_titre = . if titre == .
replace sans_titre = . if titre == .
replace locataire = . if titre == .
replace autres = . if titre == .

*Type de logement
gen logement=s11q01
replace logement=1 if (s11q01==1 | s11q01==2)
replace logement=2 if (s11q01==3)
replace logement=3 if (s11q01==4)
replace logement=4 if (s11q01==5)
replace logement=. if (s11q01>5 | s11q01==.)
label define logement 1"Immeubles ou villas" 2"maison compartiment " 3"maison isolés" 4"case traditionnes"
label values logement logement
label variable logement "Type de logement"

gen villas=logement==1
gen compartiment=logement==2
gen isole=logement==3
gen case=logement==4
replace villas = . if logement == .
replace compartiment = . if logement == .
replace isole = . if logement == .
replace case = . if logement == .

*Chef de menage
gen cm=s01q02
replace cm=0 if s01q02!=1
replace cm=. if s01q02==.

*demande de credit
recode s06q03 (2=0) ,gen(demande)

*obtention de crédit
gen credit=0
replace credit=1 if s06q05==1
replace credit=. if s06q05==.

*Sexe
recode sexe (2=0)
label define sexe 1 "Masculin" 0 "Feminin"
label values sexe sexe

*Milieu de residence
recode milieu (2=0)
label define milieu 1 "Urbain" 0 "Rural"
label values milieu milieu

* demande de credit par établissement : 1)conventionel=banques,caisse rurales,ong et cooperatives 2)banque=banques et caisse rurales 3)ong=ong et cooperatives
gen credit_conventionel=credit*conventionel
gen credit_banque=credit*banque
gen credit_menages=credit*menages
gen credit_ong=credit*ong

save "base22_sans_doublon.dta", replace

*******************************STATISTIQUES DESCRIPTIVES************************
********************************************************************************
keep if (s06q03==1 & taspc==1)

* Caractéristique des demandeurs de credit
foreach var in sexe milieu  generation religion1 matri inst logement titre secteur_activite nation{
    tab `var'
}
clear all
***Selection and recode of variable******
 use base22_sans_doublon.dta
keep if s06q05==1 & taspc==1

* Table de contingence et test du chi-carré pour les variables catégorielles
foreach var in sexe milieu  generation religion1 matri inst  logement titre country_group secteur_activite{
    tab `var' type_banque, chi2 V row 
}

**************************REGRESSION DEMANDE DE CREDIT**************************
********************************************************************************

clear all
use base22_sans_doublon.dta

probit demande age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
estimates store h1
*******************************REGRESSION OBTENTION DU CREDIT*******************
********************************************************************************

probit credit_conventionel age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_credit_conv
estimates store h2

probit credit_banque age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_credit_banque
estimates store h3

probit credit_menages age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_credit_men
estimates store h4

probit credit_ong age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_credit_ong
estimates store h5

save "proba22.dta", replace


************************************ANALYSE DE L'INCERTITUDE *******************
********************************************************************************

sum pr_credit_conv if  taspc==1 & pr_credit_conv >=0.5
sum pr_credit_conv if  taspc==1 & demande==0 & pr_credit_conv >=0.5
tab s06q04 if  taspc==1 & demande==0 & pr_credit_conv !=. & pr_credit_conv >=0.5 & s06q04 !=8

sum pr_credit_banque if taspc==1 & pr_credit_banque >=0.5
sum pr_credit_banque if taspc==1 & demande==0 & pr_credit_banque >=0.5
tab s06q04 if taspc==1 & demande==0 & pr_credit_banque !=. & pr_credit_banque >=0.5 & s06q04 !=8

sum pr_credit_ong if taspc==1 & pr_credit_ong >=0.5
sum pr_credit_ong if taspc==1 & demande==0 & pr_credit_ong >=0.5
tab s06q04 if taspc==1 & demande==0 & pr_credit_ong !=. & pr_credit_ong >=0.5 & s06q04 !=8

*******************************DETERMINATION DES INTERETS **********************
********************************************************************************

***Travail sur la qualité des données numérique
gen rembour=s06q17*s06q16
replace  s06q14=. if s06q14==9999
replace  s06q16=. if s06q16==9999
replace  s06q17=. if s06q17==9999
replace  s06q16=. if s06q16==999998
replace  s06q17=. if s06q17==999998
replace s06q15=7 if s06q15==0
replace s06q17=round(s06q17/s06q16) if s06q17>s06q14 & s06q16!=1
gen rembour2=s06q17*s06q16

*compile de la variable de periodicité
gen period=52
replace period=12 if s06q15==2
replace period=4 if  s06q15==3
replace period=2 if  s06q15==4
replace period=1 if  s06q15==5
replace period=1 if  s06q15==6 
replace period=1 if  s06q15==7
replace period=. if  s06q15==.

*Taux d'intérêt annuel
gen interet=100*((rembour2-s06q14)/s06q14)*(period/s06q16)
*Suprimer les taux d'intérêt>100
replace interet=. if interet>100 & interet!=.
replace interet=. if interet<=0 & interet!=.

tabulate s06q12, summarize(interet)

*interêt par établissement
gen interet_conv=interet*conventionel
replace interet_conv=. if interet_conv==0

gen interet_banq=interet*banque
replace interet_banq=. if interet_banq==0

gen interet_ong=interet*ong
replace interet_ong=. if interet_ong==0

*Regression
reg interet_conv age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict est_interet_conv
estimates store h9

reg interet_banq age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict est_interet_banque
estimates store h10

reg interet_ong age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict est_interet_ong
estimates store h11

save "proba22.dta", replace

**************************Test d'asymétrie d'information************************
********************************************************************************

**Extraction du résidu de la premiére regression
gen resid1=credit_conventionel-pr_credit_conv // Residu crédit conventionnel
gen resid1a=credit_banque-pr_credit_banque   // Residu crédit banque 
gen resid1b=credit_ong-pr_credit_ong   // Residu crédit Ong

**Extraction du résidu de la seconde regression
gen resid2=interet_conv-est_interet_conv  // Residu interet conventionnel
gen resid2a=interet_banq-est_interet_banq // Residu interet banque
gen resid2b=interet_ong-est_interet_ong  // Residu interet Ong

**Construction de la statistique de test Pierre-Andre Chiappori and Bernard Salanie (2000)
gen resid11=resid1*resid1 
gen resid22=resid2*resid2

gen resid11a=resid1a*resid1a
gen resid22a=resid2a*resid2a

gen resid11b=resid1b*resid1b
gen resid22b=resid2b*resid2b

***Marché du crédit
egen w1=sum(resid1*resid2) if (resid1!=. & resid2!=.)
gen W1=w1*w1
egen W2=sum ((resid11*resid22)) if (resid11!=. & resid22!=.)
gen W=W1/W2
sum  W

***Marché bancaire
egen w1a=sum(resid1a*resid2a) if (resid1a!=. & resid2a!=.)
gen W1a=w1a*w1a
egen W2a=sum ((resid11a*resid22a)) if (resid11a!=. & resid22a!=.)
gen Wa=W1a/W2a
sum  Wa

***Marché des microcrédits
egen w1b=sum(resid1b*resid2b) if (resid1b!=. & resid2b!=.)
gen W1b=w1b*w1b
egen W2b=sum ((resid11b*resid22b)) if (resid11b!=. & resid22b!=.)
gen Wb=W1b/W2b
sum  Wb

*** Exportation des tableaux
outreg2 [h1 h2 h3 h4 h5 h9] using regression.doc, replace

esttab h1 h2 h9, se star label

esttab h3 h4 h5, se star label

esttab h9 h10 h11, se star label
outreg2 [h9 h10 h11] using interet.doc, replace



***************************************************************************************************************************************************************************************************************************************************************************

******************COURBE DES DEFAUTS
* Calcul du nombre de mois écoulés depuis le contrat

gen duree_mois = (year(month) - s06q13b) * 12 + (month(month) - s06q13a)
gen duree_positive = duree_mois > 0

* Création de la variable fréquence (en mois)
gen frequence = .
replace frequence = 1/4.33 if s06q15 == 1     // hebdomadaire (~0.23 mois)
replace frequence = 1      if s06q15 == 2     // mensuel
replace frequence = 3      if s06q15 == 3     // trimestriel
replace frequence = 6      if s06q15 == 4     // semestriel
replace frequence = 12     if inlist(s06q15,5,6,7)  // annuel (ou autre codage similaire)
replace frequence = .      if s06q15 == .

* Nombre d'échéances qui auraient dû être remboursées à la date de l'enquête
gen nb_ech_theorique = floor(duree_mois / frequence)

* On ne peut pas dépasser le nombre total d'échéances prévues
replace nb_ech_theorique = s06q16 if nb_ech_theorique > s06q16

* On met à . si variables manquantes
replace nb_ech_theorique = . if missing(duree_mois, frequence, s06q16)

* Variable binaire de défaut de remboursement
gen defaut = .
replace defaut = 1 if !missing(s06q18, nb_ech_theorique) & s06q18 < nb_ech_theorique
replace defaut = 0 if !missing(s06q18, nb_ech_theorique) & s06q18 >= nb_ech_theorique

* Optionnel : mettre à missing si l'un des deux est manquant
replace defaut = . if missing(s06q18, nb_ech_theorique)

tab defaut if taspc==1



probit defaut age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 
predict phat_defaut22

estimates store h13

save "proba22.dta", replace

kdensity phat_defaut22, normal

********* Défaut avec caractéristiques
kdensity ded if sexe==1, kdensity ded if sexe==0, avec legend



use proba22.dta, clear 

******************************************************************************************************************

*Nouvelle variable défaut de paiement à partir de l'obtention de crédit

gen defautt=0
replace defautt=1 if s06q05==2
replace defautt=. if s06q05==.

* demande de credit par établissement : 1)conventionel=banques,caisse rurales,ong et cooperatives 2)banque=banques et caisse rurales 3)ong=ong et cooperatives
gen defautt_conventionel=defautt*conventionel
gen defautt_banque=defautt*banque
gen defautt_menages=defautt*menages
gen defautt_ong=defautt*ong


**Régression Probit du défautt

probit defautt age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_defautt22
estimates store h02

probit defautt_conventionel age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_defautt_conv22
estimates store h04

probit defautt_banque age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_defautt_banque22
estimates store h06

probit defautt_menages age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_defautt_men22
estimates store h08


probit defautt_ong age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1
predict pr_defautt_ong22
estimates store h10

outreg2 [h03 h04] using regression.doc, replace

esttab h03 h04, se star label

*****
gen pr_defautt_conv = .
replace pr_defautt_conv = pr_defautt_conv18 if ye == 2018
replace pr_defautt_conv = pr_defautt_conv22 if ye == 2022


************************************************************************************************************************************************************************************************************ PREVISION *******************************************************

*** 1. Régression probit sur ceux qui ont demandé ***
probit defautt age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & demande==1
predict pr_defautt_d22

*** 2. Extraction des coefficients estimés ***
matrix b = e(b)

mat list e(b)

*** 3. Créer les scalaires
***Extraire les noms complets des colonnes de la matrice e(b)
local coefnames : colnames e(b)
di "`coefnames'"

foreach cname of local coefnames {
    scalar beta_`cname' = scalar(e(b)[1, "`cname'"])
}

scalar beta_age = -.01808348
scalar beta_age2 = .00018067
scalar beta_hhsize = -.03186223
scalar beta_diplome = .04844392
scalar beta_sexe = .3455453
scalar beta_milieu = .26085539
scalar beta_islam = -.0087585
scalar beta_chris = -.06669147
scalar beta_seul = -.05468753
scalar beta_mono = -.13054238
scalar beta_primaire = -.23459328
scalar beta_tertiaire = -.17602759
scalar beta_villas = -.08727886
scalar beta_compartiment = .00591697
scalar beta_isole = .02198061
scalar beta_prop_titre = .16211616
scalar beta_sans_titre = .08657129
scalar beta_locataire = .3109452
scalar beta_faible_rev = .25070047
scalar beta_bank = -.23746369
scalar beta_cm = -.37471558
scalar beta_cons = .14038767


*** 4. Calcul du score linéaire (Xβ) pour les non-demandeurs ***

gen xb = .
replace xb = ///
    beta_age * age + ///
    beta_age2 * age2 + ///
    beta_hhsize * hhsize + ///
    beta_diplome * diplome + ///
    beta_sexe * sexe + ///
    beta_milieu * milieu + ///
    beta_islam * islam + ///
    beta_chris * chris + ///
    beta_seul * seul + ///
    beta_mono * mono + ///
    beta_primaire * primaire + ///
    beta_tertiaire * tertiaire + ///
    beta_villas * villas + ///
    beta_compartiment * compartiment + ///
    beta_isole * isole + ///
    beta_prop_titre * prop_titre + ///
    beta_sans_titre * sans_titre + ///
    beta_locataire * locataire + ///
    beta_faible_rev * faible_rev + ///
    beta_bank * bank + ///
    beta_cm * cm + ///
	beta_cons ///
    if demande == 0 & s06q04 == 6

*** 5. Appliquer la fonction de répartition normale pour obtenir la proba ***
gen pr_defautt_nd22 = normal(xb)

twoway (kdensity pr_defautt_d22 if credit_conventionel == 1, lcolor(blue)) ///
       (kdensity pr_defautt_nd22, lcolor(red)), ///
       legend(label(1 "Crédit accepté") label(2 "Pas demandé (taux élevés)")) ///
       title("Densité des probabilités de défaut") xtitle("Pr(defaut)") ytitle("Densité")

save "proba22.dta", replace



ttest pr_defautt_conv22 if credit == 1 | demande == 0, by(group)

* Mais avant il faut créer la variable group:
gen group = .
replace group = 1 if credit == 1
replace group = 2 if demande == 0

ttest pr_defautt_conv22, by(group)

********************************************************************************************************** COMPARAISONS ENTRE PROBA DE DEFAUT *************
****** Entre celles des demandeurs et des non demandeurs 

summarize pr_defautt22 if credit_conventionel == 1
summarize pr_defautt22 if demande == 0

twoway (kdensity pr_defautt22 if credit_conventionel == 1, lcolor(blue)) ///
       (kdensity pr_defautt22 if demande == 0, lcolor(red)), ///
       legend(label(1 "Crédit accepté") label(2 "Pas demandé")) ///
       title("Densité des probabilités de défaut") xtitle("Pr(defaut)") ytitle("Densité")
