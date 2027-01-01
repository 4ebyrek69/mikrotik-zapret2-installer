# MikroTik hAP ax³ — Zapret2 installer

Public installer data for Discord and YouTube on RouterOS 7.25.3 ARM64 hAP ax³.

## Install

1. Ensure `container` is enabled in `System > Device Mode`.
2. Insert a USB disk and format it if necessary.
3. Upload `install.rsc` to the router Files.
4. Run in terminal:

```routeros
/import file-name=install.rsc
```

5. Check:

```routeros
/container/print
/ip/route/print where routing-table=MPR_phone
/ip/firewall/mangle/print stats where comment~"MPR all LAN"
```

The script is intended for LAN `192.168.88.0/24` behind `bridge`. Review the addresses and names before running it on a different network.

## Rollback

Remove all objects marked `MPR all LAN`, or restore a RouterOS backup. The container can be stopped with:

```routeros
/container/stop [find where name="mihomo-proxy-ros:latest"]
```

Do not publish UI passwords, RouterOS backups, private keys, or personal information.
