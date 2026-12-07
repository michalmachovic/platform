
resource "aws_db_subnet_group" "private" {
  name       = "platform-db-subnet-group"
  subnet_ids = aws_subnet.private[*].id

  tags = {
    Name = "platform-db-subnet-group"
  }
}

resource "aws_db_instance" "platform" {
  identifier = "platform-db"

  engine         = "mysql"
  engine_version = "8.0.46"
  instance_class = "db.t4g.micro"

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "platform"
  username = "platformadmin"

  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.private.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  publicly_accessible = false
  multi_az            = false

  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true

  tags = {
    Name = "platform-db"
  }
}
