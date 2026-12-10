resource "kubernetes_manifest" "configmap_proxy_config" {
  manifest = {
    "apiVersion" = "v1"
    "data" = {
      "APP_NAME" = "proxy-service in kubernetes"
      "GRPC_COUNTER_HOST" = "counter"
      "GRPC_COUNTER_PORT" = "5002"
      "GRPC_PRODUCT_HOST" = "product"
      "GRPC_PRODUCT_PORT" = "5001"
    }
    "kind" = "ConfigMap"
    "metadata" = {
      "labels" = {
        "app" = "proxy"
      }
      "name" = "proxy-config"
    }
  }
}
