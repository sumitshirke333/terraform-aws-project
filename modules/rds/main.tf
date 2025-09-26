resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "${var.project}-db-subnet-group"
  subnet_ids = var.db_subnets

  tags = {
    Name = "${var.project}-db-subnet-group"
  }
}

resource "aws_db_instance" "primary" {
  identifier              = "${var.project}-db"
  engine                  = "postgres"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  username                = var.db_username
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids  = [var.sg_id]
  skip_final_snapshot     = true
  multi_az                = true

  tags = {
    Name = "${var.project}-primary-db"
  }
}

resource "aws_db_instance" "read_replica" {
  identifier             = "${var.project}-db-replica"
  replicate_source_db    = aws_db_instance.primary.id
  instance_class         = "db.t3.micro"
  skip_final_snapshot    = true
  publicly_accessible    = false

  tags = {
    Name = "${var.project}-read-replica"
  }
}
