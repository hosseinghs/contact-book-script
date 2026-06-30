set -euo pipefail

source get-contacts.sh
source create-contact.sh
source delete-contact.sh
source search-contacts.sh

while true; do
    echo "1) Create New Contact.  2) Get Contacts List.  3) Search Through Contacts.  4) Delete Contact.  5) Exit."
    read -p "Choose: " choice

    if [[ $choice -eq 1 ]]; then
        create_contact
    elif [[ $choice -eq 2 ]]; then
        get_contacts
    elif [[ $choice -eq 3 ]]; then
        search_contacts
    elif [[ $choice -eq 4 ]]; then
        delete_contact
    elif [[ $choice -eq 5 ]]; then
        echo "Bye Bye Aghayeee SIIIIIC"
        exit 0
    fi
done