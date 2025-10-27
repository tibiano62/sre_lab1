resource "helm_release" "ingress_nginx" {
  name             = "ingress-nginx"
  repository       = "https://kubernetes.github.io/ingress-nginx"
  chart            = "ingress-nginx"     # ← OJO: aquí había un typo en algunas muestras ("ngress-nginx")
  namespace        = "ingress-nginx"
  create_namespace = true
  depends_on       = [null_resource.kind_cluster]

  timeout = 900
  wait    = true

  values = [<<EOF
controller:
  kind: DaemonSet
  hostPort:
    enabled: true
  service:
    type: NodePort
  nodeSelector:
    ingress-ready: "true"
  tolerations:
    - key: "node-role.kubernetes.io/control-plane"
      operator: "Exists"
      effect: "NoSchedule"
  admissionWebhooks:
    enabled: true
    patch:
      enabled: true
EOF
  ]
}
