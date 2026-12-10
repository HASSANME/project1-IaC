resource "kubernetes_manifest" "service_counter" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Service"
    "metadata" = {
      "labels" = {
        "app" = "counter"
      }
      "name" = "counter"
    }
    "spec" = {
      "ports" = [
        {
          "port" = 5002
          "targetPort" = 5002
        },
      ]
      "selector" = {
        "app" = "counter"
      }
    }
  }
}
