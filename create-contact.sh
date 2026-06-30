set -euo pipefail

create_contact() {
    read -p "what is your name" name
    read -p "what is your phone number" phone_number

    echo "$name - $phone_number" >> contacts.txt
}