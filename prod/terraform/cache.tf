resource "aws_elasticache_subnet_group" "cache" {
  name = "app-cache-subnet-group"
  subnet_ids = [
    aws_subnet.subnets["db-1"].id,
    aws_subnet.subnets["db-2"].id
  ]
}

resource "aws_security_group" "cache" {
  name   = "cache-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cache-sg"
  }
}

resource "aws_elasticache_cluster" "redis" {
  cluster_id           = "stockflow-cache"
  engine               = "redis"
  engine_version       = "7.1"
  node_type            = var.cache_node_type
  num_cache_nodes      = 1
  port                 = 6379
  parameter_group_name = "default.redis7"
  subnet_group_name    = aws_elasticache_subnet_group.cache.name
  security_group_ids   = [aws_security_group.cache.id]

  tags = {
    Name = "stockflow-cache"
  }
}
