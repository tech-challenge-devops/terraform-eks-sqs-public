variable "queue_name" {
  description = "Nome da fila Standard"
  type        = string
}

variable "visibility_timeout_seconds" {
  description = "Tempo que a mensagem fica invisível após ser lida"
  type        = number
  default     = 60
}

variable "message_retention_seconds" {
  description = "Tempo de retenção das mensagens (padrão: 4 dias)"
  type        = number
  default     = 345600
}

variable "receive_wait_time_seconds" {
  description = "Long polling (o analytics-service usa 20 s)"
  type        = number
  default     = 20
}

variable "create_dlq" {
  description = "Cria uma dead-letter queue para mensagens que falham repetidamente"
  type        = bool
  default     = true
}

variable "max_receive_count" {
  description = "Tentativas antes de a mensagem ir para a DLQ"
  type        = number
  default     = 5
}

variable "tags" {
  description = "Tags aplicadas a todos os recursos"
  type        = map(string)
  default     = {}
}
