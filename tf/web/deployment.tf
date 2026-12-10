resource "kubernetes_manifest" "deployment_web" {
  manifest = {
    "apiVersion" = "apps/v1"
    "kind" = "Deployment"
    "metadata" = {
      "labels" = {
        "app" = "web"
      }
      "name" = "web"
    }
    "spec" = {
      "replicas" = 1
      "selector" = {
        "matchLabels" = {
          "app" = "web"
        }
      }
      "template" = {
        "metadata" = {
          "labels" = {
            "app" = "web"
          }
        }
        "spec" = {
          "containers" = [
            {
              "envFrom" = [
                {
                  "configMapRef" = {
                    "name" = "web-config"
                  }
                },
              ]
              "image" = "go-coffeeshop-web"
              "imagePullPolicy" = "IfNotPresent"
              "livenessProbe" = {
                "initialDelaySeconds" = 15
                "periodSeconds" = 20
                "tcpSocket" = {
                  "port" = 8888
                }
              }
              "name" = "web"
              "ports" = [
                {
                  "containerPort" = 8888
                  "name" = "http"
                },
              ]
              "readinessProbe" = {
                "initialDelaySeconds" = 10
                "periodSeconds" = 10
                "tcpSocket" = {
                  "port" = 8888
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
