function fna
    if test "$argv[1]" = "sudo"
        command sudo nano --rcfile /home/felitius/.nanorc $argv[2..]
    else
        command nano --rcfile ~/.nanorc $argv
    end
end
