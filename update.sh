if [[ ! -d "/root/texas-showdown" ]]
then
    echo "Directory /root/texas-showdown does not exist."
    echo "Please clone the project and run the install script before running this script."
    exit
fi

if [[ ! -e "/root/texas-showdown/hostname.txt" ]]
then
    echo "Please enter the domain name for the server (example: example.com):"
    read hostName
    touch /root/texas-showdown/hostname.txt
    echo $hostName > /root/texas-showdown/hostname.txt
else
    hostName=`cat hostname.txt`
fi

export PATH="/usr/local/bin:$PATH"

if ! /usr/lib/texas/env/bin/python -c 'import sys, sqlite3; sys.exit(sys.version_info < (3, 12) or sqlite3.sqlite_version_info < (3, 31))'
then
    echo "The virtual environment in /usr/lib/texas/env needs Python 3.12+ with SQLite 3.31+."
    echo "Nothing has been changed. Please rebuild it before running this script."
    exit 1
fi

cd /root/texas-showdown/vue-project/
# Stop here if install or build fails, so the live site is left as is
npm ci || exit 1
npm run build || exit 1

/usr/lib/texas/env/bin/python -m pip install --upgrade -r /root/texas-showdown/texas/requirements.txt || exit 1

rm -rf /usr/share/nginx/$hostName/html/*
cp -r dist/* /usr/share/nginx/$hostName/html/

cp -r /root/texas-showdown/texas /usr/lib
cd /usr/lib/texas/
source env/bin/activate
cd texas
python manage.py migrate

systemctl restart daphne
systemctl restart nginx
