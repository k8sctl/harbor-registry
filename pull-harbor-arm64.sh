DOCKERHUB_USER="${DOCKERHUB_USER:-k8sctl}"
TAG="${TAG:-v2.3.5-6a2b7b30-arm64-20260123}"

IMAGES=(
  "harbor-log"
  "registry-photon"
  "harbor-registryctl"
  "harbor-db"
  "harbor-core"
  "harbor-portal"
  "harbor-jobservice"
  "redis-photon"
  "nginx-photon"
  "prepare"
)

echo "[+] Pull Harbor ARM64 images"
echo "    user=${DOCKERHUB_USER}"
echo "    tag=${TAG}"
echo

for img in "${IMAGES[@]}"; do
  full="${DOCKERHUB_USER}/${img}:${TAG}"
  echo "docker pull ${full}"
  docker pull "${full}"
done

echo
echo "[OK] Done."
