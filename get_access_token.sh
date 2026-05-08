. /app/home/.bash_profile

#export http_proxy="lvs1-pzen.paypalcorp.com:80/"
export http_proxy="proxy-pzen.paypalcorp.com:80/"

export https_proxy=$http_proxy

export CurrentDateTime=`date '+%m-%d-%Y:%H:%M:%S'`

LOG=/data/infa_shared/EBAY_SHR_COMMON/scriptlogs/generate_access_token.log;export LOG

x=$(grep client_id /data/infa_shared/EBAY_SHR_COMMON/SrcFiles/.logon_sharepoint | cut -c11-)
y=$(grep secret /data/infa_shared/EBAY_SHR_COMMON/SrcFiles/.logon_sharepoint | cut -c8-)

id=$(echo "$x" | openssl enc -base64 -d)
secret=$(echo "$y" | openssl enc -base64 -d)

wwwauthenticate=$(curl -i -H "Authorization: Bearer" -s "https://paypal.sharepoint.com/_vti_bin/client.svc/" | grep -i "www-authenticate")
bearer_realm=$(echo $wwwauthenticate | awk -F"," '{print $1}' | awk -F"=" '{print $2}' | tr -d '"')
app_id=$(echo $wwwauthenticate | awk -F"," '{print $2}' | awk -F"=" '{print $2}'  | tr -d '"')

grant_type="grant_type=client_credentials"
cl_id="client_id=$id"
cl_secret="client_secret=$secret"
res="resource=$app_id/paypal.sharepoint.com@$bearer_realm"
url="https://accounts.accesscontrol.windows.net/$bearer_realm/tokens/OAuth/2"
content_type="Conent-Type: application/x-www-form-urlencoded"

#access_token=$(curl -X POST -H $content_type --data-urlencode $grant_type --data-urlencode $cl_id --data-urlencode $cl_secret --data-urlencode $res -s $url | awk -F":" '{print $NF}' | tr -d '"}')

access_token=$(curl -X POST -H $content_type --data-urlencode $grant_type --data-urlencode $cl_id --data-urlencode $cl_secret --data-urlencode $res -s $url)

token=$(echo "$access_token" | grep -o '"access_token":"[^"]*"' | awk -F'"' '{print $4}')

echo $token > /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt


#echo $access_token > /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt
#remove_junk=$(sed -i 's/\r/\n/g' /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt)

#if [[ $(cat /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt | grep html) ]]; then

#token=$(sed -n 5,5p /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt | tr -d '\n ')
#echo $token > /data/infa_shared/EBAY_SHR_COMMON/scripts/access_token.txt
#rm -f /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt

#else

mv  /data/infa_shared/EBAY_SHR_COMMON/scripts/token.txt /data/infa_shared/EBAY_SHR_COMMON/scripts/access_token.txt

#fi

if [ $? == 0 ]; then
echo -e "$CurrentDateTime : INFO : Access token generated successfully" >> $LOG

else

echo -e "$CurrentDateTime : INFO : Failed to generate access token" >> $LOG

fi
