resource "kubernetes_manifest" "configmap_barista_config" {
  manifest = {
    "apiVersion" = "v1"
    "data" = {
      "APP_NAME" = "barista-service in kubernetes"
      "IN_DOCKER" = "true"
    }
    "kind" = "ConfigMap"
    "metadata" = {
      "labels" = {
        "app" = "barista"
      }
      "name" = "barista-config"
    }
  }
}
