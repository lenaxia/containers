target "docker-metadata-action" {}

variable "VERSION" {
  default = "1.35.3"
}

variable "PSQL_VERSION" {
  // renovate: datasource=repology depName=alpine_3_22/postgresql17-client versioning=loose
  default = "17.12-r0"
}

variable "GH_VERSION" {
  // renovate: datasource=github-releases depName=cli/cli
  default = "2.108.0"
}

variable "CURL_VERSION" {
  // renovate: datasource=repology depName=alpine_3_22/curl versioning=loose
  default = "8.14.1-r4"
}

variable "JQ_VERSION" {
  // renovate: datasource=repology depName=alpine_3_22/jq versioning=loose
  default = "1.8.2-r0"
}

variable "OPENSSL_VERSION" {
  // renovate: datasource=repology depName=alpine_3_22/openssl versioning=loose
  default = "3.5.10-r0"
}

variable "SOURCE" {
  default = "https://github.com/lenaxia/containers"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    KUBECTL_VERSION = "${VERSION}"
    PSQL_VERSION    = "${PSQL_VERSION}"
    GH_VERSION      = "${GH_VERSION}"
    CURL_VERSION    = "${CURL_VERSION}"
    JQ_VERSION      = "${JQ_VERSION}"
    OPENSSL_VERSION = "${OPENSSL_VERSION}"
  }
  labels = {
    "org.opencontainers.image.source" = "${SOURCE}"
  }
}

target "image-local" {
  inherits = ["image"]
  output   = ["type=docker"]
}

target "image-all" {
  inherits = ["image"]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
}
