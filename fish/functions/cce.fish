function cce  
    if test (count $argv) -ne 1
        echo "Usage: c <file.c>"
        return 1
    end

    gcc $argv[1]

    if test $status -eq 0
        ./a.out
    end
end
