function creds
    set -l profile c3life-$argv[1]-c3life-developers
echo "Setting AWS credentials for profile $profile"
     for line in (aws --no-verify-ssl configure export-credentials --profile $profile --format env | string split '\n')
        if string match -qr '^export ' -- $line
            # Split on '=' to separate variable and value
            set parts (string split '=' -- (string replace 'export ' '' -- $line))
            set var $parts[1]
            set val (string trim --chars='"' -- $parts[2])

            # Export in Fish
            set -xg $var $val
        end
    end
end
