output "backend_repository_url" {
  description = "Backend ECR repository URL"
  value       = aws_ecr_repository.backend.repository_url
}

output "frontend_repository_url" {
  description = "Frontend ECR repository URL"
  value       = aws_ecr_repository.frontend.repository_url
}

output "ai_knowledge_os_repository_url" {
  description = "AI Knowledge OS ECR repository URL"
  value       = aws_ecr_repository.ai_knowledge_os.repository_url
}
