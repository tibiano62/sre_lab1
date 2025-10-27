resource "helm_release" "jenkins" {
  name             = "jenkins"
  namespace        = "ci"
  create_namespace = true
  repository       = "https://charts.jenkins.io"
  chart            = "jenkins"
  # sin "version" -> usa la última disponible del repo
  depends_on       = [null_resource.kind_cluster]

  timeout = 900
  wait    = true

  values = [<<EOF
controller:
  admin:
    username: "admin"
    password: "admin123"

  serviceType: "NodePort"

  # En Kind suele no haber StorageClass; desactívalo para simplificar
  persistence:
    enabled: false

  installPlugins:
    - kubernetes
    - workflow-aggregator
    - git
    - configuration-as-code
EOF
  ]
}