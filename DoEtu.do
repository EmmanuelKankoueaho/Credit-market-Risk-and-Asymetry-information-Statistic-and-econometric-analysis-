****************BENIN*********************
cd "C:/MITACS/STAGE/DONNEES/BEN2021/BEN_2021_EHCVM-2_v01_M_STATA14"
use s01_me_ben2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_ben2021
drop _merge
merge m:1 grappe menage vague using s11_me_ben2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_ben2021
drop _merge
gen pays = "BEN"
save "ben_etu_2021_complet.dta", replace


*****************BURKINA-FASO************************
cd "C:\MITACS\STAGE\DONNEES\BFA2021\BFA_2021_EHCVM-2_v01_M_Stata"
use s01_me_bfa2021.dta, clear
merge 1:1 grappe menage vague pid using s02_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s03_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s04a_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s04b_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s04c_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s06_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using ehcvm_individu_bfa2021
drop _merge
merge m:1 grappe menage vague using s11_me_bfa2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_2b_bfa2021
drop _merge
gen pays = "BFA"
save "bfa_etu_2021_complet.dta", replace


**********************COTE D'IVOIRE**********************
cd "C:\MITACS\STAGE\DONNEES\CIV2021\CIV_2021_EHCVM-2_v01_M_STATA14"
use s01_me_civ2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_civ2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_civ2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_civ2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_civ2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_civ2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_civ2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_civ2021
drop _merge
merge m:1 grappe menage vague using s11_me_civ2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_civ2021
drop _merge
gen pays = "CIV"
save "civ_etu_2021_complet.dta", replace


*************************GUINNE EQUATORIALE******************
cd "C:\MITACS\STAGE\DONNEES\GNB2021\GNB_2021_EHCVM-2_v01_M_STATA14"
use s01_me_gnb2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_gnb2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_gnb2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_gnb2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_gnb2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_gnb2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_gnb2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_gnb2021
drop _merge
merge m:1 grappe menage vague using s11_me_gnb2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_gnb2021
drop _merge
gen pays = "GNB"
save "gnb_etu_2021_complet.dta", replace


**************************MALI*****************
cd "C:\MITACS\STAGE\DONNEES\MLI2021\MLI_2021_EHCVM-2_v01_M_STATA14"
use s01_me_mli2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_mli2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_mli2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_mli2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_mli2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_mli2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_mli2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_mli2021
drop _merge
merge m:1 grappe menage vague using s11_me_mli2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_mli2021
drop _merge
gen pays = "MLI"
save "mli_etu_2021_complet.dta", replace

************************NIGER*******************
cd "C:\MITACS\STAGE\DONNEES\NER2021\NER_2021_EHCVM-2_v01_M_STATA14"
use s01_me_ner2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_ner2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_ner2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_ner2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_ner2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_ner2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_ner2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_ner2021
drop _merge
merge m:1 grappe menage vague using s11_me_ner2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_ner2021
drop _merge
gen pays = "NER"
save "ner_etu_2021_complet.dta", replace


***********************SENEGAL********************
cd "C:\MITACS\STAGE\DONNEES\SEN2021\SEN_2021_EHCVM-2_v01_M_STATA14"
use s01_me_sen2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_sen2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_sen2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_sen2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_sen2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_sen2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_sen2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_sen2021
drop _merge
merge m:1 grappe menage vague using s11_me_sen2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_sen2021
drop _merge
gen pays = "SEN"
save "sen_etu_2021_complet.dta", replace


**************************TOGO*******************************
cd "C:\MITACS\STAGE\DONNEES\TGO2021\TGO_2021_EHCVM-2_v01_M_STATA14"
use s01_me_tgo2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_tgo2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_tgo2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_tgo2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_tgo2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_tgo2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_tgo2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using ehcvm_individunv_tgo2021
drop _merge
merge m:1 grappe menage vague using s11_me_tgo2021.dta
drop _merge
merge m:1 grappe menage vague using ehcvm_welfare_tgo2021
drop _merge
gen pays = "TGO"
save "tgo_etu_2021_complet.dta", replace


***************FUSION DE TOUS LES PAYS*************************************************

cd "C:\MITACS\STAGE\DONNEES\bases" // Remplace ce chemin par celui où se trouvent les fichiers finaux

**************Renommer la variable pid en membres_id dans bfa_etu_2021_complet
use "bfa_etu_2021_complet.dta", clear
rename membres_id membres__id 
save "bfa_etu_2021_complet.dta", replace


*********Pour que les variables qui causent problème soient de même type*****************

local pays "ben bfa civ gnb mli ner sen tgo"

foreach p in `pays' {
    use "`p'_etu_2021_complet.dta", clear
    capture confirm numeric variable commune
    if !_rc {
        gen str commune_str = string(commune)
        drop commune
        rename commune_str commune
    }
    save "`p'_etu_2021_complet.dta", replace
}


* Charger la base du premier pays
use "ben_etu_2021_complet.dta", clear

* Ajouter les autres pays successivement
append using "bfa_etu_2021_complet.dta"
append using "civ_etu_2021_complet.dta"
append using "gnb_etu_2021_complet.dta"
append using "mli_etu_2021_complet.dta"

/*use "ner_etu_2021_complet.dta", clear
tostring s01q03a, replace
save "ner_etu_2021_complet.dta", replace*/

append using "ner_etu_2021_complet.dta"
append using "sen_etu_2021_complet.dta"
append using "tgo_etu_2021_complet.dta"

* Sauvegarder la base fusionnée
save "ehcvm_uemoa_2021_complet.dta", replace







*****************************************************************************************************************ANALYSE******************************************************


*** [1] Chargement des données
cd "C:\MITACS\STAGE\DONNEES\bases"
use "ehcvm_uemoa_2021_complet.dta", clear

*** [1.1] Détection et suppression des doublons
duplicates report grappe menage vague membres__id
duplicates drop grappe menage vague membres__id, force

*** [1.2] Filtrage : ne garder que les travailleurs indépendants
keep if inlist(s04q39, 9, 10)

*** [1.3] Contrôle de cohérence crédit
* Supprimer ceux qui n'ont pas demandé de crédit mais qui en ont reçu
drop if s13q01 != 1 & s13q02 == 1

*** [2] Construction des variables importantes

* Accès au crédit (binaire : 1 si a demandé ET reçu un crédit)
gen credit_access = (s13q01 == 1 & s13q02 == 1) if !missing(s13q01, s13q02)

* Montant du crédit
gen credit_amount = s13q05 if s13q05 >= 0

* Sexe
gen homme = (s01q01 == 1) if !missing(s01q01)

* Âge
gen age = s01q02 if !missing(s01q02)

* Niveau d'éducation (catégoriel)
gen educ_none = (s02q14 == 0)
gen educ_primary = (s02q14 == 1)
gen educ_secondary = (s02q14 == 2)
gen educ_university = (s02q14 == 3)

* Taille du ménage
gen taille_menage = s00q03 if !missing(s00q03)

* Secteur d'activité (agriculture / formel)
gen secteur_agri = (s07a_1q01 == 1)
gen secteur_formel = (s07a_1q04 == 1)

* Possession d'actifs (score synthétique)
gen asset_score = s11q01 + s11q02 + s11q03 + s11q04 if !missing(s11q01, s11q02, s11q03, s11q04)

* Revenu mensuel approximatif (ex : conso annuelle / 12)
gen revenu_mensuel = (cons_annuelle / 12) if cons_annuelle > 0

*** [3] Statistiques descriptives (avec pondération individuelle)
tabstat age taille_menage revenu_mensuel credit_amount [pweight = pond_indiv], stat(mean sd min max) columns(statistics)
tab homme educ_none educ_primary educ_secondary educ_university credit_access [pweight = pond_indiv], missing

*** [4] Analyse Logit : Déterminants de l'accès au crédit
logit credit_access homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region [pweight = pond_indiv], vce(robust)

margins, dydx(*) post
marginsplot, title("Effets marginaux - Accès au crédit")

*** [5] Régression linéaire sur le montant du crédit (uniquement les bénéficiaires)
reg credit_amount homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region if credit_access == 1 [pweight = pond_indiv], vce(robust)

*** [6] Variante : Modèle Probit
probit credit_access homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region [pweight = pond_indiv], vce(robust)
margins, dydx(*) post

*** [7] Vérification de la multicolinéarité
estat vif

*** [8] Variante robuste : avec erreurs standard regroupées par région
logit credit_access homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region [pweight = pond_indiv], vce(cluster region)



***[1] Chargement de la base complète
cd "C:\MITACS\STAGE\DONNEES\bases"
use "ehcvm_uemoa_2021_complet.dta", clear


******[2] Détection & suppression des doublons
duplicates tag grappe menage vague membres__id, generate(dup_flag)
tab dup_flag
*****ou
duplicates report grappe menage vague membres__id
duplicates drop grappe menage vague membres__id, force

* Si besoin de supprimer les doublons
drop if dup_flag > 0
drop dup_flag

******[3] Filtrer les travailleurs indépendants
keep if s04q39 == 9 | s04q39 == 10

**** [4] Contrôle de cohérence crédit demandé/reçu
* Cas incohérent : crédit reçu sans demande
gen incoherent_credit = (s06q09 == 1 & s06q03 != 1)
tab incoherent_credit

* Supprimer ces cas
drop if incoherent_credit == 1
drop incoherent_credit

****[5] Création des variables utiles

* Accès au crédit : demandé ET reçu
gen credit_access = (s06q03 == 1 & s06q09 == 1) if !missing(s06q03, s06q09)

* Montant du crédit
gen credit_amount = s06q14 if s06q14 >= 0

* Sexe
gen homme = (s01q01 == 1) if !missing(s01q01)

* Âge
gen age = s01q02 if !missing(s01q02)

* Niveau d'éducation
gen educ_none = (s02q14 == 0)
gen educ_primary = (s02q14 == 1)
gen educ_secondary = (s02q14 == 2)
gen educ_university = (s02q14 == 3)

* Taille du ménage
gen taille_menage = s00q03 if !missing(s00q03)

* Secteur agricole ou formel
gen secteur_agri = (s07a_1q01 == 1)
gen secteur_formel = (s07a_1q04 == 1)

* Score d'actifs (électricité, sanitaire, internet, téléphone, etc.)
egen asset_score = rowtotal(s11q33 s11q36 s11q45 s01q36), missing

* Revenu mensuel approximatif
gen revenu_mensuel = (cons_annuelle / 12) if cons_annuelle > 0

******[6] Statistiques descriptives

tabstat age taille_menage revenu_mensuel credit_amount, stat(mean sd min max) columns(statistics)
tab homme educ_none educ_primary educ_secondary educ_university credit_access, missing


*******[7] Logit – Accès au crédit

logit credit_access homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region, robust

margins, dydx(*) post
marginsplot, title("Effets marginaux - Accès au crédit")


******[8] Régression linéaire – Montant du crédit

reg credit_amount homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region if credit_access == 1, robust

******[9] Variante Probit

probit credit_access homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region, robust
margins, dydx(*) post


*****[10] Vérification multicolinéarité
estat vif


****[11] Variante avec erreurs robustes par cluster**
logit credit_access homme age taille_menage educ_primary educ_secondary educ_university secteur_agri secteur_formel asset_score revenu_mensuel i.region, vce(cluster region)






 1. Caractéristiques des demandeurs de crédit
stata
Copier
Modifier
* Sous-échantillon des demandeurs de crédit
gen demandeur_credit = (s06q03 == 1) // 1 si a demandé un crédit

* Graphiques descriptifs
graph bar (percent) sexe, over(milieu_residence) if demandeur_credit == 1
graph bar (percent) agecat, over(sit_matrim) if demandeur_credit == 1
graph bar (percent) nationalite, over(religion) if demandeur_credit == 1
graph bar (percent) instruction, over(csp) if demandeur_credit == 1


2. Caractéristiques des obtenteurs de crédit
stata
Copier
Modifier
* Variable pour type de prêteur : 1=bq/caisse, 2=menage, 3=ONG/coop
tab type_preteur sexe, chi2
tab type_preteur milieu_residence, chi2
tab type_preteur agecat, chi2
tab type_preteur sit_matrim, chi2
tab type_preteur nationalite, chi2
tab type_preteur religion, chi2
tab type_preteur instruction, chi2
tab type_preteur secteur_activite, chi2
tab type_preteur type_logement, chi2
tab type_preteur titre_propriete, chi2

* Ajout de profils lignes (option row)
tab type_preteur sexe, row


 3. Analyse des motifs réels de l'autosélection
stata
Copier
Modifier
* Prédire la proba d'obtention de crédit conventionnel
probit obtention_conventionnel var_indep_1 var_indep_2 ... 
predict p_hat

* Identifier les auto-sélectionnés ayant p_hat > 0.5 mais pas demandé
gen auto_select = (p_hat > 0.5 & demandeur_credit == 0)

* Et parmi eux, ceux qui disent avoir besoin de crédit
gen auto_select_besoin = auto_select == 1 & besoin_credit == 1

* Motifs
tab motif_non_dmd if auto_select_besoin == 1



4. Tests d'asymétrie d'information (test de Chiappori & Salanié)
Étape 1 : Estimer la proba d'obtention de crédit

probit obtention_conventionnel x1 x2 x3 ...
predict eps_hat, residuals

Étape 2 : Estimer le taux d'intérêt (MCO)

reg interet x1 x2 x3 ...
predict eta_hat, residuals

Étape 3 : Calcul de la statistique du test
gen eps_eta = eps_hat * eta_hat
gen eps2_eta2 = eps_hat^2 * eta_hat^2

sum eps_eta
scalar num = r(sum)
scalar num2 = num^2

sum eps2_eta2
scalar den = r(sum)

scalar Wn = num2 / den
di "Statistique de test Wn = " Wn
Étape 4 : Comparer à la table du Khi2

display chi2tail(1, Wn) // p-value








***********************************************************************************************************************************************************************************************************************************************************************************COURBES DE KERNEL PROBABILITE DE DEFAUT DANS LE MEME GRAPHIQUE

** Générer le graphique 2018 et extraire les coordonnées 
use "C:\MITACS\STAGE\DONNEES\base2018\proba18.dta", clear
kdensity phat_defaut18, generate(x18 y18)
keep x18 y18
save densite18.dta, replace

** Renommer les coordonnées de 2018 pour faciliter la fusion, enlever les doublons
rename x18 x
rename y18 y18
bysort x: gen count=_N
list x if count>1
collapse (mean) y18, by(x)
sort x
save densite18.dta, replace

** Générer le graphique 2022 et extraire les coordonnées
use "C:\MITACS\STAGE\DONNEES\bases\proba22.dta", clear
kdensity phat_defaut22, generate(x22 y22)
keep x22 y22
save densite22.dta, replace

** Renommer les coordonnées de 2022 pour faciliter la fusion, enlever les doublons
rename x22 x
rename y22 y22
bysort x: gen count=_N
list x if count>1
collapse (mean) y22, by(x)
sort x
save densite22.dta, replace

** Fusionner les coordonnées des deux années
use densite18.dta, clear
merge 1:1 x using densite22.dta

*joinby x using densite22.dta

*twoway (line y18 x, lcolor(blue) lwidth(medthick) legend(label(1 "2018"))) ///
       (line y22 x, lcolor(red) lwidth(medthick) legend(label(2 "2022"))), ///
       title("Densité de Kernel de Pr(default) 2018 vs 2022") ///
       legend(order(1 2) pos(11)) ///
       ytitle("Densité") xtitle("Pr(default)")

****Générer les coordonnées des lois normales
// Moyenne et écart-type pour 2018
sum x if !missing(y18)
local mx18 = r(mean)
local sx18 = r(sd)

// Moyenne et écart-type pour 2022
sum x if !missing(y22)
local mx22 = r(mean)
local sx22 = r(sd)

// Normale ajustée 2018
gen y_norm18 = normalden((x-`mx18')/`sx18')/`sx18'

// Normale ajustée 2022
gen y_norm22 = normalden((x-`mx22')/`sx22')/`sx22'

** Courbes 
twoway ///
    (line y18 x, lcolor(blue) lwidth(medthick) legend(label(1 "2018 - Kernel"))) ///
    (line y22 x, lcolor(red) lwidth(medthick) legend(label(2 "2022 - Kernel"))) ///
    (line y_norm18 x, lcolor(blue) lpattern(dash) lwidth(thin) legend(label(3 "2018 - Normale"))) ///
    (line y_norm22 x, lcolor(red) lpattern(dash) lwidth(thin) legend(label(4 "2022 - Normale"))), ///
    title("Densités de Kernel et Loi Normale ajustée (2018 vs 2022)") ///
    legend(order(1 3 2 4) pos(11)) ///
    ytitle("Densité") xtitle("Pr(default)")

save densite

************************************************************************************************************************************************************************************************ TEST D'INDEPENDANCE - CHI-DEUX - DIAGRAMMES ***************************

************FUSION DES DEUX BASES *****************************************************
** Générer une variable classe_défaut pour 2018
use "C:\MITACS\STAGE\DONNEES\base2018\proba18.dta", clear


gen classe_def = .
replace classe_def = 1 if phat_defaut18 >= 0 & phat_defaut18 < 0.2
replace classe_def = 2 if phat_defaut18 >= 0.2 & phat_defaut18 < 0.3
replace classe_def = 3 if phat_defaut18 >= 0.3 & phat_defaut18 < 0.4
replace classe_def = 4 if phat_defaut18 >= 0.4 & phat_defaut18 < 0.5
replace classe_def = 5 if phat_defaut18 >= 0.5 & phat_defaut18 < 0.6
replace classe_def = 6 if phat_defaut18 >= 0.6 & phat_defaut18 < 0.7
replace classe_def = 7 if phat_defaut18 >= 0.7 & phat_defaut18 <= 1

label define classe 1 "0-0.2" 2 "0.2-0.3" 3 "0.3-0.4" 4 "0.4-0.5" ///
     5 "0.5-0.6" 6 "0.6-0.7" 7 "0.7-1.0"
label values classe_def classe

gen annee = 2018
save base18modif.dta, replace

/*gen classe_defaut = .
recode phat_defaut18 (0/0.2=1) (0.2/0.3=2) (0.3/0.4=3) (0.4/0.5=4) ///
    (0.5/0.6=5) (0.6/0.7=6) (0.7/1=7), gen(classe_defaut)

label define classe 1 "0-0.2" 2 "0.2-0.3" 3 "0.3-0.4" 4 "0.4-0.5" 5 "0.5-0.6" 6 "0.6-0.7" 7 "0.7-1.0"
label values classe_defaut classe

gen annee = 2018
save base18modif.dta, replace*/

** Générer une variable classe_défaut pour 2022
use "C:\MITACS\STAGE\DONNEES\bases\proba22.dta", clear

gen classe_def = .
replace classe_def = 1 if phat_defaut22 >= 0 & phat_defaut22 < 0.2
replace classe_def = 2 if phat_defaut22 >= 0.2 & phat_defaut22 < 0.3
replace classe_def = 3 if phat_defaut22 >= 0.3 & phat_defaut22 < 0.4
replace classe_def = 4 if phat_defaut22 >= 0.4 & phat_defaut22 < 0.5
replace classe_def = 5 if phat_defaut22 >= 0.5 & phat_defaut22 < 0.6
replace classe_def = 6 if phat_defaut22 >= 0.6 & phat_defaut22 < 0.7
replace classe_def = 7 if phat_defaut22 >= 0.7 & phat_defaut22 <= 1

label define classe 1 "0-0.2" 2 "0.2-0.3" 3 "0.3-0.4" 4 "0.4-0.5" ///
     5 "0.5-0.6" 6 "0.6-0.7" 7 "0.7-1.0"
label values classe_def classe

gen annee = 2022
save base22modif.dta, replace

*******

* Étape 1 : charger proba18.dta et stocker ses variables
use base18modif.dta, clear
ds
local vars18 `r(varlist)'

* Étape 2 : charger proba22.dta et stocker ses variables
use base22modif.dta, clear
ds
local vars22 `r(varlist)'

* Étape 3 : identifier les variables communes
local commonvars
foreach v of local vars22 {
    if wordcount("`vars18'") > 0 & strpos("`vars18'", "`v'") {
        local commonvars `commonvars' `v'
    }
}

* Étape 4 : extraire les variables communes depuis proba22.dta
use base18modif.dta, clear
if "`commonvars'" != "" {
    keep `commonvars'
} 
else {
    display "No common variables to keep."
}
save Kideu_communes_18_22.dta, replace

*****************FUSION
cd "C:\MITACS\STAGE\DONNEES\bases"
****1. Ajouter la variable year dans chaque base
* Base 2018
use Kideu_communes_18_22.dta, clear
gen ye = 2018
save Kideu_communes_18_22_ye.dta, replace

* Base 2022
use base22modif.dta, clear
gen ye = 2022
save base22modif_ye.dta, replace

****************************************************************************************************************************************************************************************

/*use Kideu_communes_18_22_ye.dta, clear
use proba22_ye.dta, clear

use vars_communes_18_22_ye.dta, clear
describe
log using vars_communes_desc.txt, replace
describe
log close

use proba22_ye.dta, clear
describe
log using proba22_ye.txt, replace
describe
log close*/

*******************************************************
* Harmonisation des types de variables dans proba22_ye
*******************************************************
use base22modif_ye.dta, clear

* Conversion de variables en string (doivent correspondre à str dans l'autre base)
tostring IDIND grappe_r menage_r numind_r grappe menage ea em s01q03c, replace

* Conversion en double pour correspondance avec vars_communes
recast double s06q05 s03q37__3 s02q01__2 s02q32

* Sauvegarde du fichier corrigé
save "base22modif_ye_str.dta", replace

*********************************************************
* Harmonisation dans vars_communes_18_22_ye (si nécessaire)
*********************************************************
use Kideu_communes_18_22_ye.dta, clear

* Conversion en string pour correspondre à proba22
tostring em s01q03c s01q03a ea, replace

* Sauvegarde du fichier corrigé
save "Kideu_communes_18_22_str.dta", replace

** Superposition des deux bases
use Kideu_communes_18_22_str.dta, clear
append using base22modif_ye_str.dta

** Sauvegarder le fichier combiné
save "Kideu_combine.dta", replace
use Kideu_combine.dta, clear

** Test de Chi-deux d'indépendance
tabulate annee classe_def, chi2 row col

** Diagrammes 

graph bar (count), over(classe_def) over(annee) ///
    legend(label(1 "2018") label(2 "2022")) ///
    title("Distribution des probabilités de défaut par classe") ///
    ytitle("Effectif")

	
graph bar (percent), over(classe_def) over(annee) ///
    title("Distribution (%) des classes de probabilité de défaut") ///
    ytitle("Pourcentage")
	
	
* Créer un jeu de données avec les pourcentages
clear
input annee str10 classe_def float pourcentage
2018 "0-0.2"    10.15
2018 "0.2-0.3"  35.34
2018 "0.3-0.4"  30.62
2018 "0.4-0.5"  18.46
2018 "0.5-0.6"   5.18
2018 "0.6-0.7"   0.25
2018 "0.7-1.0"   0.00
2022 "0-0.2"     0.01
2022 "0.2-0.3"   0.92
2022 "0.3-0.4"  11.79
2022 "0.4-0.5"  38.07
2022 "0.5-0.6"  36.89
2022 "0.6-0.7"  11.28
2022 "0.7-1.0"   1.03
end

* Définir l'ordre des catégories
encode classe_def, gen(classe_num) label(classe_label)
recode classe_num (1=1 "0-0.2") (2=2 "0.2-0.3") (3=3 "0.3-0.4") ///
                  (4=4 "0.4-0.5") (5=5 "0.5-0.6") (6=6 "0.6-0.7") ///
                  (7=7 "0.7-1.0"), gen(classe_ordre)

* Créer l'histogramme groupé
graph hbar (asis) pourcentage, ///
    over(classe_ordre, sort(classe_ordre) label(labsize(small))) ///
    over(annee) ///
    blabel(bar, format(%4.1f) size(small)) ///
    ytitle("Pourcentage (%)") ///
    scheme(s1color) ///
    legend(off)
	*************************************************************************************************** DISTRIBUTION NON PARAMETRIQUE DE LA PROBABILITE DE DEFAUT
use Kideu_combine.dta, clear 

* Trier les observations 
drop phat_defaut

gen phat_defaut = .
replace phat_defaut = phat_defaut18 if ye == 2018
replace phat_defaut = phat_defaut22 if ye == 2022


* Trier et calculer le cumul
sort annee phat_defaut
by annee: gen cumul_defaut = sum(defaut)

* Tracer
twoway (line phat_defaut cumul_defaut if annee==2018, lcolor(blue) lwidth(medthick) legend(label(1 "2018"))) ///
       (line phat_defaut cumul_defaut if annee==2022, lcolor(red) lwidth(medthick) legend(label(2 "2022"))) ///
       , title("Distribution empirique de la probabilité de défaut") ///
       xtitle("Nombre cumulé d'individus en défaut") ///
       ytitle("Probabilité de défaut") ///
       legend(order(1 2) pos(11))

save "Kideu_combine.dta", replace

******************************************************************************************************VARIABLE DE DEFAUT A PARTIR DE L'OBTENTION DE CREDIT************************
cd "C:\MITACS\STAGE\DONNEES\bases"
use Kideu_combine.dta, clear

*Nouvelle variable défaut de paiement à partir de l'obtention de crédit

gen defautt=0
replace defautt=1 if s06q05==2
replace defautt=. if s06q05==.

* demande de credit par établissement : 1)conventionel=banques,caisse rurales,ong et cooperatives 2)banque=banques et caisse rurales 3)ong=ong et cooperatives
gen defautt_conventionel=defautt*conventionel
gen defautt_banque=defautt*banque
gen defautt_menages=defautt*menages
gen defautt_ong=defautt*ong

tab defautt_conventionel if taspc==1 & ye==2022


**Régression Probit du défautt
probit defautt age age2 hhsize diplome sexe milieu islam chris seul mono primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2018
predict pr_defautt18
estimates store h01

probit defautt age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2022
predict pr_defautt22
estimates store h02

probit defautt_conventionel age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2018
predict pr_defautt_conv18
estimates store h03

probit defautt_conventionel age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2022
predict pr_defautt_conv22
estimates store h04

probit defautt_banque age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2018
predict pr_defautt_banque18
estimates store h05

probit defautt_banque age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2022
predict pr_defautt_banque22
estimates store h06

probit defautt_menages age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2018
predict pr_defautt_men18
estimates store h07

probit defautt_menages age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2022
predict pr_defautt_men22
estimates store h08

probit defautt_ong age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2018
predict pr_defautt_ong18
estimates store h09

probit defautt_ong age age2 hhsize diplome sexe milieu islam chris seul mono   primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2022
predict pr_defautt_ong22
estimates store h10

outreg2 [h01 h02] using regression.doc, replace

esttab h01 h02, se star label

*****
gen pr_defautt = .
replace pr_defautt = pr_defautt18 if ye == 2018
replace pr_defautt = pr_defautt22 if ye == 2022

* Trier et calculer le cumul
sort annee pr_defautt
by annee: gen cumul_defautt = sum(defautt)

* Tracer
twoway (line pr_defautt cumul_defautt if annee==2018, lcolor(blue) lwidth(medthick) legend(label(1 "2018"))) ///
       (line pr_defautt cumul_defautt if annee==2022, lcolor(red) lwidth(medthick) legend(label(2 "2022"))) ///
       , title("Distribution empirique de la probabilité de défaut") ///
       xtitle("Nombre cumulé d'individus en défaut") ///
       ytitle("Probabilité de défaut") ///
       legend(order(1 2) pos(11))

save "Kideu_combine.dta", replace




******************************************************************************************************** TEST DE DIFFERENCE DE L'ACCEPTATION DU CREDIT************************
cd "C:\MITACS\STAGE\DONNEES\bases"
use Kideu_combine.dta, clear

prtest credit, by(annee)

prtest credit_conventionel, by(annee)


ttest pr_credit_conv, by(annee)



**********************************************************************************************************************************************************************************TESTS DE DIFFERENCE DE LA PROBA DE DEFAUT POUR DES CARACTERISTIQUES SIMILAIRES****

cd "C:\MITACS\STAGE\DONNEES\bases"
use Kideu_combine.dta, clear

**Générer des déciles du niveau de revenus
xtile rev = s04q58, nq(10)
tab rev

xtile rev1 = s04q58, nq(5)
tab rev1

** Voir les croisements de variables qui ont le pus d'effectif
/*table age age2 hhsize diplome sexe milieu bank cm, stat(freq) sort 


preserve
contract age age2 hhsize diplome sexe milieu bank cm
sort _freq
list age age2 hhsize diplome sexe milieu bank cm _freq, descending
restore

*ou

preserve
contract age hhsize diplome sexe milieu bank annee
gsort -_freq
list age hhsize diplome sexe milieu bank annee _freq in 1/30
restore
*ou*/

preserve
drop if missing(age, diplome, sexe, rev, annee)
contract age hhsize diplome sexe rev if taspc==1
gsort -_freq
list age diplome sexe rev _freq in 1/30
restore

preserve
drop if missing(sexe, annee, rev1)
contract sexe annee rev1 if taspc==1
gsort -_freq
list sexe annee rev1 _freq in 1/10
restore

save "Kideu_combine.dta", replace

****************************
******femmes non diplômées, âgées de 25 à 40 ans, actives, disposant d'un compte bancaire, étant cheffes de ménages de 3 à 13 membres, gagnant un revenu inférieur aux 20% les plus élevés : 384 en 2018 et 262 en 2022

**************** Régressions avec des variables fixées
probit defautt age hhsize diplome sexe rev bank cm if taspc==1 & ye==2018 & age >= 25 & age <= 40 & hhsize >= 3 & hhsize <= 13 & diplome == 0 & sexe == 0 & rev<= 5 & bank == 1 & cm == 1
predict pr_def18


probit defautt age hhsize diplome sexe rev bank cm if taspc==1 & ye==2022 & age >= 25 & age <= 40 & hhsize >= 3 & hhsize <= 13 & diplome == 0 & sexe == 0 & rev<= 8 & bank == 1 & cm == 1
predict pr_def22

drop pr_def
gen pr_def = .
replace pr_def = pr_def18 if ye == 2018
replace pr_def = pr_def22 if ye == 2022

* Trier et calculer le cumul
sort annee pr_def
by annee: gen cumul_def = sum(defautt)

* Tracer
twoway (line pr_def cumul_def if annee==2018, lcolor(blue) lwidth(medthick) legend(label(1 "2018"))) ///
       (line pr_def cumul_def if annee==2022, lcolor(red) lwidth(medthick) legend(label(2 "2022"))) ///
       , title("Distribution empirique avec variables fixées") ///
       xtitle("Nombre cumulé d'individus en défaut") ///
       ytitle("Probabilité de défaut") ///
       legend(order(1 2) pos(11))

* Test de différence 
ttest pr_def, by(annee)


****************************
******hommes non diplômées, âgées de 35 à 40 ans, actives, ne disposant pas d'un compte bancaire, de ménages de 5 à 7 membres

**************** Régressions avec des variables fixées
probit defautt age hhsize diplome sexe bank if taspc==1 & ye==2018 & age >= 35 & age <= 40 & hhsize >= 5 & hhsize <= 7 & diplome == 0 & sexe == 1 & bank == 0 
predict pr_def18a


probit defautt age hhsize diplome sexe bank if taspc==1 & ye==2022 & age >= 35 & age <= 40 & hhsize >= 5 & hhsize <= 7 & diplome == 0 & sexe == 1 & bank == 0
predict pr_def22a

gen pr_defa = .
replace pr_defa = pr_def18a if ye == 2018
replace pr_defa = pr_def22a if ye == 2022

* Trier et calculer le cumul
sort annee pr_defa
by annee: gen cumul_defa = sum(defautt)

* Tracer
twoway (line pr_defa cumul_defa if annee==2018, lcolor(blue) lwidth(medthick) legend(label(1 "2018"))) ///
       (line pr_defa cumul_defa if annee==2022, lcolor(red) lwidth(medthick) legend(label(2 "2022"))) ///
       , title("a Distribution empirique avec variables fixées") ///
       xtitle("Nombre cumulé d'individus en défaut") ///
       ytitle("Probabilité de défaut") ///
       legend(order(1 2) pos(11))

* Test de différence 
ttest pr_defa, by(annee)


******hommes non diplômées, âgées de 35 à 40 ans, actives, ne disposant pas d'un compte bancaire, de ménages de 5 à 7 membres

**************** Régressions avec des variables fixées
probit defautt age hhsize diplome sexe milieu islam chris seul mono primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2018 & rev1==2
predict pr_def18b


probit defautt age hhsize diplome sexe milieu islam chris seul mono primaire tertiaire villas compartiment isole prop_titre sans_titre locataire faible_rev bank cm if taspc==1 & ye==2022 & rev1<=2
predict pr_def22b

gen pr_defa = .
replace pr_defa = pr_def18a if ye == 2018
replace pr_defa = pr_def22a if ye == 2022

* Trier et calculer le cumul
sort annee pr_defa
by annee: gen cumul_defa = sum(defautt)

* Tracer
twoway (line pr_defa cumul_defa if annee==2018, lcolor(blue) lwidth(medthick) legend(label(1 "2018"))) ///
       (line pr_defa cumul_defa if annee==2022, lcolor(red) lwidth(medthick) legend(label(2 "2022"))) ///
       , title("a Distribution empirique avec variables fixées") ///
       xtitle("Nombre cumulé d'individus en défaut") ///
       ytitle("Probabilité de défaut") ///
       legend(order(1 2) pos(11))

* Test de différence 
ttest pr_defa, by(annee)




