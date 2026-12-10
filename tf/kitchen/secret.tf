resource "kubernetes_manifest" "secret_kitchen_secret" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Secret"
    "metadata" = {
      "labels" = {
        "app" = "kitchen"
      }
      "name" = "kitchen-secret"
    }
    "stringData" = {
      "PG_DSN_URL" = "host=postgres user=appuser password=ChangeMeToAStrongPassword! dbname=appdb sslmode=disable"
      "PG_URL" = "postgres://appuser:ChangeMeToAStrongPassword!@postgres:5432/appdb"
      "RABBITMQ_URL" = "amqp://guest:guest@rabbitmq:5672/"
    }
    "type" = "Opaque"
  }
}
