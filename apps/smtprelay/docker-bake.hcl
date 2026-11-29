target "docker-metadata-action" {}

variable "VERSION" {
  // renovate: datasource=github-releases depName=decke/smtprelay versioning=semver
  default = "v1.14.0"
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
    VERSION = "${VERSION}"
    GOLANG_VERSION = "1.25"
  }
  labels = {
    "org.opencontainers.image.source" = "${SOURCE}"
    "org.opencontainers.image.title" = "smtprelay"
    "org.opencontainers.image.description" = "Simple Golang SMTP relay/proxy server (decke/smtprelay)"
  }
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
}

target "image-all" {
  inherits = ["image"]
  platforms = ["linux/amd64"]
}
