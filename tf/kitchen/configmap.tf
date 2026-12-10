resource "kubernetes_manifest" "configmap_kitchen_config" {
  manifest = {
    "apiVersion" = "v1"
    "data" = {
      "APP_NAME" = "kitchen-service in kubernetes"
      "IN_DOCKER" = "true"
    }
    "kind" = "ConfigMap"
    "metadata" = {
      "labels" = {
        "app" = "kitchen"
      }
      "name" = "kitchen-config"
    }
  }
}
