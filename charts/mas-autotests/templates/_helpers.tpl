{{- define "mas-autotests.selectorLabels" -}}
app.kubernetes.io/name: {{ .Release.Name }}
{{- end -}}

{{- define "mas-autotests.labels" -}}
{{ include "mas-autotests.selectorLabels" . }}
app.kubernetes.io/version: {{ .Values.image.tag | quote }}
{{- end -}}
