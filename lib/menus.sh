draw_menu(){
    read -rp "Enter your name > " name
    echo -e "Choose a difficulty: "
    echo -e "[1] \033[32mApprentice\033[0m: 7 sanity, 45s time"
    echo -e "[2] \033[33mCultist\033[0m: 5 sanity, 30s time"
    echo -e "[3] \033[31mMadman\033[0m: 3 sanity, 15s time"
    read -rp "> " choice
    if [ $choice -eq 1 ]; then
        time_lim=45
        max_sanity=7
        difficulty="Apprentice"
    elif [ $choice -eq 2 ]; then
        time_lim=30
        max_sanity=5
        difficulty="Cultist"
    elif [ $choice -eq 3 ]; then
        time_lim=15
        max_sanity=3
        difficulty="Madman"
    else
        echo "Invalid choice. Defaulting to Cultist."
        time_lim=30
        max_sanity=5
        difficulty="Cultist"
    fi
}
draw_leaderboard(){
    local file="$DIR/data/highscores.txt"
    local esc=$'\033'
    if [[ ! -f "$file" ]]; then
        echo "No scores yet"
        return
    fi

    declare -a lblines=()

    while IFS= read -r line || [[ -n "$line" ]]; do
        lblines+=("$line")
    done < "$file"
    clear
    echo "LEADERBOARD"
    echo -e "======================================================================"
    printf "| %-15s | %8s | %-20s | %14s |\n" \ "NAME" "SEALED" "DATE" "DIFFICULTY"
    echo "----------------------------------------------------------------------"
    for line in "${lblines[@]}"; do
        temp="${line#Name: }"
        lbname="${temp%% Sealed:*}"

        temp="${line#*Sealed: }"
        lbsealed="${temp%% on *}"

        temp="${line#*on }"
        date="${temp%% Difficulty:*}"

        lbdifficulty="${line##*Difficulty: }"
        lbdifficulty_pad=$(printf "%14s" "$lbdifficulty")
        case "$lbdifficulty" in
            Apprentice) lbdifficulty="${esc}[32m$lbdifficulty_pad${esc}[0m" ;;
            Cultist) lbdifficulty="${esc}[33m$lbdifficulty_pad${esc}[0m" ;;
            Madman) lbdifficulty="${esc}[31m$lbdifficulty_pad${esc}[0m" ;;
        esac
        printf "| %-15s | %8s | %-20s | %s |\n" \ "$lbname" "$lbsealed" "$date" "$lbdifficulty"
    done
    echo -e "======================================================================"

}
