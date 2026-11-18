# os.which: prázdná položka PATH (":" na kraji, "::") neprohledává aktuální
# adresář (0.10.12); výslovná "." ano. Test běží z kořene repozitáře, kde
# je spustitelný soubor "lsl".
load os

if arg(1) == "child":
    found = os.which("lsl")
    if found == None:
        print "not found"
    else:
        print "found", found
    end
    call exit(0)
end

call system(["env", "PATH=:/lsl-which-missing", executable_path(), "child"])
call system(["env", "PATH=/lsl-which-missing::/lsl-which-other", executable_path(), "child"])
call system(["env", "PATH=.", executable_path(), "child"])
