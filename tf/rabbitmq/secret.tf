resource "kubernetes_manifest" "secret_rabbitmq_secret" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Secret"
    "metadata" = {
      "labels" = {
        "app" = "rabbitmq"
      }
      "name" = "rabbitmq-secret"
    }
    "stringData" = {
      "RABBITMQ_DEFAULT_PASS" = "guest"
      "RABBITMQ_DEFAULT_USER" = "guest"
    }
    "type" = "Opaque"
  }
}
