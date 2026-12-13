# terraform-eks-sqs

Módulo Terraform que cria a fila **Amazon SQS** (Standard) do ToggleMaster: o
`evaluation-service` publica um evento a cada avaliação e o `analytics-service`
consome e grava no DynamoDB. Opcionalmente cria uma dead-letter queue (DLQ).

Consumido pelo [`terraform-eks-infra`](https://github.com/tech-challenge-devops/terraform-eks-infra-public).

## Uso

```hcl
module "sqs" {
  source = "git::https://github.com/tech-challenge-devops/terraform-eks-sqs-public.git?ref=v1.0.0"

  queue_name = "togglemaster-dev-evaluation-events"
  tags       = local.common_tags
}
```

## Por que a DLQ

O `analytics-service` não apaga mensagens que não consegue processar (JSON
inválido, por exemplo). Sem DLQ elas voltariam para a fila para sempre; com ela,
depois de `max_receive_count` tentativas vão para `<fila>-dlq`.

## Variáveis

| Nome | Padrão | Descrição |
| --- | --- | --- |
| `queue_name` | — | Nome da fila |
| `visibility_timeout_seconds` | `60` | Invisibilidade após leitura |
| `message_retention_seconds` | `345600` | 4 dias |
| `receive_wait_time_seconds` | `20` | Long polling |
| `create_dlq` | `true` | Cria a DLQ |
| `max_receive_count` | `5` | Tentativas antes da DLQ |
| `tags` | `{}` | Tags |

## Outputs

`queue_url` (valor de `AWS_SQS_URL`), `queue_arn`, `queue_name`, `dlq_url`, `dlq_arn`.

## Gerar carga para a demonstração

```bash
for i in $(seq 1 200); do
  aws sqs send-message --queue-url "$QUEUE_URL" --message-body \
    "{\"user_id\":\"u$i\",\"flag_name\":\"demo\",\"result\":true,\"timestamp\":\"$(date -u +%FT%TZ)\"}"
done
```

## Tags e custos

Todo recurso que aceita tag recebe, além das tags de `var.tags`:

| Tag | Valor neste módulo |
| --- | --- |
| `Module` | `terraform-eks-sqs` (de qual repositório o recurso vem) |
| `Component` | `queue` (agrupa o custo por tipo de componente) |
| `Name` | o nome da fila (`queue_name`) e `<queue_name>-dlq` |

`Project`, `Environment`, `Application` e `CostCenter` vêm de `var.tags`:
o `terraform-eks-infra` passa as mesmas tags a todos os módulos. No Cost
Explorer, ative essas tags em *Billing → Cost allocation tags* e filtre ou
agrupe por elas (as tags demoram até 24 horas para aparecer).
