#!/system/bin/sh
#
# zv900 app liveview test shell script
#
# Usage:    zv900_app_liveview_test.sh
#
# Date:     2021/09/08
# Version:  V1.0
# History:
#           V1.0 2021/09/08 Original version
#

log_path="/blackbox/applv_test.log"

function error_exit()
{
    case "$1" in
        1)
            echo "Start dji_media_sever faided."
            ;;
        2)
            echo "Start dji_sys failed."
            ;;
        3)
            echo "Can not fetch Log in $log_path."
            ;;
        4)
            echo "Pipeine in media sever send stream failed."
            ;;
        5)
            echo "App liveview turn on failed."
            ;;
        6)
            echo "dji_sys receive stream failed."
            ;;
        7)
            echo "Abnormal FPS of app liveview."
            ;;
        8)
            echo "App liveview turn off failed."
            ;;
        9)
            echo "dji_media_sever crash after test."
            ;;
        10)
            echo "dji_sys crash after test."
            ;;
        *)
            echo "App liveview test faided for unknown reason."
            ;;
    esac

    post_process

    echo "\n\nEnd at $(date +%Y/%m/%d\ %H:%M:%S)."
    echo "*******************ZV900 APP LIVEVIEW TEST END*******************"
    exit $1
}

function post_process()
{
    setprop test.applv.func.on 0
    setprop test.applv.enable 0
    echo "Disable app liveview test mode."

    [ -e $log_path ] && rm $log_path
}

function pre_process()
{
    #0 check dji_media_server
    pidof dji_media_server > /dev/null
    if [ $? -ne 0 ];then
        echo "Warning: dji_media_server is not exist, start it manually."
        start dji_media_server
        sleep 2

        pidof dji_media_server > /dev/null
        [ $? -ne 0 ] && error_exit 1
    fi

    #1 check dji_sys
    pidof dji_sys > /dev/null
    if [ $? -ne 0 ];then
        echo "Warning: dji_sys is not exist, start it manually."
        start dji_sys
        sleep 2

        pidof dji_sys > /dev/null
        [ $? -ne 0 ] && error_exit 2
    fi

    #2 record server pid
    pid_media=$(pidof dji_media_server)
    pid_sys=$(pidof dji_sys)
    echo "Server PID : media($pid_media), dji_sys($pid_sys)."

    #3 enable dji_sys applv test mode
    setprop test.applv.func.on 0
    setprop test.applv.enable 1
    echo "Enable app liveview test mode."
}

function test_check()
{
    #0 log file check
    [ -s $log_path ] || error_exit 3
    echo "Log file check ok."

    #1 media pipeline check
    local media_send_log_tag="\[FPS\]"
    grep "$media_send_log_tag" $log_path
    [ $? -eq 1 ] && error_exit 4
    echo "Media pipeline check ok."

    #2 app liveview turn on check
    local applv_on_log_tag="msg exec succeed! msg(1)"
    grep "$applv_on_log_tag" $log_path
    [ $? -eq 1 ] && error_exit 5
    echo "App liveview turn on check ok."

    #3 dji_sys receiver check
    local applv_send_log_tag="stream statistic"
    grep "$applv_send_log_tag" $log_path
    [ $? -eq 1 ] && error_exit 6
    echo "dji_sys receiver check ok."

    #4 FPS check
    local fps=$(grep "$applv_send_log_tag" $log_path | busybox awk -F"," 'END{print $3}' \
        | busybox awk '{print $2}' | busybox awk -F"." '{print $1}')
    local fps_down=49
    [ $fps -lt $fps_down ] && error_exit 7
    echo "Stream FPS check ok. FPS=$fps"

    #5 app liveview turn off check
    local applv_off_log_tag="msg exec succeed! msg(2)"
    grep "$applv_off_log_tag" $log_path
    [ $? -eq 1 ] && error_exit 8
    echo "App liveview turn off check ok."

    #6 sever pid check
    local pid_media_after=$(busybox ps | grep dji_media_server | grep -v grep | busybox awk '{print $1}')
    local pid_sys_after=$(busybox ps | grep "dji_sys$" | grep -v grep | busybox awk '{print $1}')
    echo "Server PID after test : media($pid_media_after), dji_sys($pid_sys_after)."
    [ "$pid_media_after" == "$pid_media" ] || error_exit 9
    [ "$pid_sys_after" == "$pid_sys" ] || error_exit 10
    echo "Servers pid check ok."

    echo "All test check ok."
}

function app_liveview_test_loop()
{
    local loop_num=10
    local run_time=5
    local i=1
    while (( i <= $loop_num ))
    do
        echo "********LOOP($i) TEST BEGIN********"
        logcat -c
        logcat > $log_path &
        local pid=$!

        setprop test.applv.func.on 1
        echo "App liveview turn on."

        echo "Test running("$run_time"s) ...."
        sleep $run_time

        setprop test.applv.func.on 0
        echo "App liveview turn off."

        sleep 2
        kill -9 $pid

        test_check

        echo "********LOOP($i) TEST END********\n\n"
        let i++
        sleep 2
    done
}

echo "*******************ZV900 APP LIVEVIEW TEST START*******************"
echo "Start at $(date +%Y/%m/%d\ %H:%M:%S).\n\n"

pre_process

app_liveview_test_loop

post_process

echo "\nCongratulations! app liveview test succeeded. *\(^o^)/* "
echo "\n\nEnd at $(date +%Y/%m/%d\ %H:%M:%S)."
echo "*******************ZV900 APP LIVEVIEW TEST END*******************"

exit 0
