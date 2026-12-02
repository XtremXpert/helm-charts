{{- define "vaultwarden.fullname" -}}
{{- printf "vaultwarden" -}}
{{- end -}}

{{- define "vaultwarden.adminSecretName" -}}
{{- if .Values.adminToken.existingSecret -}}
{{- .Values.adminToken.existingSecret -}}
{{- else -}}
{{- printf "%s-admin" (include "vaultwarden.fullname" .) -}}
{{- end -}}
{{- end -}}

{{- define "vaultwarden.claimName" -}}
{{- .Values.persistence.existingClaim | default (printf "%s-data" (include "vaultwarden.fullname" .)) -}}
{{- end -}}
