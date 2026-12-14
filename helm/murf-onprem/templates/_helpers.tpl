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
