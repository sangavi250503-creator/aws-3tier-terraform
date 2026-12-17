# Database subnet group
resource "aws_db_subnet_group" "database" {
  name = "aws-3tier-db-subnets"

  subnet_ids = [
    aws_subnet.database_1.id,
    aws_subnet.database_2.id
  ]

  tags = {
    Name = "aws-3tier-db-subnets"
  }
}

# Security group for MySQL
resource "aws_security_group" "rds_sg" {
  name        = "aws-3tier-rds-sg"
  description = "Allow MySQL connections from application servers"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2_sg.id]
  }

  tags = {
    Name = "aws-3tier-rds-sg"
  }
}

# Amazon RDS MySQL instance
resource "aws_db_instance" "database" {
  identifier         = "aws-3tier-mysql"
  engine             = "mysql"
  instance_class     = "db.t3.micro"
  allocated_storage  = 20
  storage_encrypted  = true

  db_name  = "appdb"
  username = "dbadmin"

  # AWS manages the database master password
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.database.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false
  multi_az            = true

  backup_retention_period = 7
  deletion_protection     = true

  tags = {
    Name = "aws-3tier-mysql"
  }
}
