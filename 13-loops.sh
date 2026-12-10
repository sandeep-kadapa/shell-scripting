#!/bin/bash

i=1

for i in 1 2 3 4 5   # or {1..2}
do
    echo $i
done

# while [ $i -le 5 ]
# do
#    echo "$i"
#    i=$((i+2))
# done

# until [ $i -gt 6 ]
# do
#    echo "$i"
#    i=$((i+1))
# do