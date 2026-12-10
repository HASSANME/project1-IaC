resource "kubernetes_manifest" "deployment_counter" {
  manifest = {
    "apiVersion" = "apps/v1"
    "kind" = "Deployment"
    "metadata" = {
      "labels" = {
        "app" = "counter"
      }
      "name" = "counter"
    }
    "spec" = {
      "replicas" = 1
      "selector" = {
        "matchLabels" = {
          "app" = "counter"
        }
      }
      "template" = {
        "metadata" = {
          "labels" = {
            "app" = "counter"
          }
        }
        "spec" = {
          "containers" = [
            {
              "envFrom" = [
                {
                  "configMapRef" = {
                    "name" = "counter-config"
                  }
                },
                {
                  "secretRef" = {
                    "name" = "counter-secret"
                  }
                },
              ]
              "image" = "go-coffeeshop-counter"
              "imagePullPolicy" = "IfNotPresent"
              "livenessProbe" = {
                "initialDelaySeconds" = 20
                "periodSeconds" = 20
                "tcpSocket" = {
                  "port" = 5002
                }
              }
              "name" = "counter"
              "ports" = [
                {
                  "containerPort" = 5002
                  "name" = "grpc"
                },
              ]
              "readinessProbe" = {
                "initialDelaySeconds" = 15
                "periodSeconds" = 10
                "tcpSocket" = {
                  "port" = 5002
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
          "initContainers" = [
            {
              "command" = [
                "sh",
                "-c",
                "until nc -z postgres 5432; do echo waiting for postgres; sleep 2; done",
              ]
              "image" = "busybox:1.36"
              "name" = "wait-for-postgres"
            },
            {
              "command" = [
                "sh",
                "-c",
                "until nc -z rabbitmq 5672; do echo waiting for rabbitmq; sleep 2; done",
              ]
              "image" = "busybox:1.36"
              "name" = "wait-for-rabbitmq"
            },
          ]
        }
      }
    }
  }
}
