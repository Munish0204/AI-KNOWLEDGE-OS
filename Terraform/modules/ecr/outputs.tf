output "os_backend_repository_url" {
  description = "AI Knowledge OS backend ECR URL"
  value       = aws_ecr_repository.os_backend.repository_url
}

output "os_frontend_repository_url" {
  description = "AI Knowledge OS frontend ECR URL"
  value       = aws_ecr_repository.os_frontend.repository_url
}