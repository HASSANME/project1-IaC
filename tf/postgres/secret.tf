resource "kubernetes_manifest" "secret_postgres_secret" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Secret"
    "metadata" = {
      "name" = "postgres-secret"
    }
    "stringData" = {
      "POSTGRES_DB" = "appdb"
      "POSTGRES_PASSWORD" = "ChangeMeToAStrongPassword!"
      "POSTGRES_USER" = "appuser"
    }
    "type" = "Opaque"
  }
}
