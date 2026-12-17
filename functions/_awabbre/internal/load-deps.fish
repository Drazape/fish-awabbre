function _awabbre_internal_load-deps --no-scope-shadowing --description='Nix dependencies: string placements to be overridden with store paths'
    set --query --export --local -- deps_loaded_from_helper &&
        return # already loaded

    for dependency_configurations in /dev/null # shell-startup directories
        for dependency_config in {$dependency_configurations}/*
            source -- {$dependency_config}
        end
    end
    set --prepend -- fish_function_path PATHS-TO-DEPENDENCY-FUNCTIONS
end
