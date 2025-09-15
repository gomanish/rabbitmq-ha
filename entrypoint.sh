# #!/bin/bash

docker exec -it rabbitmqha2 rabbitmqctl stop_app
docker exec -it rabbitmqha2 rabbitmqctl join_cluster rabbit@rabbitmqha1
docker exec -it rabbitmqha2 rabbitmqctl start_app

docker exec -it rabbitmqha3 rabbitmqctl stop_app
docker exec -it rabbitmqha3 rabbitmqctl join_cluster rabbit@rabbitmqha1
docker exec -it rabbitmqha3 rabbitmqctl start_app

docker exec -it rabbitmqha1 rabbitmqctl cluster_status

docker exec -it rabbitmqha1 rabbitmqctl set_policy ha-all ".*" '{"ha-mode":"all"}'