resource "kubernetes_manifest" "service_proxy" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Service"
    "metadata" = {
      "labels" = {
        "app" = "proxy"
      }
      "name" = "proxy"
    }
    "spec" = {
      "ports" = [
        {
          "port" = 5000
          "targetPort" = 5000
        },
      ]
      "selector" = {
        "app" = "proxy"
      }
    }
  }
}
