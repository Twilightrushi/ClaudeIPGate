use scripting additions

property permittedip : "YOUR_ALLOWED_PUBLIC_IP"
property proxyurl : "http://127.0.0.1:YOUR_PROXY_PORT"

try
    set detectedip to missing value
    set ipservices to {"https://icanhazip.com", "https://ipinfo.io/ip", "https://ifconfig.me/ip", "https://api.ipify.org"}

    repeat with ipservice in ipservices
        try
            set shellcmd to "/usr/bin/curl -x " & proxyurl & " -sS --fail --max-time 5 " & quoted form of (contents of ipservice) & " | /usr/bin/tr -d '[:space:]'"
            set candidateip to (do shell script shellcmd)
            if candidateip is not "" then
                set detectedip to candidateip
                exit repeat
            end if
        end try
    end repeat

    if detectedip is missing value then
        error "Could not reach any configured IP lookup service." number 7
    end if

    if detectedip is permittedip then
        do shell script "open '/Applications/Claude.app'"
    else
        set deniedmessage to "Current IP is: " & detectedip & return & "rather than (" & permittedip & "). Therefore we have stopped you from using Claude."
        display dialog deniedmessage buttons {"OK"} default button 1 with icon stop with title "Verboten"
    end if

on error errmsg number errnum
    set errormessage to "No IP obtained." & return & "ErrorCode: " & errnum & return & "Detail: " & errmsg
    display dialog errormessage buttons {"OK"} default button 1 with icon stop with title "Network Error"
end try
