{{/*
Selector labels. Call with a dict that holds the component and the instance,
for example (dict "component" "server" "instance" "loadsim-server").
*/}}
{{- define "loadsim.selectorLabels" -}}
app.kubernetes.io/name: loadsim
app.kubernetes.io/component: {{ .component }}
app.kubernetes.io/instance: {{ .instance }}
{{- end -}}

{{- define "loadsim.labels" -}}
{{ include "loadsim.selectorLabels" . }}
app.kubernetes.io/part-of: cn-observ
{{- end -}}

{{- define "loadsim.image" -}}
{{ .Values.image.repository }}:{{ .Values.image.tag }}
{{- end -}}

{{- define "loadsim.podSecurityContext" -}}
runAsNonRoot: true
seccompProfile:
  type: RuntimeDefault
{{- end -}}

{{- define "loadsim.containerSecurityContext" -}}
allowPrivilegeEscalation: false
readOnlyRootFilesystem: true
capabilities:
  drop: ["ALL"]
{{- end -}}

{{- define "loadsim.probes" -}}
readinessProbe:
  httpGet:
    path: /healthz
    port: http
livenessProbe:
  httpGet:
    path: /healthz
    port: http
{{- end -}}

{{/*
Names of all loadgen instances, comma separated, for example "a,b,c".
*/}}
{{- define "loadsim.sources" -}}
{{- $names := list }}
{{- range .Values.loadgen.instances }}
{{- $names = append $names .name }}
{{- end }}
{{- join "," $names }}
{{- end -}}

{{- define "loadsim.scrapeAnnotations" -}}
prometheus.io/scrape: "true"
prometheus.io/port: "8080"
prometheus.io/path: /metrics
{{- end -}}
