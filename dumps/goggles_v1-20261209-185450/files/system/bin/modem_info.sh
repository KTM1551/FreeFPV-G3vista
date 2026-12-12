#!/system/bin/sh

channel=$1
option=$2

ip_ifc="dmi_data_ip"

#use hex (FFFC1000) results in negative integer, just use decimal
topinfo_base=4294709248 #`echo $((16#0FFFC1000))`
nvram_uncal_base=`echo $((16#0B52A000))`

topinfo_legacy_base=`expr $topinfo_base + 256`

boot_status_apa7=`expr $topinfo_base + 0`
boot_status_rta7=`expr $topinfo_base + 4`
boot_status_m0=`expr $topinfo_base + 8`
boot_status_x1643=`expr $topinfo_base + 12`
boot_status_4500_0=`expr $topinfo_base + 16`
boot_status_4500_1=`expr $topinfo_base + 20`
dsp_build_date=`expr $topinfo_base + 112`  #0x70
dsp_build_time=`expr $topinfo_base + 124`  #0x7C
cpa7_build_date=`expr $topinfo_base + 136`  #0x88
cpa7_build_time=`expr $topinfo_base + 148`  #0x94

dbg_cp_ready=`expr $topinfo_legacy_base + 23`    #0x17
cp_state=`expr $topinfo_legacy_base + 28`        #0x1c
cp_report=`expr $topinfo_legacy_base + 29`       #0x1d
cp_report_seq=`expr $topinfo_legacy_base + 30`   #0x1e
cp_boot_status0=`expr $topinfo_legacy_base + 32` #0x20
cp_boot_status1=`expr $topinfo_legacy_base + 36` #0x24
#dsp_version=`expr $topinfo_legacy_base + 44`     #0x2c
#dsp_patchver=`expr $topinfo_legacy_base + 46`    #0x2e
#dsp_typever=`expr $topinfo_legacy_base + 47`     #0x2f
uav_or_gnd=`expr $topinfo_legacy_base + 48`      #0x30
#cpa7_version=`expr $topinfo_legacy_base + 60`    #0x3c
#cpa7_patchver=`expr $topinfo_legacy_base + 62`   #0x3e
#cpa7_typever=`expr $topinfo_legacy_base + 63`    #0x3f
force_assert=`expr $topinfo_legacy_base + 67`    #0x43
cpa7_version_build=`expr $topinfo_legacy_base + 136`    #0x88
cpa7_version_revision=`expr $topinfo_legacy_base + 137` #0x89
cpa7_version=`expr $topinfo_legacy_base + 138`          #0x8a
cpa7_version_product=`expr $topinfo_legacy_base + 139`  #0x8b
dsp_version_build=`expr $topinfo_legacy_base + 144`     #0x90
dsp_version_revision=`expr $topinfo_legacy_base + 145`  #0x91
dsp_version=`expr $topinfo_legacy_base + 146`           #0x92
dsp_version_product=`expr $topinfo_legacy_base + 147`   #0x93
ap_reboot_flag=`expr $topinfo_legacy_base + 64`  #0x40


gnd_id=`expr $nvram_uncal_base + 4`              #0x4
uav_id=`expr $nvram_uncal_base + 12`             #0xc
run_time=`expr $nvram_uncal_base + 24`         #0x18

dsp_assert_info=294645760 #0x118ff000 32b

env_detect()
{
    if [ -z $DEVICE_TYPE ]; then
        DEVICE_TYPE=`getprop | grep ro.boot.device | busybox awk -F : '{printf $2}' | cut -d '[' -f2 | cut -d ']' -f1`
    fi

    if [ $DEVICE_TYPE = "GND" ]; then
        board_type="gnd"
        remote_ip="192.168.41.1"
        local_ip="192.168.41.2"
        lmi6_host_pid=`ps | grep dji_hdvt_gnd | busybox awk '{print $2}'`
        lmi6_host_pidname="dji_hdvt_gnd"
        echo "device type is GND"
    elif [ $DEVICE_TYPE = "UAV" ]; then
        board_type="uav"
        remote_ip="192.168.41.2"
        local_ip="192.168.41.1"
        lmi6_host_pid=`ps | grep dji_hdvt_uav | busybox awk '{print $2}'`
        lmi6_host_pidname="dji_hdvt_uav"
        echo "device type is UAV"
    elif [ $DEVICE_TYPE = "GLASS" ]; then
        board_type="glass"
        remote_ip="192.168.41.1"
        local_ip="192.168.41.2"
        lmi6_host_pid=`ps | grep dji_hdvt_gnd | busybox awk '{print $2}'`
        lmi6_host_pidname="dji_hdvt_gnd"
        echo "device type is GLASS"
    else
        echo "do not support device type $DEVICE_TYPE"
        exit 1
    fi
}

function modem_reverse()
{
    ip link set $ip_ifc down
    sdrs_log_cmd hdvt 19
    sleep 0.3
    local res=-1
    while [ i -lt 20 ]; do
        bootready=`busybox devmem $dbg_cp_ready 8`
        if [ $bootready = "0x55" ]; then
            res=0
            ip link set $ip_ifc up
            break
        else
            i=$((i+1))
            sleep 0.3
        fi
    done
    if [ $res -eq -1 ]; then
        echo "modem reverse failed"
        return 1
    else
        echo "modem reverse ok"
        return 0
    fi
    return 1
}

function modem_reboot()
{
    ip link set $ip_ifc down
    sdrs_log_cmd hdvt 22
    sleep 0.3
    i=0
    local res=-1
    while [ i -lt 20 ]; do
        bootready=`busybox devmem $dbg_cp_ready 8`
        if [ $bootready = "0x55" ]; then
            res=0
            ip link set $ip_ifc up
            break
        else
            i=$((i+1))
            sleep 0.3
        fi
    done
    if [ $res -eq -1 ]; then
        echo "modem reboot failed"
        return 1
    else
        echo "modem reboot ok"
        return 0
    fi
    return 1
}

function judge_pair_result()
{
    local pair_type=$1
    for i in $(busybox seq 1 20); do
        sleep 0.05
        cpstate=`busybox devmem $cp_report 8`
        if [ $cpstate == "0x01" ]; then
            echo "enter into pairing state $cpstate check time $i"
            break
        fi
    done
    if [ $cpstate = "0x01" ]; then
        for i in $(busybox seq 1 120); do
            cpstate=`busybox devmem $cp_report 8`
            if [ $cpstate == "0x02" ]; then
                echo "$i connected"
                return 0
            elif [ "$pair_type" = "sub" ] && [ $cpstate != "0x01" ]; then
                echo "$i sub gnd connected"
                return 0
            else
               echo "$i not connected"
               sleep 0.5
            fi
        done
    else
        echo "not enter into pairing state, please try again"
        return 1
    fi
    return 1
}

function read_build_info()
{
    build_str=''
    for i in $(busybox seq 1 12); do
        char_value=`busybox devmem $date_addr 8`
        char_value=`echo $char_value|busybox sed "s/0x//g"`
        char=`printf "\x${char_value}\n"`
        date_addr=`expr $date_addr + 1`
        build_str=$build_str$char
    done
}

function read_cp_build_info()
{
    local date_addr=$cpa7_build_date
    read_build_info
    rta7_date=$build_str

    local date_addr=$cpa7_build_time
    read_build_info
    rta7_time=$build_str
    echo "RTA7 build :$rta7_time $rta7_date"

    local date_addr=$dsp_build_date
    read_build_info
    dsp_date=$build_str

    local date_addr=$dsp_build_time
    read_build_info
    dsp_time=$build_str
    echo "DSP build :$dsp_time $dsp_date"
}

function print_dsp_assert_info()
{
    tmp_assert_info=`busybox devmem $dsp_assert_info 32`
    echo "DSP assert info: $tmp_assert_info"
}

if [ -z $channel ]; then
    channel="modem_info"
fi

if [ is$channel = is"-h" ]; then
    echo "Usage: modem_info.sh lmi_name"
    echo "       modem_info.sh ver     (show modem version)"
    echo "       modem_info.sh VER     (show modem new version format)"
    echo "       modem_info.sh pair    (goto modem pairing state)"
    echo "       modem_info.sh state   (report modem state)"
    echo "       modem_info.sh auto    (enter pairing and report connect state at most 30 times)"
    echo "       modem_info.sh cps     (get cp state from cp directly)"
    echo "       modem_info.sh set     (show modem set value)"
    echo "       modem_info.sh get     (show modem read value)"
    echo "       modem_info.sh boot    (show modem boot status)"
    echo "       modem_info.sh reboot  (reset modem as normal mode)"
    echo "       modem_info.sh reverse (reset modem as reverse mode)"
    echo "       modem_info.sh pairid  (show pairing self id and remote id)"
    exit 1
fi

if [ is$channel = is"$ip_ifc" ]; then
    cat /sys/devices/platform/pigeon-modem/net/$ip_ifc/bridge_net_info
elif [[ is$channel = is"lmi0" ||
        is$channel = is"lmi1" ||
        is$channel = is"lmi4" ||
        is$channel = is"lmi5" ||
        is$channel = is"lmi6" ||
        is$channel = is"lmi7" ||
        is$channel = is"lmi10" ||
        is$channel = is"TPC0" ||
        is$channel = is"TPC1" ||
        is$channel = is"socbridge" ]]; then
    cat /sys/devices/platform/pigeon-modem/misc/$channel/bridge_info
elif [ is$channel = is"pair" ]; then
    busybox devmem $cp_state 8 0x80
elif [ is$channel = is"bridge" ]; then
    cat /sys/devices/platform/pigeon-modem/bridge_info
elif [ is$channel = is"set" ]; then
    cat /sys/devices/platform/pigeon-modem/set_info
elif [ is$channel = is"get" ]; then
    cat /sys/devices/platform/pigeon-modem/get_info
elif [ is$channel = is"ver" ]; then
    modemarm_ver=$((`busybox devmem $cpa7_version 32`))
    modemdsp_ver=$((`busybox devmem $dsp_version 32`))
    debug_flag=0 #`busybox devmem 0xefff0040 32`
    echo "modemarm version: $modemarm_ver"
    echo "modemdsp version: $modemdsp_ver"
    if [ $debug_flag = 0x00000055 ]; then
        echo "modemarm is debug version"
    else
        echo "modemarm is non-debug version"
    fi
elif [ is$channel = is"VER" ]; then
    modemarm_ver=$((`busybox devmem $cpa7_version 8`))
    modemarm_product=$((`busybox devmem $cpa7_version_product 8`))
    modemarm_revision=$((`busybox devmem $cpa7_version_revision 8`))
    modemarm_build=$((`busybox devmem $cpa7_version_build 8`))

    modemdsp_ver=$((`busybox devmem $dsp_version 8`))
    modemdsp_product=$((`busybox devmem $dsp_version_product 8`))
    modemdsp_revision=$((`busybox devmem $dsp_version_revision 8`))
    modemdsp_build=$((`busybox devmem $dsp_version_build 8`))

    debug_flag=0 #`busybox devmem 0xefff0040 32`
    busybox printf "modemarm version %02d.%02d.%02d.%02d\n" $modemarm_product $modemarm_ver $modemarm_revision $modemarm_build
    busybox printf "modedsp version %02d.%02d.%02d.%02d\n" $modemdsp_product $modemdsp_ver $modemdsp_revision $modemdsp_build
    read_cp_build_info
    if [ $debug_flag = 0x00000055 ]; then
        echo "modemarm is debug version"
    else
        echo "modemarm is non-debug version"
    fi
elif [ is$channel = is"boot" ]; then
    bootstate0=`busybox devmem $cp_boot_status0 32`
    bootstate1=`busybox devmem $cp_boot_status1 32`
    bootready=`busybox devmem $dbg_cp_ready 8`
    if [ $bootstate0  = "0xBBEE3388" ] && [ $bootstate1 = "0x00003344" ] && [ $bootready = "0x55" ]; then
        echo "normal boot"
    else
        echo "ignormal boot bootstate0: $bootstate0 bootstate1: $bootstate1 ready: $bootready"
    fi
elif [ is$channel = is"state" ]; then
    env_detect
    if [ -z $lmi6_host_pid ]; then
        echo "$lmi6_host_pidname don't run, exit modem_info.sh"
        exit 1
    fi
    state=`busybox devmem $cp_state 8`
    if [ $state = '0x00' ]; then
        echo "not work state"
    elif [ $state = "0x01" ]; then
        echo "pairing state"
    elif [ $state = "0x02" ]; then
        echo "normal state"
    elif [ $state = "0x03" ]; then
        echo "lost state"
    elif [ $state = "0x04" ]; then
        echo "arma7 err state"
    elif [ $state = "0x05" ]; then
        echo "dsp err state"
    elif [ $state = "0x06" ]; then
        echo "amt mode state"
    else
        echo "unkown state $state"
    fi
elif [ is$channel = is"cps" ]; then
    cpstate=`busybox devmem $cp_report 8`
    cpstate_seq=`busybox devmem $cp_report_seq 8`
    cpsmode=`busybox devmem $uav_or_gnd 8`
    cpsruntime=`busybox devmem $run_time 32`
    if [ $cpsmode = '0x00' ]; then
        cpsmode_str="run as illeage mode"
    elif [ $cpsmode = '0x01' ]; then
        cpsmode_str="run as cp uav mode"
    elif [ $cpsmode = '0x02' ]; then
        cpsmode_str="run as cp gnd mode"
    elif [ $cpsmode = '0x03' ]; then
        cpsmode_str="run as cp glass mode"
    fi

    if [ $cpstate = '0x00' ]; then
        echo "not work state, $cpsmode_str, seq $cpstate_seq"
    elif [ $cpstate = "0x01" ]; then
        echo "pairing state, $cpsmode_str, seq $cpstate_seq"
    elif [ $cpstate = "0x02" ]; then
        echo "normal state, $cpsmode_str, seq $cpstate_seq"
    elif [ $cpstate = "0x03" ]; then
        echo "lost state, $cpsmode_str, seq $cpstate_seq"
    elif [ $cpstate = "0x04" ]; then
        echo "arma7 err state, $cpsmode_str, seq $cpstate_seq"
    elif [ $cpstate = "0x05" ]; then
        echo "dsp err state, $cpsmode_str, seq $cpstate_seq"
        print_dsp_assert_info
    elif [ $cpstate = "0x06" ]; then
        echo "amt mode state, $cpsmode_str, seq $cpstate_seq"
    else
        echo "unkown state $cpstate, $cpsmode_str, seq $cpstate_seq"
    fi

    echo "run time $cpsruntime"

elif [ is$channel = is"auto" ]; then
    mount -o remount,rw /amt
    env_detect
    if [ -z $lmi6_host_pid ]; then
        echo "$lmi6_host_pidname don't run, exit modem_info.sh"
        exit 1
    fi
    lmi_interface=`busybox ifconfig | busybox awk '/dmi_data_ip/ {print $1}'`
    if [ -z $lmi_interface ]; then
        echo "do not find $ip_ifc network interface"
        echo "cp may not boot ok, auto pair exit"
        exit 1
    fi
    if [ $board_type = "uav" ]; then
        sdrs_log_cmd hdvt 18
    elif [ "$option" = "master" ]; then
        sdrs_log_cmd hdvt 18 0
    elif [ "$option" = "slave" ]; then
        sdrs_log_cmd hdvt 18 1
    elif [ "$option" = "sub" ]; then
        modem_reverse
        sleep 1
        sdrs_log_cmd hdvt 18 2
    else
#default peer as master for all gnd.
#        sdrs_log_cmd hdvt 18 
        sdrs_log_cmd hdvt 18 0
    fi
    judge_pair_result
    result="fail"
    if [ $? -eq 0 ]; then
        result="success"
    else
        result="fail"
    fi
    echo $result >> /data/dji/log/pair_result.log
    if [ $result = "success" ]; then
        exit 0
    else
        echo "not connected, exit"
        modem_info.sh cps
        modem_info.sh boot
        exit 1
    fi
    mount -o remount,ro /amt
elif [ is$channel = is"reboot" ]; then
    ip link set $ip_ifc down
    sdrs_log_cmd hdvt 22
    sleep 0.3
    i=0
    result=-1
    while [ i -lt 20 ]; do
        bootready=`busybox devmem $dbg_cp_ready 8`
        if [ $bootready = "0x55" ]; then
            result=0
            ip link set $ip_ifc up
            break
        else
            i=$((i+1))
            sleep 0.3
        fi
    done
    if [ $result -eq -1 ]; then
        echo "reboot failed"
    else
        echo "reboot ok"
    fi

elif [ is$channel = is"pairid" ]; then
    pair_uav_id=`busybox devmem $uav_id 32`
    pair_gnd_id=`busybox devmem $gnd_id 32`
    echo "pair_uav_id: $pair_uav_id"
    echo "pair_gnd_id: $pair_gnd_id"

elif [ is$channel = is"reverse" ]; then
    env_detect
#    if [ $board_type = "_glass" ]; then
#        echo "glass do not support reverse!"
#    else
        ip link set $ip_ifc down
        sdrs_log_cmd hdvt 19
        sleep 0.3
        result=-1
        while [ i -lt 20 ]; do
            bootready=`busybox devmem $dbg_cp_ready 8`
            if [ $bootready = "0x55" ]; then
                result=0
                sleep 3 # sleep for a while before bringup ip
                ip link set $ip_ifc up
                break
            else
                i=$((i+1))
                sleep 0.3
            fi
        done
        if [ $result -eq -1 ]; then
            echo "reboot as reverse failed"
        else
            echo "reboot as reverse ok"
        fi
#    fi
elif [ is$channel = is"amtmode" ]; then
    env_detect
    if [ $board_type = "uav" ]; then
        process_name="dji_hdvt_uav"
        process_id=`busybox pgrep -f $process_name`
        if [ -n $process_id ]; then
            kill $process_id
        fi
        modem_info.sh reverse
    fi

elif [ is$channel = is"assert" ]; then
    busybox devmem $force_assert 8 1
    echo "force CP assert"

elif [ is$channel = is"assert_info" ]; then
    print_dsp_assert_info

else
    cat /sys/devices/platform/modem/modem_info
fi
