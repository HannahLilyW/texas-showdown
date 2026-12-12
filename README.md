# texas-showdown
A fun card game

# Local development



See vue-project/README.md for local frontend development

See texas/README.md for local backend development

# Update production environment

Tested only on Rocky Linux 8

## First-time setup

Follow the steps here for initial setup: https://www.digitalocean.com/community/tutorials/initial-server-setup-with-rocky-linux-8

Run the following as root on the server:
```
cd /root
git clone https://github.com/HannahLilyW/texas-showdown.git
cd texas-showdown
./install.sh
```

## Subsequent updates

Run the following as root:

```
cd /root/texas-showdown/
git pull
./update.sh
```
