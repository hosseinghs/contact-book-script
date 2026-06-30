read -p "enter who you are looking for? " search_term

# -i makes the search_term not case sensitive

grep -i $search_term contacts.txt
