#!/bash/bin
aws ec2 create-security-group --group-name sg_practica --description "SG WordPress"

aws ec2 authorize-security-group-ingress --group-name sg_practica --protocol tcp --port 80 --cidr 0.0.0.0/0
aws ec2 authorize-security-group-ingress --group-name sg_practica --protocol tcp --port 443 --cidr 0.0.0.0/0
aws ec2 authorize-security-group-ingress --group-name sg_practica --protocol tcp --port 2049 --cidr 172.31.0.0/16
aws ec2 authorize-security-group-ingress --group-name sg_practica --protocol tcp --port 3306 --cidr 172.31.0.0/16

aws ec2 run-instances --image-id ami-0e2c8caa4b6378d8c --count 5 --instance-type t2.micro --key-name mi-clave --security-groups sg_practica
