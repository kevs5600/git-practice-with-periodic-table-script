#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"
if [[ $1 =~ [0-9]+$ ]]
then
  ELEMENT=$($PSQL "SELECT * FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number = $1")
  if [[ -z $ELEMENT ]]
  then
    echo I could not find that element in the database.
  else
    echo "$ELEMENT" | while read TYPE_ID BAR ATO_NUM BAR SYMBOL BAR NAME BAR ATO_MASS BAR MEL_P_C BAR BOI_P_C BAR TYPE
    do
      echo -e "The element with atomic number $1 is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATO_MASS amu. $NAME has a melting point of $MEL_P_C celsius and a boiling point of $BOI_P_C celsius."
    done
  fi
elif [[ $1 ]]
then
  ELEMENT=$($PSQL "SELECT * FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE name ILIKE '$1' OR symbol ILIKE '$1'")
  if [[ -z $ELEMENT ]]
  then
    echo I could not find that element in the database.
  else
    echo "$ELEMENT" | while read TYPE_ID BAR ATO_NUM BAR SYMBOL BAR NAME BAR ATO_MASS BAR MEL_P_C BAR BOI_P_C BAR TYPE
    do
      echo -e "The element with atomic number $ATO_NUM is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATO_MASS amu. $NAME has a melting point of $MEL_P_C celsius and a boiling point of $BOI_P_C celsius."
    done
  fi
else
  echo -e "Please provide an element as an argument."
fi