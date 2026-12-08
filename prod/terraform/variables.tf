variable "aws_region" {
  type        = string
  description = "Região da AWS"
  default     = "us-east-1"
}

variable "vpc_name" {
  type        = string
  description = "Nome da VPC"
  default     = "StockFlow-vpc"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR da VPC"
  default     = "10.0.0.0/21"
}

variable "public_subnet_1_cidr" {
  type        = string
  description = "CIDR da subrede pública 1"
  default     = "10.0.0.0/25"
}

variable "public_subnet_name" {
  type        = string
  description = "Nome da subrede pública"
  default     = "public_subnet"
}

variable "public_subnet_1_availability_zone" {
  type        = string
  description = "AZ da subrede pública 1"
  default     = "a"
}

variable "public_subnet_2_cidr" {
  type        = string
  description = "CIDR da subrede pública 2"
  default     = "10.0.0.128/25"
}

variable "public_subnet_2_availability_zone" {
  type        = string
  description = "AZ da subrede pública 2"
  default     = "b"
}

variable "app_subnet_name" {
  type        = string
  description = "Nome da subrede de aplicação"
  default     = "app_subnet"
}

variable "app_subnet_1_cidr" {
  type        = string
  description = "CIDR da subrede 1 de aplicação"
  default     = "10.0.2.0/25"
}

variable "app_subnet_2_cidr" {
  type        = string
  description = "CIDR da subrede 2 de aplicação"
  default     = "10.0.2.128/25"
}

variable "app_web_subnet_1_availability_zone" {
  type        = string
  description = "AZ da subrede 1 de aplicação e WEB"
  default     = "a"
}

variable "app_web_subnet_2_availability_zone" {
  type        = string
  description = "AZ da subrede 2 de aplicação e WEB"
  default     = "b"
}

variable "db_subnet_name" {
  type        = string
  description = "Nome da subrede de banco de dados"
  default     = "db_subnet"
}

variable "db_subnet_1_cidr" {
  type        = string
  description = "CIDR da subrede 1 de banco de dados"
  default     = "10.0.3.0/25"
}

variable "db_subnet_1_availability_zone" {
  type        = string
  description = "AZ da subrede 1 de banco de dados"
  default     = "a"
}

variable "db_subnet_2_cidr" {
  type        = string
  description = "CIDR da subrede 2 de banco de dados"
  default     = "10.0.3.128/25"
}

variable "db_subnet_2_availability_zone" {
  type        = string
  description = "AZ da subrede 2 de banco de dados"
  default     = "b"
}

variable "web_subnet_name" {
  type        = string
  description = "Nome da subrede WEB"
  default     = "web_subnet"
}

variable "web_subnet_1_cidr" {
  type        = string
  description = "CIDR da subrede 1 WEB"
  default     = "10.0.1.0/25"
}

variable "web_subnet_2_cidr" {
  type        = string
  description = "CIDR da subrede 2 web"
  default     = "10.0.1.128/25"
}

variable "nacl_alb_cidr" {
  type        = string
  description = "CIDR para entrada personalizada nas instâncias, corresponde ao CIDR do ALB"
  default     = "10.0.0.0/24"
}

variable "ami_id" {
  type        = string
  description = "Id da AMI utilizada nas instâncias"
  default     = "ami-0521cb2d60cfbb1a6"
}

variable "key_name" {
  type        = string
  description = "Nome da chave PEM das instâncias"
  default     = "chave"
}

variable "local_ssh_private_key_path" {
  type        = string
  description = "Caminho local da chave privada PEM usada para acessar as instancias via bastion"
  default     = "./chave.pem"
}

variable "instance_type" {
  type        = string
  description = "Tipo de instância"
  default     = "t3.medium"
}


variable "db_username" {
  type        = string
  description = "Usuário do banco de dados"
  default     = "stockflow"
}

variable "db_name" {
  type        = string
  description = "Nome do banco de dados"
  default     = "stockflow"
}

variable "db_password" {
  type        = string
  description = "Senha do usuário do banco de dados"
  default     = "StockFlow2026!"
}

variable "alert_email" {
  type        = string
  description = "Email de quem receberá notificação da AWS"
  default     = "hercules.pereira@sptech.school"
}

variable "jwt_secret" {
  type        = string
  description = "Secret para gerar JWT"
  default     = "supersecretkey1234567890AmandaDanielHerculesIsaakZaqueu"
}

variable "rabbitmq_username" {
  type        = string
  description = "Usuário do RabbitMQ local das instâncias de app"
  default     = "stockflow"
}

variable "rabbitmq_password" {
  type        = string
  description = "Senha do RabbitMQ local das instâncias de app"
  default     = "stockflow"
}

variable "mail_host" {
  type        = string
  description = "Servidor SMTP"
  default     = "smtp.gmail.com"
}

variable "mail_username" {
  type        = string
  description = "Usuário SMTP"
  default     = ""
}

variable "mail_password" {
  type        = string
  description = "Senha SMTP"
  default     = ""
  sensitive   = true
}

variable "mail_from" {
  type        = string
  description = "Remetente dos e-mails"
  default     = "nao-responda@stockflow.local"
}

variable "rds_long_query_time" {
  description = "Segundos para uma query entrar no slow query log. 0.2 temporariamente na demo do sqlcommenter."
  type        = string
  default     = "1"
}

variable "otel_endpoint_ip" {
  description = "IP privado fixo da EC2 de observabilidade, na subnet dedicada 10.0.4.0/25 criada pelo repo de observabilidade (private_ip lá). Destino do Fluent Bit e do OTel Agent."
  type        = string
  default     = "10.0.4.10"
}

variable "cache_node_type" {
  description = "Tipo do nó do ElastiCache (Redis) usado como cache da API."
  type        = string
  default     = "cache.t3.micro"
}
