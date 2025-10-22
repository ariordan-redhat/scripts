#!/bin/zsh
echo -n "Enter 1 for self-managed \n
Enter 2 for cloud-service \n"
read option
if [[ $option == 1 ]]
then
echo "You selected self-managed\n. Checking links for self-managed guides.."
elif [[ $option == 2 ]]
then
echo "You selected cloud-service\n. Checking links for cloud-service guides"
else
echo "Not a valid option"
fi
case $option in 
	1)
	for i in `ls -d *`
	do
	if [[ $i == "_artifacts" || $i == "assemblies" && $i == "snippets" && $i == "upstream" || $i == "modules" || $i == "README.md" || $i == "images" ]]
	then
    echo "Skipping $i, either not a guide or not a self-managed guide"
    elif [[ $i == self-managed* ]]
    then
	echo "Checking the following self-managed guide: $i"
	find $i -type f -name '*.adoc' | asciidoc-aware-link-check --stdin --quiet
	fi
	done
    ;;    
     
	2)
    for i in `ls -d *`
    do
	if [[ $i == self-managed* || $i == "_artifacts" || $i == "assemblies" || $i == "snippets" || $i == "upstream" || $i == "modules" || $i == "README.md" || $i == "images" ]]
	then
    echo "Skipping $i, either not a guide or not a cloud-service guide"
    else
	echo "Checking the following cloud-service guide: $i"
	find $i -type f -name '*.adoc' | asciidoc-aware-link-check --stdin --quiet
	fi
	done
    ;;
esac

