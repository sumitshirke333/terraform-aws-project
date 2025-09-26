# Public subnets
resource "aws_subnet" "public" {
  for_each = toset(var.azs)
  vpc_id                  = var.vpc_id
  cidr_block              = var.public_cidrs[index(var.azs, each.key)]
  availability_zone       = each.key
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project}-public-${each.key}"
  }
}

# Private subnets
resource "aws_subnet" "private" {
  for_each = toset(var.azs)
  vpc_id            = var.vpc_id
  cidr_block        = var.private_cidrs[index(var.azs, each.key)]
  availability_zone = each.key

  tags = {
    Name = "${var.project}-private-${each.key}"
  }
}

# Database subnets
resource "aws_subnet" "db" {
  for_each = toset(var.azs)
  vpc_id            = var.vpc_id
  cidr_block        = var.db_cidrs[index(var.azs, each.key)]
  availability_zone = each.key

  tags = {
    Name = "${var.project}-db-${each.key}"
  }
}

output "db_subnet_ids" {
  value = [for s in aws_subnet.db : s.id]
}
