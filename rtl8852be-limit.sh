#!/bin/sh

# This script limits RTL8852BE network card so it doesn't crash due to power issues
# Well... thats it ;-;
# According to my totally scientific testing, having one antenna is much more stable than having two, so keeping it as that

# 0 means auto, 1 means A, 2 means B, 3 means both are active
ANTENNA=1
# Power limit in dBm
POWER_LIMIT=10
# Interface
PHY=phy0

# Change power limit
LIMIT_ARG=$(echo "$POWER_LIMIT * 4" | bc)
# Wait for card for 20 seconds max
for i in $(seq 1 200);
do
	iw phy $PHY set sar_specs 0 0:$LIMIT_ARG 1:$LIMIT_ARG 2:$LIMIT_ARG 3:$LIMIT_ARG && echo Changed power limit && break
	echo Waiting for card... try $i out of 200
	sleep 0.1
done

# Change antenna configuration
# To change it, first card needs to be powered down
echo rfkill status: $(echo 1 | tee /sys/class/ieee80211/$PHY/rfkill*/soft)
sleep 1
iw phy $PHY set antenna $ANTENNA 3 && echo Changed antenna configuration
sleep 1
# Release card from the void
echo rfkill status: $(echo 0 | tee /sys/class/ieee80211/$PHY/rfkill*/soft)

# Now hopefully card works... hopefully...
