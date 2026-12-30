{{/*
Expand the name of the chart.
*/}}
{{- define "zhield-identity.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "zhield-identity.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "zhield-identity.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "zhield-identity.labels" -}}
helm.sh/chart: {{ include "zhield-identity.chart" . }}
{{ include "zhield-identity.selectorLabels" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: identity
app.kubernetes.io/part-of: zhield
{{- end }}

{{/*
Selector labels. Keep this to app.kubernetes.io/name so resources deployed by
the legacy kustomize overlay can be adopted without changing immutable
Deployment selectors.
*/}}
{{- define "zhield-identity.selectorLabels" -}}
app.kubernetes.io/name: {{ include "zhield-identity.name" . }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "zhield-identity.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "zhield-identity.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}
