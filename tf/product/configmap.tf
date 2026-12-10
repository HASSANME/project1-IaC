resource "kubernetes_manifest" "configmap_product_config" {
  manifest = {
    "apiVersion" = "v1"
    "data" = {
      "APP_NAME" = "product-service in kubernetes"
    }
    "kind" = "ConfigMap"
    "metadata" = {
      "labels" = {
        "app" = "product"
      }
      "name" = "product-config"
    }
  }
}
