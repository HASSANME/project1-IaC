resource "kubernetes_manifest" "configmap_web_config" {
  manifest = {
    "apiVersion" = "v1"
    "data" = {
      "REVERSE_PROXY_URL" = "http://proxy:5000"
      "WEB_PORT" = "8888"
    }
    "kind" = "ConfigMap"
    "metadata" = {
      "labels" = {
        "app" = "web"
      }
      "name" = "web-config"
    }
  }
}
