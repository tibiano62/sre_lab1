resource "helm_release" "kps" {
  name       = "kps"
  namespace  = "monitoring"
  create_namespace = true
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = "61.7.0"
  depends_on = [null_resource.kind_cluster]

  values = [<<EOF
grafana:
  adminPassword: "admin123"
  service:
    type: NodePort
prometheus:
  prometheusSpec:
    scrapeInterval: "15s"
alertmanager:
  config:
    route:
      receiver: "null"
    receivers:
      - name: "null"
EOF
  ]
}