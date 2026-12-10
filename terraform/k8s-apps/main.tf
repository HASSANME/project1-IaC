locals {
  tier0_services = ["infra]"
  tier1_services = ["postgres", "rabbitmq"]
  tier2_services = ["product", "counter"]
  tier3_services = ["barista", "kitchen", "proxy", "web"]

  k8s_root = "${path.module}/../../kubernetes"


  tier0_manifests = merge([
    for svc in local.tier0_services : {
      for file in fileset("${local.k8s_root}/${svc}", "*.yaml") :
      "${svc}/${file}" => "${local.k8s_root}/${svc}/${file}"
    }
  ]...)

  tier1_manifests = merge([
    for svc in local.tier1_services : {
      for file in fileset("${local.k8s_root}/${svc}", "*.yaml") :
      "${svc}/${file}" => "${local.k8s_root}/${svc}/${file}"
    }
  ]...)

  tier2_manifests = merge([
    for svc in local.tier2_services : {
      for file in fileset("${local.k8s_root}/${svc}", "*.yaml") :
      "${svc}/${file}" => "${local.k8s_root}/${svc}/${file}"
    }
  ]...)

  tier3_manifests = merge([
    for svc in local.tier3_services : {
      for file in fileset("${local.k8s_root}/${svc}", "*.yaml") :
      "${svc}/${file}" => "${local.k8s_root}/${svc}/${file}"
    }
  ]...)
}

resource "kubectl_manifest" "tier0_infra" {
  for_each  = local.tier0_manifests
  yaml_body = file(each.value)
}

resource "kubectl_manifest" "tier1_backing" {
  for_each  = local.tier1_manifests
  yaml_body = file(each.value)
  depends_on = [kubectl_manifest.tier1_infra]
}

resource "kubectl_manifest" "tier2_apis" {
  for_each   = local.tier2_manifests
  yaml_body  = file(each.value)
  depends_on = [kubectl_manifest.tier1_backing]
}

resource "kubectl_manifest" "tier3_edge" {
  for_each   = local.tier3_manifests
  yaml_body  = file(each.value)
  depends_on = [kubectl_manifest.tier2_apis]
}