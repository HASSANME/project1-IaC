resource "kubernetes_manifest" "service_web" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Service"
    "metadata" = {
      "labels" = {
        "app" = "web"
      }
      "name" = "web"
    }
    "spec" = {
      "ports" = [
        {
          "port" = 8888
          "targetPort" = 8888
        },
      ]
      "selector" = {
        "app" = "web"
      }
      "type" = "NodePort"
    }
  }
}
