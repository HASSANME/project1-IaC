resource "kubernetes_manifest" "deployment_product" {
  manifest = {
    "apiVersion" = "apps/v1"
    "kind" = "Deployment"
    "metadata" = {
      "labels" = {
        "app" = "product"
      }
      "name" = "product"
    }
    "spec" = {
      "replicas" = 1
      "selector" = {
        "matchLabels" = {
          "app" = "product"
        }
      }
      "template" = {
        "metadata" = {
          "labels" = {
            "app" = "product"
          }
        }
        "spec" = {
          "containers" = [
            {
              "envFrom" = [
                {
                  "configMapRef" = {
                    "name" = "product-config"
                  }
                },
              ]
              "image" = "go-coffeeshop-product"
              "imagePullPolicy" = "IfNotPresent"
              "livenessProbe" = {
                "initialDelaySeconds" = 15
                "periodSeconds" = 20
                "tcpSocket" = {
                  "port" = 5001
                }
              }
              "name" = "product"
              "ports" = [
                {
                  "containerPort" = 5001
                  "name" = "grpc"
                },
              ]
              "readinessProbe" = {
                "initialDelaySeconds" = 10
                "periodSeconds" = 10
                "tcpSocket" = {
                  "port" = 5001
                }
              }
              "resources" = {
                "limits" = {
                  "cpu" = "250m"
                  "memory" = "128Mi"
                }
                "requests" = {
                  "cpu" = "100m"
                  "memory" = "64Mi"
                }
              }
            },
          ]
        }
      }
    }
  }
}
