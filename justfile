default:
    @just --list

alias b := build

build project:
    mkdir -p exports
    cd projects/{{ project }} && tectonic -X compile {{ project }}.tex -o "../../exports"

img_optimize:
    image_optim --recursive projects/ shared/
