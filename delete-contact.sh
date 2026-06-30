set -euo pipefail

source search-contacts.sh

delete_contact() {
    local search_result
    search_result=$(search_contacts)   # first search, hits contacts.txt

    local line_counts
    line_counts=$(printf '%s\n' "$search_result" | wc -l)

    while [[ "$line_counts" -gt 1 ]]; do
        echo "$search_result"
        read -p "Multiple matches, narrow your search: " term
        search_result=$(printf '%s\n' "$search_result" | grep -i "$term")
        line_counts=$(printf '%s\n' "$search_result" | wc -l)
    done

    read -p "Final match, type y to confirm delete: $search_result " action

    if [[ "$action" == "y" ]]; then
        grep -vxF "$search_result" contacts.txt > temp.txt
        mv temp.txt contacts.txt
        echo "successfully removed $search_result"
    fi
}