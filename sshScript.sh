#!/bin/bash

# Assessing pemKey location and cding into it
# Default path to Downloads
DEFAULT_PATH="$HOME/Downloads"

echo "Enter the path where your PemKey is located (Press Enter for default: $DEFAULT_PATH):"
read pemDir

# Use default if input is empty
if [ -z "$pemDir" ]; then
    pemDir="$DEFAULT_PATH"
fi

# Changes the directory from whatever location to the directory that holds the Pemkey
cd "$pemDir"

#Displays the path to confirm
pwd;

# Assign pemKey and grant 400 permission
pemKey=labsuser.pem
chmod 400 "$pemKey"

# An input is taken as the ip address / url
echo "Insert your Public IP address of your EC2 instance"
read urlAdd

# SSHing begins
sudo ssh -i $pemKey ec2-user@$urlAdd

exit 0
