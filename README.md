# RTL8852BE-powerfix
Fix RTL8852BE being unstable due to power issues

Note that this issue doesn't affect _all_ RTL8852BE-s

## Installation
1. Copy `rtl8852be-limit.service` and `rtl8852be-limit.sh` to `/etc/systemd/system/rtl8852be-limit.service` and `/usr/local/bin/rtl8852be-limit.sh`
2. Run `systemctl daemon-reload`
3. And finally, enable and start service: `systemctl enable --now rtl8852be-limit.service`

Finally, check status of service using: `systemctl status rtl8852be-limit.service`

## Configuration
Change ANTENNA, POWER_LIMIT and PHY in `/usr/local/bin/rtl8852be-limit.sh`

By default script only enables first (A) antenna, sets 10dBm power limit, and assumes interface is on phy0

To get list of interfaces, simply run: `iw phy`

## Uninstalling
1. Disable service: `systemctl disable rtl8852be-limit.service`
2. Remove files: `rm /etc/systemd/system/rtl8852be-limit.service /usr/local/bin/rtl8852be-limit.sh`
3. Reboot
