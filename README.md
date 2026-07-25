# Terraform + LocalStack Practice

Proyecto de práctica para aprender Terraform, usando LocalStack para simular
servicios de AWS sin necesidad de una cuenta real ni costo alguno.

## Servicios cubiertos
- **S3**: bucket con notificaciones de eventos.
- **SQS**: cola que recibe notificaciones cuando se sube un archivo al bucket.
- **DynamoDB**: tabla simple con clave primaria.
- **IAM**: rol y políticas para una función Lambda (permisos de lectura sobre S3
  y logs en CloudWatch).

## 
.
├── main.tf # provider y definición de módulos
├── variables.tf
├── outputs.tf
└── modules/
├── s3-upload-flow/ # bucket + cola + policy + notification
├── dynamodb-table/
└── iam-lambda-role/

## Cómo correrlo

Requiere Docker y LocalStack corriendo (con cuenta gratuita y auth token):

\`\`\`bash
docker run --rm -it -p 4566:4566 -p 4510-4559:4510-4559 \
  -e LOCALSTACK_AUTH_TOKEN=$LOCALSTACK_AUTH_TOKEN \
  localstack/localstack
\`\`\`

Después:

\`\`\`bash
terraform init
terraform plan
terraform apply
\`\`\`