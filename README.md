# Monitoramento-AWS-com-Zabbix

O objetivo de projeto é criar uma banco de dados nos RDS na AWS que possa ser monitorado pelo Zabbix

O projeto é construido usando Terraform, onde é consituido por:

Estou usando a região para o us-east-1, e as zonas us-east-1a para duas subnets, uma privada e pública, e us-east-1b para uma subnet privada.

2 subnets privadas em zonas diferentes, para ter confiabilidade em caso de queda
1 subnet que com reteamento para internet pelo ip 0.0.0.0/0, que será utilizado para hospedar o Zabbix, que será startado no campo User com informações da EC2.
essa subnet está dentro dento de uma zona que da primeira subnet privada.

Este readme está em processo desenvolvimento.


