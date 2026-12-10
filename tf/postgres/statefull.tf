resource "kubernetes_manifest" "statefulset_postgres" {
  manifest = {
    "apiVersion" = "apps/v1"
    "kind" = "StatefulSet"
    "metadata" = {
      "name" = "postgres"
    }
    "spec" = {
      "replicas" = 2
      "selector" = {
        "matchLabels" = {
          "app" = "postgres"
        }
      }
      "serviceName" = "postgres"
      "template" = {
        "metadata" = {
          "labels" = {
            "app" = "postgres"
          }
        }
        "spec" = {
          "containers" = [
            {
              "envFrom" = [
                {
                  "secretRef" = {
                    "name" = "postgres-secret"
                  }
                },
              ]
              "image" = "postgres:18.7"
              "livenessProbe" = {
                "exec" = {
                  "command" = [
                    "pg_isready",
                  ]
                }
              }
              "name" = "postgres"
              "ports" = [
                {
                  "containerPort" = 5432
                },
              ]
              "volumeMounts" = [
                {
                  "mountPath" = "/var/lib/postgresql"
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
                "storage" = "5Gi"
              }
            }
          }
        },
      ]
    }
  }
}
