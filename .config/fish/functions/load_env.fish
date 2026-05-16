function load_env
    for line in (cat $argv[1])
        set line (string trim $line)

        if test -z "$line"; or string match -q '#*' $line
            continue
        end

        set -l key (string split -m1 '=' $line)[1]
        set -l val (string split -m1 '=' $line)[2]

        set -xg $key $val
    end
end

