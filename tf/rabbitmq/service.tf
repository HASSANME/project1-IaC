resource "kubernetes_manifest" "service_rabbitmq" {
  manifest = {
    "apiVersion" = "v1"
    "kind" = "Service"
    "metadata" = {
      "labels" = {
        "app" = "rabbitmq"
      }
      "name" = "rabbitmq"
    }
    "spec" = {
      "ports" = [
        {
          "name" = "amqp"
          "port" = 5672
          "targetPort" = 5672
        },
        {
          "name" = "management"
          "port" = 15672
          "targetPort" = 15672
        },
      ]
      "selector" = {
        "app" = "rabbitmq"
      }
    }
  }
}
