set -euo pipefail

search_contacts() {
    if [[ ! -f contacts.txt ]]; then
        echo "No contacts! add one first!" >&2
        return 1
    fi

    read -p "enter who you are looking for? " search_term

    local result
    result=$(grep -i "$search_term" contacts.txt || true)

    if [[ -z "$result" ]]; then
        echo "No result" >&2
        return 1
    fi

    echo "$result"
}