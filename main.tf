provider "aws" {
  region = "us-east-1"
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }
}

#criação da VPC
resource "aws_vpc" "vpc_main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "vpc_main"
  }
}

 # Criação de subnet pública

resource "aws_subnet" "public_first" {
 vpc_id = aws_vpc.vpc_main.id
 cidr_block = "10.0.1.0/24"
 availability_zone = "us-east-1a"
 map_public_ip_on_launch = true
   tags = {
    Name = "public-a"
 }
}

 # Criação de primeira subnet privada

resource "aws_subnet" "private_first" {
 vpc_id = aws_vpc.vpc_main.id
 cidr_block = "10.0.3.0/24"
 availability_zone = "us-east-1a"
 map_public_ip_on_launch = false
 tags = {
    Name = "private-a"
 }
}


 # Criação da segunda subnet privada
resource "aws_subnet" "private_second" {
 vpc_id = aws_vpc.vpc_main.id
 cidr_block = "10.0.2.0/24"
 availability_zone = "us-east-1b"
 map_public_ip_on_launch = false
 tags = {
    Name = "private-b"
 }
}
 
 # Criacao e conexao do Internet Getway

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc_main.id
  tags = {
    Name = "IGW"
  }
}

resource "aws_route_table" "RT" {
  vpc_id = aws_vpc.vpc_main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table_association" "RT" {
  subnet_id      = aws_subnet.public_first.id
  route_table_id = aws_route_table.RT.id
}

# grupo de subnets 
resource "aws_db_subnet_group" "RedesDoBanco" {
  name       = "zabbix-db"
  subnet_ids = [aws_subnet.private_first.id, aws_subnet.private_second.id]

  tags = {
    Name = "My DB subnet group"
  }
}




