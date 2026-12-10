resource "kubernetes_manifest" "service_product" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Service"
    "metadata" = {
      "labels" = {
        "app" = "product"
      }
      "name" = "product"
    }
    "spec" = {
      "ports" = [
        {
          "port" = 5001
          "targetPort" = 5001
        },
      ]
      "selector" = {
        "app" = "product"
      }
    }
  }
}
