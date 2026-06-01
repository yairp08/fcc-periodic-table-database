PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# if no arguments
if [[ -z $1 ]]; then
  echo -e "Please provide an element as an argument."
  exit
# get element from argument
elif [[ $1 =~ ^[0-9]+$ ]]; then
  GET_ELEMENT_FROM_ARGUMENT="$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number=$1")"
else
  GET_ELEMENT_FROM_ARGUMENT="$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$1' OR name='$1'")"
fi

# check if element exists
if [[ -z $GET_ELEMENT_FROM_ARGUMENT ]]; then
  echo "I could not find that element in the database."
  exit
else
# get element data
  GET_ELEMENT_DATA="$($PSQL "SELECT atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius \
                    FROM properties p \
                    JOIN elements e USING(atomic_number) \
                    JOIN types t USING(type_id) \
                    WHERE atomic_number='$GET_ELEMENT_FROM_ARGUMENT'")"
fi

#check get_element_ data
if [[ -z $GET_ELEMENT_DATA ]]; then
  echo "I could not find that element in the database."
  exit
else
#print element data formatted with IFS
  echo "$GET_ELEMENT_DATA" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE ATOMIC_MASS MELTING_POINT_CELSIUS BOILING_POINT_CELSIUS 
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT_CELSIUS celsius and a boiling point of $BOILING_POINT_CELSIUS celsius."
  done
fi
