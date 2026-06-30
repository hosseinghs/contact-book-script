set -euo pipefail

get_contacts() {
    if [[ ! -f contacts.txt ]]; then
        echo "No contacts! add one first!"
        return
    fi

    while read contact; do
        echo "$contact"
    done < contacts.txt
}