{{/*
Single canary switch. Returns "true" (non-empty) only when canary.enabled is true.
Tolerates the string "true"/"false" in case the value arrives via --set-string.
Usage: {{- if include "rollout-app.canary" . }} ... {{- end }}
*/}}
{{- define "rollout-app.canary" -}}
{{- if eq (toString .Values.canary.enabled) "true" -}}true{{- end -}}
{{- end -}}
