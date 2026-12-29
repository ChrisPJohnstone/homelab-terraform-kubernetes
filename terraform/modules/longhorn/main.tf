resource "helm_release" "release" {
  name             = "longhorn"
  repository       = "https://charts.longhorn.io"
  chart            = "longhorn"
  version          = var.longhorn_version
  namespace        = var.namespace
  create_namespace = false
  wait             = true
  set = [
    {
      name  = "persistence.defaultClass"
      value = "true"
    },
    {
      name  = "persistence.defaultClassReplicaCount"
      value = tostring(var.replica_count)
    },
    {
      name  = "persistence.reclaimPolicy"
      value = "Retain"
    },
    {
      name  = "defaultSettings.defaultDataPath"
      value = "/var/mnt/longhorn"
    }
  ]
}
