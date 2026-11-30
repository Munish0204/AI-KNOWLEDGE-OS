# Existing backend repository
resource "aws_ecr_repository" "backend" {
  name                 = "ai-knowledge-backend"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }

  encryption_configuration {
    encryption_type = "AES256"
  }
}

# Existing frontend repository
resource "aws_ecr_repository" "frontend" {
  name                 = "ai-knowledge-frontend"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }

  encryption_configuration {
    encryption_type = "AES256"
  }
}

# New OS backend repository
resource "aws_ecr_repository" "os_backend" {
  name                 = "ai-knowledge-os-backend"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }

  encryption_configuration {
    encryption_type = "AES256"
  }
}

# New OS frontend repository
resource "aws_ecr_repository" "os_frontend" {
  name                 = "ai-knowledge-os-frontend"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }

  encryption_configuration {
    encryption_type = "AES256"
  }
}