{{- define "bootstrap.configMap" }}
---
apiVersion: v1
kind: ConfigMap
metadata:
  name: parent-values
  namespace: {{ .namespace }}
data:
  values.yaml: |-
    kubeit:
      env: {{ .prodOrNonprod }}
      region: {{ .region }}
      shortRegion: {{ .shortRegion }}
{{- if .drShortRegion }}
      drShortRegion: {{ .drShortRegion }}
{{- end }}
      clusterColour: {{ .clusterColour }}
      tenantName: {{ .tenantName }}
      workloadIdentityClientId: {{ .workloadIdentityClientId }}
{{- end }}
