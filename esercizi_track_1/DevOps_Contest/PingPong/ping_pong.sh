#!/bin/bash

NODE1="node1"
NODE2="node2"

IMAGE="ealen/echo-server:latest"
CONTAINER="echo-server"
HOST=$(hostname)



# Avvio iniziale su NODE 1
if [ "$HOST" == "$NODE1" ]; then
    sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
fi

# Migrazione continua
while true; do

    sleep 60

    echo "Migrazione NODE 1 -> NODE 2"

    if [ "$HOST" == "$NODE1" ]; then
        sudo docker rm -f $CONTAINER
    elif [ "$HOST" == "$NODE2" ]; then
        sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
    fi

    sleep 60

    echo "Migrazione NODE 2 -> NODE 1"

    if [ "$HOST" == "$NODE2" ]; then
        sudo docker rm -f $CONTAINER
    elif [ "$HOST" == "$NODE1" ]; then
        sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
    fi

done