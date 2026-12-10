resource "kubernetes_manifest" "configmap_counter_config" {
  manifest = {
    "apiVersion" = "v1"
    "data" = {
      "APP_NAME" = "counter-service in kubernetes"
      "IN_DOCKER" = "true"
      "PRODUCT_CLIENT_URL" = "product:5001"
    }
    "kind" = "ConfigMap"
    "metadata" = {
      "labels" = {
        "app" = "counter"
      }
      "name" = "counter-config"
    }
  }
}
