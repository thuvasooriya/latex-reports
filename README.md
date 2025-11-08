# latex-reports

latex document repository organized for tectonic compilation

## requirements

- tectonic (latex compiler)
- just (command runner)

## usage

```sh
just # list all commands
just build fyp-feasibility
just build en2074-ga
just build intern
```

pdfs are exported to `exports/<project_name>.pdf`

## notes

- font paths in .tex files updated to use shared resources
- logo paths in template.cls files updated to use shared resources
- some projects may have undefined control sequences or missing assets (requires content fixes)
- build warnings for utf-8 sequences in packages are normal

## todo

- [ ] cleanup each project
- [ ] import all latex projects from overleaf
- [ ] latexindent setup
