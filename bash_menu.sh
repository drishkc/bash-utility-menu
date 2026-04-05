#!/usr/bin/bash

while true; do
   echo "1.PWD"
   echo "2.LS"
   echo "3.RM"
   echo "4.Exit"

   read -p "Enter your choice:" choice

   case $choice in 
      1) echo "current directory:"  
         pwd;;
      2) echo "Files in Current Directory: "
         ls -l ;;
      3) read -p "Enter file name to delete: " file
         if [-f "$file"]; then
            rm "$file"
            echo "$file deleted successfully."
         else 
             echo "file doesnot exist."
         fi 
         ;;
      4) echo "Exitting..." 
         break
         ;; 
      *) echo "Invalid Choice" ;;
   esac
done