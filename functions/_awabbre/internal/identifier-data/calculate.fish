function _awabbre_internal_identifier-data_calculate --description='Calculate identifier from the passed inputs' --no-scope-shadowing --inherit-variable={identifier_prefix,regex_initials,_flag_base,initial_args,subcommand}
    set --local -- regex_str =
    set --query --local -- regex_initials &&
        set --local -- regex_str r

    set --local -- escaped_bases (string escape --style=script --no-quoted -- {$_flag_base})
    set --local -- escaped_arguments (string escape --style=script --no-quoted -- {$initial_args} {$subcommand})

    echo {$identifier_prefix}{$regex_str}:(
        string escape --style=var -- " $escaped_bases  $escaped_arguments" # separate escaped lists with consequent unescaped spaces. It cannot be part of a token since the second space would always have `\` prefixed to it.
    )
end
