_editdt() {
    local cur prev
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"

    case "$prev" in
        -a)
            _editdt_all_files
            return
            ;;
        -c)
            _editdt_root_files
            return
            ;;
        -e)
            _editdt_home_files
            return
            ;;
        -n)
            return
            ;;
    esac

    if [[ "$cur" == -* ]]; then
        COMPREPLY=( $(compgen -W "-a -c -e -n -h" -- "$cur") )
    fi
}

_editdt_all_files() {
    local -a all_files
    local -A seen
    local f base
    local cur="${COMP_WORDS[COMP_CWORD]}"

    if [[ -d "$HOME/.local/share/applications" ]]; then
        for f in "$HOME"/.local/share/applications/*.desktop; do
            [[ -e "$f" ]] || continue
            base="${f##*/}"
            base="${base%.desktop}"
            all_files+=("$base")
            seen["$base"]=1
        done
    fi

    if [[ -d /usr/share/applications ]]; then
        for f in /usr/share/applications/*.desktop; do
            [[ -e "$f" ]] || continue
            base="${f##*/}"
            base="${base%.desktop}"
            if [[ -z ${seen["$base"]} ]]; then
                all_files+=("$base")
            fi
        done
    fi

    COMPREPLY=( $(compgen -W "${all_files[*]}" -- "$cur") )
}

_editdt_root_files() {
    local -a root_files
    local -A seen
    local f base
    local cur="${COMP_WORDS[COMP_CWORD]}"

    if [[ -d "$HOME/.local/share/applications" ]]; then
        for f in "$HOME"/.local/share/applications/*.desktop; do
            [[ -e "$f" ]] || continue
            base="${f##*/}"
            base="${base%.desktop}"
            seen["$base"]=1
        done
    fi

    if [[ -d /usr/share/applications ]]; then
        for f in /usr/share/applications/*.desktop; do
            [[ -e "$f" ]] || continue
            base="${f##*/}"
            base="${base%.desktop}"
            if [[ -z ${seen["$base"]} ]]; then
                root_files+=("$base")
            fi
        done
    fi

    COMPREPLY=( $(compgen -W "${root_files[*]}" -- "$cur") )
}

_editdt_home_files() {
    local -a home_files
    local f base
    local cur="${COMP_WORDS[COMP_CWORD]}"

    if [[ -d "$HOME/.local/share/applications" ]]; then
        for f in "$HOME"/.local/share/applications/*.desktop; do
            [[ -e "$f" ]] || continue
            base="${f##*/}"
            base="${base%.desktop}"
            home_files+=("$base")
        done
    fi

    COMPREPLY=( $(compgen -W "${home_files[*]}" -- "$cur") )
}

complete -F _editdt editdt
