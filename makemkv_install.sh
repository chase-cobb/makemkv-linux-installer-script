#!/bin/bash

#user specified version to download
install_version=$1

download_url_bin=https://www.makemkv.com/download/old/makemkv-bin-
download_url_oss=https://www.makemkv.com/download/old/makemkv-oss-

if [ -z "$1" ];
then
#grab the contents of the latest download page
download_page_text=$(wget -qO- https://www.makemkv.com/download/ | sed -e 's/<[^>]*>//g')

#parse the results to find the latest version number
#search for string 'MakeMKV x.x.x for Windows' and extract the version number
search_string=$(printf '%s\n' "$download_page_text" | grep -Eo 'MakeMKV [0-9]+\.[0-9]+\.[0-9]+ for Windows' | head -n 1)

#grab the latest version from the search string
latest_version=$(set -- $search_string; echo "$2")
if [ -z "$latest_version" ];
then
echo 'Error: failed to determine the latest MakeMKV version.' >&2
exit 1
fi
latest_version_print="${latest_version} is the latest version!"
echo "${latest_version_print}"
install_version=${latest_version}
download_url_bin=https://www.makemkv.com/download/makemkv-bin-
download_url_oss=https://www.makemkv.com/download/makemkv-oss-
fi

#if user specifies 1.15.4 the installer should fall back to 
#1.15.3 for the makemkv-oss version because of bugs, bugs, bugs
#https://makemkv.com/forum/viewtopic.php?f=3&t=23933
bin_version=${install_version}
oss_version=${install_version}

if [ "${install_version}" = "1.15.4" ];
then
echo '\nFalling back to 1.15.3 for makemkv-oss because of a compiler issue with 1.15.4'
sleep 3s
oss_version=1.15.3
download_url_oss=https://www.makemkv.com/download/old/makemkv-oss-
fi

makemkv_bin_tarball=makemkv-bin-${bin_version}.tar.gz
makemkv_oss_tarball=makemkv-oss-${oss_version}.tar.gz

makemkv_bin_url=${download_url_bin}${bin_version}.tar.gz
