#!/system/bin/sh

#get board id test
tmp_file="/tmp/modem_hw_ver.tmp"
dji_mb_ctrl -S test -R diag -g 14 -t 0 -s 9 -c 0x2c 544D190500000000 > $tmp_file
rsp_data=$(tail -n 2 $tmp_file)
id_0=$(echo $rsp_data | busybox awk '{print $9}')
id_1=$(echo $rsp_data | busybox awk '{print $10}')
id_2=$(echo $rsp_data | busybox awk '{print $11}')
id_3=$(echo $rsp_data | busybox awk '{print $12}')
id_0_dec=$((16#$id_0))
id_1_dec=$((16#$id_1))
id_2_dec=$((16#$id_2))
id_3_dec=$((16#$id_3))
hw_id=$(($(( $id_3_dec * 256 )) + $id_2_dec))
hw_id_m_s=$((hw_id & 3))
hw_id_pcb=$((($((hw_id >> 2))) & 15))
hw_id_type=$((($((hw_id >> 6))) & 7))
hw_omc=$(($hw_id_m_s + $((hw_id_pcb << 1)) + $((hw_id_type << 5))))
omc_vins_0=$((hw_omc % 14))
omc_vins_1=$((hw_omc / 14))

if [ $omc_vins_1 -gt 13 ]; then
    echo "S2 OMC hardware version test fail"
    busybox printf "S2_HW_VER read, hw id: %d %x %x %x %d %d %d\n" $hw_id $hw_id_m_s $hw_id_pcb $hw_id_type $hw_omc $omc_vins_0 $omc_vins_1
    exit 1
fi

busybox printf "V%d\n" $((hw_id_pcb + 1))

exit 0