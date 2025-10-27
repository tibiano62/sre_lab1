resource "null_resource" "kind_cluster" {
  provisioner "local-exec" {
    command = <<EOT
set -e
if ! command -v kind >/dev/null; then
  echo "Instala kind primero"; exit 1
fi
if ! kubectl cluster-info >/dev/null 2>&1; then
  kind create cluster --name sre-lab --config ./kind-config.yaml --wait 90s
fi
EOT
  }
}