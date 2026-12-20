function _awabbre_internal_dependencies_revert-paths --inherit-variable=additional_function_paths --description='Revert the dependency paths back to the original form'
    set --query --export --local -- deps_loaded_from_helper &&
        return # already loaded

    set --erase -- fish_function_path[1..(count {$additional_function_paths})]
end
