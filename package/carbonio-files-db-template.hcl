// SPDX-FileCopyrightText: 2022 Zextras <https://www.zextras.com>
//
// SPDX-License-Identifier: AGPL-3.0-only

// Generated from the packaged template by carbonio-files-db setup and, in the sidecar image,
// at container start: local edits to this file are overwritten.
// To change the values, set them in /etc/zextras/service-discover/carbonio-files-db.env
// (KEY=value lines; in the sidecar image, container environment variables).
// Invalid values fall back to the defaults printed at the end of carbonio-files-db setup.

{{ $duration := "^([0-9]+(ns|us|ms|s|m|h))+$" -}}
{{ $address := "^[A-Za-z0-9.:-]+$" -}}
{{ $db_address := "127.0.0.1" }}{{ if env "DB_ADDRESS" | regexMatch $address }}{{ $db_address = env "DB_ADDRESS" }}{{ end -}}
{{ $check_timeout := "1s" }}{{ if env "CHECK_TIMEOUT" | regexMatch $duration }}{{ $check_timeout = env "CHECK_TIMEOUT" }}{{ end -}}
{{ $check_interval := "5s" }}{{ if env "CHECK_INTERVAL" | regexMatch $duration }}{{ $check_interval = env "CHECK_INTERVAL" }}{{ end -}}
services {
  check {
    tcp      = "{{ $db_address }}:5432"
    timeout  = "{{ $check_timeout }}"
    interval = "{{ $check_interval }}"
  }
  connect {
    sidecar_service {
      proxy {
        local_service_address = "{{ $db_address }}"
      }
    }
  }
  name    = "carbonio-files-db"
  port    = 5432
}
