#From the productovoty tips and tricks gChat
# I won't need this, but it's a great example of a bash while statement
#  find the regional split of all the participants added to a particular Google group? I've ~90 associates in a group and need to find a suitable time for recurring meetings and knowledge of regional split would help me make better decisions.

# Assuming you have a text file with the email addresses of the people in it, and that file is called emails.txt, and you are connected to the Red Hat VPN, that command may do what you need

while read line; do KERBID=$(echo $line | cut -d"@" -f1); echo $(ldapsearch -x -h ldap.corp.redhat.com -b "ou=users,dc=redhat,dc=com" "uid=$KERBID" | grep -w rhatGeo | cut -d":" -f2 | awk '{print $1}'); done < emails.txt   | sort | uniq -c | sort -n
