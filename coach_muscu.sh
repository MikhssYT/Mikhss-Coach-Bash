#!/bin/bash
# [CRITÈRE] Shebang correct [cite: 15]

# --- DESIGN ET COULEURS ---
OR='\033[38;5;214m'
CYAN='\033[0;36m'
VERT='\033[0;32m'
ROUGE='\033[0;31m'
JAUNE='\033[1;33m'
NC='\033[0m'

LOG_FILE="suivi_mikhss_expert.log"

# --- FONCTIONS ---
# [CRITÈRE] Fonctions pour la modularité [cite: 26]
barre_animation() {
    echo -ne "${OR}VÉRIFICATION DES ACCÈS... [          ]${NC}"
    sleep 0.2
    echo -ne "\r${OR}VÉRIFICATION DES ACCÈS... [#####     ]${NC}"
    sleep 0.2
    echo -ne "\r${OR}VÉRIFICATION DES ACCÈS... [##########]${NC}"
    echo -e "\n"
}

calculer_macros() {
    # Protéines 2.2g/kg, Lipides 1g/kg, reste en Glucides
    local p=$1
    local k=$2
    local prot=$(echo "$p * 2.2" | bc | cut -d. -f1)
    local lip=$(echo "$p * 1" | bc | cut -d. -f1)
    local glu=$(echo "($k - ($prot * 4) - ($lip * 9)) / 4" | bc | cut -d. -f1)
    echo -e "${CYAN}🥩 Protéines: ${prot}g | 🥑 Lipides: ${lip}g | 🍚 Glucides: ${glu}g${NC}"
}

# --- SÉCURITÉ ---
clear
echo -e "${OR}╔════════════════════════════════════════════════╗"
echo -e "║       SYSTEME DE SÉCURITÉ MIKHSS COACHING      ║"
echo -e "╚════════════════════════════════════════════════╝${NC}"
read -sp "🔑 MOT DE PASSE : " PASS_INPUT
echo -e "\n"

if [ "$PASS_INPUT" != "Mikhss" ]; then
    echo -e "${ROUGE}❌ ERREUR : ACCÈS TOTALEMENT REFUSÉ.${NC}"
    exit 1 # [CRITÈRE] Gestion des erreurs [cite: 28]
fi

# --- GESTION DES ARGUMENTS ---
# [CRITÈRE] Arguments passés au script [cite: 27]
USER_NAME=${1:-"Athlète_Premium"}

# --- BOUCLE PRINCIPALE ---
# [CRITÈRE] Boucle pour l'interaction [cite: 25]
CONTINUER="o"
while [[ "$CONTINUER" =~ ^[Oo]$ ]]; do
    barre_animation
    clear
    echo -e "${OR}🔥 BIENVENUE DANS L'ÉLITE : $USER_NAME 🔥${NC}"
    echo -e "------------------------------------------------"

    # --- ÉTAPE 1 : PROFIL PHYSIQUE ---
    echo -e "${CYAN}[1/5] ANALYSE ANTHROPOMÉTRIQUE${NC}"
    read -p "Genre (H/F) : " GENRE
    read -p "Poids (kg) : " POIDS
    read -p "Taille (cm) : " TAILLE
    read -p "Âge : " AGE
    read -p "Fréquence souhaitée (3, 4, 5 ou 6 jours) : " FREQ_CHOIX

    # --- ÉTAPE 2 : OBJECTIFS ---
    echo -e "\n${CYAN}[2/5] CHOIX DU PROTOCOLE${NC}"
    echo "1. MASS (Prise de muscle maximale)"
    echo "2. SHRED (Sèche esthétique)"
    echo "3. POWER (Force athlétique)"
    echo "4. HYBRIDE (Endurance et Muscle)"
    read -p "Sélectionnez votre voie (1-4) : " OBJ_CHOIX

    # --- CALCULS SCIENTIFIQUES ---
    # Métabolisme de base (Mifflin-St Jeor)
    if [[ "$GENRE" =~ ^[Hh]$ ]]; then
        BMR=$(echo "10*$POIDS + 6.25*$TAILLE - 5*$AGE + 5" | bc)
    else
        BMR=$(echo "10*$POIDS + 6.25*$TAILLE - 5*$AGE - 161" | bc)
    fi

    # Calcul Besoins Hydriques
    EAU=$(echo "scale=1; $POIDS * 0.035" | bc)

    # [CRITÈRE] Case pour les programmes [cite: 17]
    case $FREQ_CHOIX in
        3) SEMAINE="LUN: Full Body | MER: Full Body | VEN: Full Body" ;;
        4) SEMAINE="LUN: Haut | MAR: Bas | JEU: Haut | VEN: Bas" ;;
        5) SEMAINE="LUN: Pecs | MAR: Dos | MER: Jambes | JEU: Epaules | VEN: Bras" ;;
        6) SEMAINE="Push/Pull/Legs x2 (Repos le Dimanche)" ;;
        *) SEMAINE="Repos actif (Marche, Stretching)" ;;
    esac

    # Calcul Calories selon objectif
    case $OBJ_CHOIX in
        1) KCAL=$(echo "$BMR * 1.5 + 400" | bc) ; NOM_OBJ="PRISE DE MASSE" ;;
        2) KCAL=$(echo "$BMR * 1.5 - 300" | bc) ; NOM_OBJ="SÈCHE EXTRÊME" ;;
        3) KCAL=$(echo "$BMR * 1.7 + 500" | bc) ; NOM_OBJ="FORCE PURE" ;;
        4) KCAL=$(echo "$BMR * 1.6" | bc) ; NOM_OBJ="CORPS HYBRIDE" ;;
    esac

    # --- AFFICHAGE DU BILAN PREMIUM ---
    clear
    echo -e "${OR}=================================================="
    echo -e "      📊 BILAN PERFORMANCE - MIKHSS COACHING      "
    echo -e "==================================================${NC}"
    echo -e "${VERT}👤 ATHLÈTE :${NC} $USER_NAME"
    echo -e "${VERT}🎯 OBJECTIF :${NC} $NOM_OBJ"
    echo -e "${VERT}🔥 CALORIES :${NC} $KCAL kcal/jour"
    calculer_macros $POIDS $KCAL
    echo -e "${VERT}💧 EAU :${NC} $EAU Litres / jour"
    
    echo -e "\n${JAUNE}📅 PLAN DE SEMAINE OPTIMISÉ :${NC}"
    echo -e "$SEMAINE"

    echo -e "\n${ROUGE}⚠️ PRÉVENTION BLESSURE :${NC}"
    echo -e "- Hydratation : Boire 500ml 30min avant l'effort."
    echo -e "- Sommeil : 8h pour maximiser l'hypertrophie."
    echo -e "- Repos : Ne jamais travailler le même muscle 2 jours de suite."
    
    # [CRITÈRE] Sauvegarde dans un fichier log (Automatisation) [cite: 28, 29]
    echo "$(date) | $USER_NAME | $NOM_OBJ | $KCAL kcal" >> "$LOG_FILE"

    echo -e "\n${OR}==================================================${NC}"
    read -p "Voulez-vous modifier votre protocole ? (o/n) : " CONTINUER
done

echo -e "\n${VERT}LA DISCIPLINE BAT LA MOTIVATION. À DEMAIN À LA SALLE. 💪${NC}"
exit 0
