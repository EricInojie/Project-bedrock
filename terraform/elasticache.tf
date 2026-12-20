resource "aws_security_group" "bedrock_cache" {
  name        = "bedrock-cache-sg"
  description = "Allow Redis access only from within the Project Bedrock VPC."
  vpc_id      = aws_vpc.bedrock.id

  ingress {
    description = "Redis access from the VPC"
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "bedrock-cache-sg"
  }
}

resource "aws_elasticache_subnet_group" "bedrock_cache" {
  name       = "bedrock-cache-subnets"
  subnet_ids = [for subnet in aws_subnet.private : subnet.id]

  tags = {
    Name = "bedrock-cache-subnets"
  }
}

resource "aws_elasticache_cluster" "bedrock" {
  cluster_id                 = "bedrock-cart-redis"
  engine                     = "redis"
  node_type                  = "cache.t4g.micro"
  num_cache_nodes            = 1
  subnet_group_name          = aws_elasticache_subnet_group.bedrock_cache.name
  security_group_ids         = [aws_security_group.bedrock_cache.id]
  transit_encryption_enabled = false

  tags = {
    Name = "bedrock-cart-redis"
  }
}
