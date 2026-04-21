resource "aws_secretsmanager_secret" "db" {
  name = "db-secret"
}

resource "aws_secretsmanager_secret_version" "db_val" {
  secret_id = aws_secretsmanager_secret.db.id

  secret_string = jsonencode({
    username = "admin"
    password = "StrongPass123!"
  })
}

output "db_secret_arn" {
  value = aws_secretsmanager_secret.db.arn
}

output "db_password" {
  value = jsondecode(aws_secretsmanager_secret_version.db_val.secret_string)["password"]
}
