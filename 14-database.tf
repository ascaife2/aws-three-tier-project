# RDS subnet group

resource "aws_db_subnet_group" "aurora" {
  name = "three-tier-aurora-db-subnet-group"

  subnet_ids = [
    aws_subnet.private-db-primary.id,
    aws_subnet.private-data-dr1.id,
    aws_subnet.private-data-dr2.id
  ]

  description = "Private Aurora database subnets across three AZs"

  tags = {
    Name        = "Three-Tier-Aurora-Subnet-Group"
    Environment = "Production"
  }
}


# RDS/Aurora database cluster

resource "aws_rds_cluster" "main" {
  cluster_identifier = "three-tier-aurora-cluster"

  engine = "aurora-mysql"

  database_name   = "applicationdb"
  master_username = "dbadmin"

  # AWS Manages Master Password
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.aurora.name
  vpc_security_group_ids = [aws_security_group.database_sg.id]

  availability_zones = [
    "us-east-1a",
    "us-east-1b",
    "us-east-1c"
  ]

  storage_encrypted = true

  backup_retention_period = 14
  preferred_backup_window = "07:00-09:00"

  preferred_maintenance_window = "sun:09:00-sun:10:00"

  enabled_cloudwatch_logs_exports = [
    "audit",
    "error",
    "general",
    "slowquery"
  ]

  copy_tags_to_snapshot = true

  deletion_protection       = false
  skip_final_snapshot       = false
  final_snapshot_identifier = "three-tier-aurora-final-snapshot"

  tags = {
    Name        = "Three-Tier-Aurora-Cluster"
    Environment = "Production"
    Purpose     = "Primary Application Database"
  }
}

# Primary Writer us-east-1a

resource "aws_rds_cluster_instance" "primary" {
  identifier = "three-tier-aurora-primary"

  cluster_identifier = aws_rds_cluster.main.id

  instance_class = "db.t4g.micro"
  engine         = aws_rds_cluster.main.engine

  availability_zone = "us-east-1a"

  db_subnet_group_name = aws_db_subnet_group.aurora.name

  promotion_tier = 0

  publicly_accessible = false

  auto_minor_version_upgrade = true

  tags = {
    Name        = "Aurora-Primary-Writer"
    Environment = "Production"
    AZ          = "us-east-1a"
    Role        = "Primary"
  }
}

# Failover/Reader us-east-1b 

resource "aws_rds_cluster_instance" "reader_b" {
  identifier = "three-tier-aurora-reader-b"

  cluster_identifier = aws_rds_cluster.main.id

  instance_class = "db.t4g.micro"
  engine         = aws_rds_cluster.main.engine

  availability_zone = "us-east-1b"

  db_subnet_group_name = aws_db_subnet_group.aurora.name

  promotion_tier = 1

  publicly_accessible = false

  auto_minor_version_upgrade = true

  depends_on = [
    aws_rds_cluster_instance.primary
  ]

  tags = {
    Name        = "Aurora-Reader-B"
    Environment = "Production"
    AZ          = "us-east-1b"
    Role        = "Failover-Reader"
  }
}

# Failover/Reader us-east-1c

resource "aws_rds_cluster_instance" "reader_c" {
  identifier = "three-tier-aurora-reader-c"

  cluster_identifier = aws_rds_cluster.main.id

  instance_class = "db.t4g.micro"
  engine         = aws_rds_cluster.main.engine

  availability_zone = "us-east-1c"

  db_subnet_group_name = aws_db_subnet_group.aurora.name

  promotion_tier = 2

  publicly_accessible = false

  auto_minor_version_upgrade = true

  depends_on = [
    aws_rds_cluster_instance.primary
  ]

  tags = {
    Name        = "Aurora-Reader-C"
    Environment = "Production"
    AZ          = "us-east-1c"
    Role        = "Failover-Reader"
  }
}


