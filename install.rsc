# MikroTik hAP ax3 / RouterOS 7.25.3
# ZAPRET2 for LAN 192.168.88.0/24

:global LANIFACE "bridge"
:global LANSUBNET "192.168.88.0/24"
:global CONTAINERNAME "mihomo-proxy-ros:latest"
:global USBDIR "usb1"
:global DATADIR "usb1/MPRTestFiles"
:global BASEURL "https://raw.githubusercontent.com/4ebyrek69/mikrotik-zapret2-installer/main"

:if ([/system/resource/get architecture-name] != "arm64") do={
    :error "This installer is intended for ARM64 hAP ax3"
}

:if ([/disk/print count-only where where-mounted and parent=""] = 0) do={
    :log warning "No USB disk detected; container data cannot be stored"
}

/file/mkdir ($USBDIR . "/MPRTestFiles")
/file/mkdir ($USBDIR . "/MPRTestFiles/lua")
/file/mkdir ($USBDIR . "/MPRTestFiles/bin")

/tool/fetch url=($BASEURL . "/lua/blobs.lua") dst-path=($DATADIR . "/lua/blobs.lua") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/lua/zapret-antidpi.lua") dst-path=($DATADIR . "/lua/zapret-antidpi.lua") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/lua/zapret-lib.lua") dst-path=($DATADIR . "/lua/zapret-lib.lua") mode=https check-certificate=yes

/tool/fetch url=($BASEURL . "/bin/ACTIVE_DISCORD_UDP.bin") dst-path=($DATADIR . "/bin/ACTIVE_DISCORD_UDP.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/ACTIVE_GAME_UDP.bin") dst-path=($DATADIR . "/bin/ACTIVE_GAME_UDP.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_4pda_to.bin") dst-path=($DATADIR . "/bin/quic_initial_4pda_to.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_5ka_ru.bin") dst-path=($DATADIR . "/bin/quic_initial_5ka_ru.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_lemana_pro.bin") dst-path=($DATADIR . "/bin/quic_initial_lemana_pro.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_rutube_ru.bin") dst-path=($DATADIR . "/bin/quic_initial_rutube_ru.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_steam_chat_com.bin") dst-path=($DATADIR . "/bin/quic_initial_steam_chat_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_steamcommunity_com.bin") dst-path=($DATADIR . "/bin/quic_initial_steamcommunity_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_steamstatic_com.bin") dst-path=($DATADIR . "/bin/quic_initial_steamstatic_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_tencent_com.bin") dst-path=($DATADIR . "/bin/quic_initial_tencent_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_www_google_com.bin") dst-path=($DATADIR . "/bin/quic_initial_www_google_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_www_google_com_2.bin") dst-path=($DATADIR . "/bin/quic_initial_www_google_com_2.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/quic_initial_www_google_com_3.bin") dst-path=($DATADIR . "/bin/quic_initial_www_google_com_3.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/stun.bin") dst-path=($DATADIR . "/bin/stun.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/stun2.bin") dst-path=($DATADIR . "/bin/stun2.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_4pda_to.bin") dst-path=($DATADIR . "/bin/tls_clienthello_4pda_to.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_5ka_ru.bin") dst-path=($DATADIR . "/bin/tls_clienthello_5ka_ru.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_awswaf_com.bin") dst-path=($DATADIR . "/bin/tls_clienthello_awswaf_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_max_ru.bin") dst-path=($DATADIR . "/bin/tls_clienthello_max_ru.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_sochi_park.bin") dst-path=($DATADIR . "/bin/tls_clienthello_sochi_park.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_steam_chat_com.bin") dst-path=($DATADIR . "/bin/tls_clienthello_steam_chat_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_steamstatic_com.bin") dst-path=($DATADIR . "/bin/tls_clienthello_steamstatic_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_teamspeak_com.bin") dst-path=($DATADIR . "/bin/tls_clienthello_teamspeak_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_www_google_com.bin") dst-path=($DATADIR . "/bin/tls_clienthello_www_google_com.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_www_google_com_2.bin") dst-path=($DATADIR . "/bin/tls_clienthello_www_google_com_2.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_www_google_com_3.bin") dst-path=($DATADIR . "/bin/tls_clienthello_www_google_com_3.bin") mode=https check-certificate=yes
/tool/fetch url=($BASEURL . "/bin/tls_clienthello_www_sferum_ru.bin") dst-path=($DATADIR . "/bin/tls_clienthello_www_sferum_ru.bin") mode=https check-certificate=yes

/container/stop [find where name=$CONTAINERNAME]
/container/remove [find where name=$CONTAINERNAME]
/container/mounts/remove [find where name~"MPRTest"]
/container/envs/remove [find where list="MPRtest"]
/interface/veth/remove [find where name="MPRtest"]
/ip/address/remove [find where comment="MPRtest container host"]
/ip/route/remove [find where comment="MPR phone test" and routing-table="MPR_phone"]
/routing/table/remove [find where name="MPR_phone"]
/ip/firewall/address-list/remove [find where list="MPR_LOCAL"]
/ip/firewall/mangle/remove [find where comment~"MPR all LAN"]

/container/mounts/add name=MPRTestLua src=usb1/MPRTestFiles/lua dst=/opt/zapret2/lua
/container/mounts/add name=MPRTestBin src=usb1/MPRTestFiles/bin dst=/opt/zapret2/bin

/interface/veth/add name=MPRtest address=192.168.255.2/30 gateway=192.168.255.1
/ip/address/add address=192.168.255.1/30 interface=MPRtest comment="MPRtest container host"
/routing/table/add name=MPR_phone fib
/ip/route/add dst-address=0.0.0.0/0 gateway=192.168.255.2 routing-table=MPR_phone comment="MPR phone test"

/ip/firewall/address-list/add list=MPR_LOCAL address=10.0.0.0/8
/ip/firewall/address-list/add list=MPR_LOCAL address=172.16.0.0/12
/ip/firewall/address-list/add list=MPR_LOCAL address=192.168.0.0/16

/ip/firewall/mangle/add chain=prerouting in-interface=$LANIFACE dst-address-type=!local dst-address-list=!MPR_LOCAL connection-state=new connection-mark=no-mark action=mark-connection new-connection-mark=MPR_phone passthrough=yes comment="MPR all LAN connection"
/ip/firewall/mangle/add chain=prerouting in-interface=$LANIFACE connection-mark=MPR_phone action=mark-routing new-routing-mark=MPR_phone passthrough=no comment="MPR all LAN route"

/container/envs/add list=MPRtest key=BYEDPI_CMD value="--tlsrec 41+s --udp-fake 1 --oob 1 --auto=torst,redirect,ssl_err --fake -1"
/container/envs/add list=MPRtest key=DISCORD_GEOIP value="discord"
/container/envs/add list=MPRtest key=DISCORD_GEOSITE value="discord"
/container/envs/add list=MPRtest key=DISCORD_SRCIPCIDR value=$LANSUBNET
/container/envs/add list=MPRtest key=DISCORD_USE value="ZAPRET2_1"
/container/envs/add list=MPRtest key=DNS_MODE value="redir-host"
/container/envs/add list=MPRtest key=EXEDIR value="/opt/zapret2"
/container/envs/add list=MPRtest key=GROUP value="discord,youtube"
/container/envs/add list=MPRtest key=TPROXY value="true"
/container/envs/add list=MPRtest key=YOUTUBE_GEOSITE value="youtube"
/container/envs/add list=MPRtest key=YOUTUBE_SRCIPCIDR value=$LANSUBNET
/container/envs/add list=MPRtest key=YOUTUBE_USE value="ZAPRET2_1"
/container/envs/add list=MPRtest key=ZAPRET2_CMD1 value="--lua-init=@/opt/zapret2/lua/blobs.lua --filter-udp=443 --filter-l7=quic --hostlist=/zapret-lists/list-google.txt --payload=quic_initial --lua-desync=fake:blob=quic_google:repeats=6 --new --filter-udp=19294-19344,50000-50100 --filter-l7=discord,stun --out-range=-d4 --payload=discord_ip_discovery,stun --lua-desync=fake:blob=ACTIVE_DISCORD:repeats=6 --new --filter-tcp=443,2053,2083,2087,2096,8443 --filter-l7=tls --hostlist-domains=discord.media --out-range=-d10 --payload=tls_client_hello --lua-desync=multisplit:pos=1:seqovl=681:seqovl_pattern=tls_google --new --filter-tcp=443 --filter-l7=tls --hostlist=/zapret-lists/list-google.txt --out-range=-d10 --payload=tls_client_hello --lua-desync=fake:blob=fake_default_tls:tcp_md5:tcp_seq=-10000 --lua-desync=multidisorder:pos=1,midsld --new --filter-tcp=80,443 --filter-l7=http,tls --hostlist=/zapret-lists/list-general.txt --hostlist-exclude=/zapret-lists/list-exclude.txt --out-range=-d10 --payload=tls_client_hello --lua-desync=multisplit:pos=1:seqovl=568:seqovl_pattern=tls_4pda"

/container/add name=$CONTAINERNAME remote-image="ghcr.io/medium1992/mihomo-proxy-ros:latest" interface=MPRtest envlist=MPRtest mounts=MPRTestLua,MPRTestBin root-dir=usb1/mprtest-image-root-1 logging=yes start-on-boot=yes check-certificate=yes
/container/start [find where name=$CONTAINERNAME]

:log info "MPR Test installer completed"
