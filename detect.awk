# Linux key bitmap is printed most significant word first.
/^I:/ { uhid = 0; devices++ }
/^S: Sysfs=.*\/uhid\// { uhid = 1 }
uhid && /^B: KEY=/ {
    # KEY_Q through KEY_I (16..23), KEY_A and KEY_S (30..31).
    low = tolower($NF)
    sub(/^key=/, "", low)
    n = length(low)
    if (n >= 8 && substr(low, n-5, 2) == "ff" && substr(low, n-7, 1) ~ /[c-f]/) found = 1
}
END {
    if (!devices) exit 2
    print found ? "CONNECTED" : "DISCONNECTED"
}
