#!/system/bin/sh

REQUEST=/data/local/arch/run/blackarch-gui-control/request

while true; do
    if [ -s "$REQUEST" ]; then
        req="$(cat "$REQUEST")"
        : > "$REQUEST"

        case "$req" in
            open-x11)
                am start -n com.termux.x11/.MainActivity >/dev/null 2>&1
                ;;
            return-termux)
                am start -n com.termux/.app.TermuxActivity >/dev/null 2>&1
                ;;
        esac
    fi

    sleep 1
done
