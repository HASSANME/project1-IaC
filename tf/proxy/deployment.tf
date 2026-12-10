resource "kubernetes_manifest" "deployment_proxy" {
  manifest = {
    "apiVersion" = "apps/v1"
    "kind" = "Deployment"
    "metadata" = {
      "labels" = {
        "app" = "proxy"
      }
      "name" = "proxy"
    }
    "spec" = {
      "replicas" = 2
      "selector" = {
        "matchLabels" = {
          "app" = "proxy"
        }
      }
      "template" = {
        "metadata" = {
          "labels" = {
            "app" = "proxy"
          }
        }
        "spec" = {
          "containers" = [
            {
              "envFrom" = [
                {
                  "configMapRef" = {
                    "name" = "proxy-config"
                  }
                },
              ]
              "image" = "go-coffeeshop-proxy"
              "imagePullPolicy" = "IfNotPresent"
              "livenessProbe" = {
                "initialDelaySeconds" = 15
                "periodSeconds" = 20
                "tcpSocket" = {
                  "port" = 5000
                }
              }
              "name" = "proxy"
              "ports" = [
                {
                  "containerPort" = 5000
                  "name" = "http"
                },
              ]
              "readinessProbe" = {
                "initialDelaySeconds" = 10
                "periodSeconds" = 10
                "tcpSocket" = {
                  "port" = 5000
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
