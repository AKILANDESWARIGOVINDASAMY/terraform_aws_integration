resource "aws_vpc" "myvpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "devops-project"
  }
}


resource "aws_subnet" "mysubnet1" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-southeast-2a"
  map_public_ip_on_launch = true # needed public ip assignment for the eks nodegroup

  tags = {
    Name                                            = "public_subnet1"
    Short_name                                      = "tasktracker"
    "kubernetes.io/role/elb"                        = "1" # these 2 configuration for ALB controller specific
    "kubernetes.io/cluster/task-tracker-my-cluster" = "shared"

  }
}

resource "aws_subnet" "mysubnet2" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-southeast-2b"
  map_public_ip_on_launch = true

  tags = {
    Name                                            = "public_subnet2"
    Short_name                                      = "tasktracker"
    "kubernetes.io/role/elb"                        = "1"
    "kubernetes.io/cluster/task-tracker-my-cluster" = "shared"
  }
}

resource "aws_subnet" "mysubnet3" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "10.0.3.0/24"
  availability_zone       = "ap-southeast-2b"
  map_public_ip_on_launch = true

  tags = {
    Name       = "private_subnet"
    Short_name = "tasktracker"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "devops-project"
  }
}

resource "aws_route_table" "my_route_table" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }


  tags = {
    Name = "devops-project"
  }
}



#for joining subnets to use IGW by refering route table. if not subnet considered as private
resource "aws_route_table_association" "route_table_association1" {
  subnet_id      = aws_subnet.mysubnet1.id
  route_table_id = aws_route_table.my_route_table.id
}


resource "aws_route_table_association" "route_table_association2" {
  subnet_id      = aws_subnet.mysubnet2.id
  route_table_id = aws_route_table.my_route_table.id
}

