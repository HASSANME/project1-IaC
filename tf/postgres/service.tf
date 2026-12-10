resource "kubernetes_manifest" "service_postgres" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Service"
    "metadata" = {
      "name" = "postgres"
    }
    "spec" = {
      "ports" = [
        {
          "port" = 5432
        },
      ]
      "selector" = {
        "app" = "postgres"
      }
    }
  }
}
