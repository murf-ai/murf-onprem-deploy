{{/* murf.image: (list $ "murf/name:tag") -> "<images.registry>/name:tag", or the name as given when no registry is set. */}}
{{- define "murf.image" -}}
{{- $root := index . 0 -}}
{{- $img := index . 1 -}}
{{- with $root.Values.images.registry -}}
{{ trimSuffix "/" . }}/{{ trimPrefix "murf/" $img }}
{{- else -}}
{{ $img }}
{{- end -}}
{{- end -}}

{{/* murf.llsURLs: the worker endpoint(s) of the license server(s), comma-separated with HA. */}}
{{- define "murf.llsURLs" -}}
{{- if .Values.lls.ha.enabled -}}
{{- $u := list -}}
{{- range $i := until (int .Values.lls.ha.replicas) -}}
{{- $u = append $u (printf "https://murf-lls-%d:8443" $i) -}}
{{- end -}}
{{ join "," $u }}
{{- else -}}
https://murf-lls:8443
{{- end -}}
{{- end -}}
