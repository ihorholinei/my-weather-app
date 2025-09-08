output "cluster_name" {
  description = "Назва EKS кластера"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "API endpoint для доступу до EKS"
  value       = module.eks.cluster_endpoint
}

output "cluster_ca" {
  description = "Сертифікат для Kubernetes API"
  value       = module.eks.cluster_certificate_authority_data
}

output "oidc_provider_arn" {
  description = "ARN OIDC провайдера (для IRSA)"
  value       = module.eks.oidc_provider_arn
}