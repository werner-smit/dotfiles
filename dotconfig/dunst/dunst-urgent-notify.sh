#!/bin/bash
echo "$(date) $1 $2 $3 $4 $5 $6" >> /tmp/test_script

if [[ $1 =~ Firefox ]] 
then 
    wmctrl -r Firefox -b add,demands_attention;
    #$1 = "Firefox"; fi
else
    xdotool search --classname $1 set_window --urgency 1 %@
fi;
#wmctrl -r $1 -b add,demands_attention
