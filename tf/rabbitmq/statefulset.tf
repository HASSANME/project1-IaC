resource "kubernetes_manifest" "statefulset_rabbitmq" {
  manifest = {
    "apiVersion" = "apps/v1"
    "kind" = "StatefulSet"
    "metadata" = {
      "labels" = {
        "app" = "rabbitmq"
      }
      "name" = "rabbitmq"
    }
    "spec" = {
      "replicas" = 2
      "selector" = {
        "matchLabels" = {
          "app" = "rabbitmq"
        }
      }
      "serviceName" = "rabbitmq"
      "template" = {
        "metadata" = {
          "labels" = {
            "app" = "rabbitmq"
          }
        }
        "spec" = {
          "containers" = [
            {
              "envFrom" = [
                {
                  "secretRef" = {
                    "name" = "rabbitmq-secret"
                  }
                },
              ]
              "image" = "rabbitmq:3.11-management-alpine"
              "livenessProbe" = {
                "exec" = {
                  "command" = [
                    "rabbitmq-diagnostics",
                    "-q",
                    "ping",
                  ]
                }
                "initialDelaySeconds" = 30
                "periodSeconds" = 30
                "timeoutSeconds" = 30
              }
              "name" = "rabbitmq"
              "ports" = [
                {
                  "containerPort" = 5672
                  "name" = "amqp"
                },
                {
                  "containerPort" = 15672
                  "name" = "management"
                },
              ]
              "readinessProbe" = {
                "exec" = {
                  "command" = [
                    "rabbitmq-diagnostics",
                    "-q",
                    "ping",
                  ]
                }
                "initialDelaySeconds" = 20
                "periodSeconds" = 10
                "timeoutSeconds" = 10
              }
              "resources" = {
                "limits" = {
                  "cpu" = "500m"
                  "memory" = "512Mi"
                }
                "requests" = {
                  "cpu" = "250m"
                  "memory" = "256Mi"
                }
              }
              "volumeMounts" = [
                {
                  "mountPath" = "/var/lib/rabbitmq"
                  "name" = "data"
                },
              ]
            },
          ]
        }
      }
      "volumeClaimTemplates" = [
        {
          "metadata" = {
            "name" = "data"
          }
          "spec" = {
            "accessModes" = [
              "ReadWriteOnce",
            ]
            "resources" = {
              "requests" = {
                "storage" = "2Gi"
              }
            }
          }
        },
      ]
    }
  }
}
