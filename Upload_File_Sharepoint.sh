FilePath=$1
Folder=$2
File_Name=$3

#export http_proxy="lvs1-pzen.paypalcorp.com:80/"
export http_proxy="proxy-pzen.paypalcorp.com:80/"

export https_proxy=$http_proxy

token=$(cat //data/infa_shared/EBAY_SHR_COMMON/scripts/access_token.txt)

##token=$(sh //data/infa_shared/EBAY_SHR_COMMON/scripts/get_access_token.sh)

curl -v -X POST -H "Accept: application/json;odata=nometadata" -H "Authorization: Bearer $token" -H "Content-Type: multipart/form-data" --data-binary "@$FilePath" "https://paypal.sharepoint.com/sites/MasterDataManagement/_api/Web/GetFolderByServerRelativeUrl('$Folder')/Files/add(overwrite=true,url='$File_Name')"
