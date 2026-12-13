output "queue_url" {
  description = "URL da fila (AWS_SQS_URL do evaluation-service e do analytics-service)"
  value       = aws_sqs_queue.this.url
}

output "queue_arn" {
  description = "ARN da fila, usado nas permissões IAM"
  value       = aws_sqs_queue.this.arn
}

output "queue_name" {
  description = "Nome da fila"
  value       = aws_sqs_queue.this.name
}

output "dlq_url" {
  description = "URL da dead-letter queue (null se create_dlq = false)"
  value       = try(aws_sqs_queue.dlq[0].url, null)
}

output "dlq_arn" {
  description = "ARN da dead-letter queue (null se create_dlq = false)"
  value       = try(aws_sqs_queue.dlq[0].arn, null)
}
