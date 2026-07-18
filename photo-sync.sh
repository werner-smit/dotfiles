#!/bin/bash
echo "$(date) -- $1" >> /home/werner/dotfiles/rm-me 
zenity --text="I am a notification!" &>>  /home/werner/dotfiles/rm-me
echo $? >> /home/werner/dotfiles/rm-me 



