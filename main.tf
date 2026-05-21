terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# 1. The ECS Cluster: The logical grouping of tasks or services.
resource "aws_ecs_cluster" "devnology_cluster" {
  name = "devnology-cluster"
}

# 2. The Task Definition: The blueprint for your application.
# It tells ECS how to run your Docker container (image, CPU, memory, ports).
resource "aws_ecs_task_definition" "api_task" {
  family                   = "devnology-api-task"
  network_mode             = "awsvpc" # Required for Fargate
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"    # 0.25 vCPU (minimal size)
  memory                   = "512"    # 512 MB RAM (minimal size)

  container_definitions = jsonencode([
    {
      name      = "api-container"
      # In a real scenario, this would be your ECR or GitLab Registry image URL
      image     = "registry.gitlab.com/your-username/your-repo:latest" 
      essential = true
      portMappings = [
        {
          containerPort = 5000
          hostPort      = 5000
          protocol      = "tcp"
        }
      ]
    }
  ])
}

# 3. The ECS Service: Maintains the desired number of instances of the Task Definition.
resource "aws_ecs_service" "api_service" {
  name            = "app-service"
  cluster         = aws_ecs_cluster.devnology_cluster.id
  task_definition = aws_ecs_task_definition.api_task.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    # In a real environment, you would reference actual VPC Subnets and Security Groups here.
    # We use placeholders to keep the script "simplified" as requested by the challenge.
    subnets          = ["subnet-xxxxxxxxxxxxxxxxx", "subnet-yyyyyyyyyyyyyyyyy"] 
    assign_public_ip = true
  }
}