WiFi device MLD params vs DataElements ## Device.1 (MaxNumMLDs, bSTAMLDMaxLinks, ## APMLDMaxLinks)                       

  $ alias R="${CRAM_REMOTE_COMMAND:-}"

  $ R logger -t cram "Stop prplmesh"
  $ R "ba-cli -l X_PRPLWARE-COM_ProcessManager.PrplMesh.Enable=0" | tr -d '\n'
  0 (no-eol)

  $ R logger -t cram "Enabling DataElements VAP config..."
  $ R "sed -i 's/use_dataelements_vap_configs=0/use_dataelements_vap_configs=1/g' /opt/prplmesh/config/beerocks_controller.conf"

  $ R "ba-cli X_PRPLWARE-COM_ProcessManager.PrplMesh.ManagementMode=Multi-AP-Controller-and-Agent"  > /dev/null
  $ R "ba-cli -l X_PRPLWARE-COM_ProcessManager.PrplMesh.Enable=1" | tr -d '\n'
  1 (no-eol)

  $ R "amx_wait_for X_PRPLWARE-COM_WiFiController.Network.Device.1"

  $ sleep 15

  $ R logger -t cram "Checking beerocks process."
  $ R "ps axw" | sed -nE 's/.*(\/opt\/prplmesh\/bin.*)/\1/p' | LC_ALL=C sort
  /opt/prplmesh/bin/beerocks_agent
  /opt/prplmesh/bin/beerocks_controller
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan0
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan1
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan2
  /opt/prplmesh/bin/beerocks_vendor_message
  /opt/prplmesh/bin/ieee1905_transport

Get WiFi device-level MLD params (normalize to Param=value, sort):

  $ R "ba-cli -l Device.WiFi.MaxNumMLDs?"
  19
  
  $ R "ba-cli 'WiFi.MaxNumMLDs?' ; ba-cli 'WiFi.bSTAMLDMaxLinks?' ; ba-cli 'WiFi.APMLDMaxLinks?'" 2>&1 | grep -E 'MaxNumMLDs=|bSTAMLDMaxLinks=|APMLDMaxLinks=' | sed 's/.*\.\(MaxNumMLDs\|bSTAMLDMaxLinks\|APMLDMaxLinks\)=/\1=/' | sort
  APMLDMaxLinks=5
  MaxNumMLDs=19
  bSTAMLDMaxLinks=3

  $ wifi_mld=$(R "ba-cli -l 'Device.WiFi.MaxNumMLDs?' ; ba-cli -l 'Device.WiFi.bSTAMLDMaxLinks?' ; ba-cli -l 'Device.WiFi.APMLDMaxLinks?'" | grep -E 'MaxNumMLDs=|bSTAMLDMaxLinks=|APMLDMaxLinks=' | sed 's/.*\.\(MaxNumMLDs\|bSTAMLDMaxLinks\|APMLDMaxLinks\)=/\1=/' | sort)

Get DataElements Device.1 same params, same normalization:

  $ de_mld=$(R "ba-cli -l 'Device.WiFi.DataElements.Network.Device.1.MaxNumMLDs?' ; ba-cli -l 'Device.WiFi.DataElements.Network.Device.1.bSTAMLDMaxLinks?' ; ba-cli -l 'Device.WiFi.DataElements.Network.Device.1.APMLDMaxLinks?'" | grep -E 'MaxNumMLDs=|bSTAMLDMaxLinks=|APMLDMaxLinks=' | sed 's/.*\.\(MaxNumMLDs\|bSTAMLDMaxLinks\|APMLDMaxLinks\)=/\1=/' | sort)

  $ R "ba-cli 'Device.WiFi.DataElements.Network.Device.1.MaxNumMLDs?' ; ba-cli 'Device.WiFi.DataElements.Network.Device.1.bSTAMLDMaxLinks?' ; ba-cli 'Device.WiFi.DataElements.Network.Device.1.APMLDMaxLinks?'" | grep -E 'MaxNumMLDs=|bSTAMLDMaxLinks=|APMLDMaxLinks=' | sed 's/.*\.\(MaxNumMLDs\|bSTAMLDMaxLinks\|APMLDMaxLinks\)=/\1=/' | sort
  APMLDMaxLinks=5
  MaxNumMLDs=19
  bSTAMLDMaxLinks=3

Compare: same => OK, else MISMATCH and show both:

  $ [ "$wifi_mld" = "$de_mld" ] && echo OK || { echo MISMATCH; echo '--- WiFi'; echo "$wifi_mld"; echo '--- DataElements'; echo "$de_mld"; }
  OK

Final log:

  $ R logger -t cram "Max MLD-Link Test Completed!"
