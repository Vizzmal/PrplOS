WiFi.Radio.*.Capabilities same as DataElements Device.1.Radio.*.Capabilities

  $ alias R="${CRAM_REMOTE_COMMAND:-}"

Check Controller, Agent,FrontHaul process are Running:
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

#########################################
#         WiFi.Radio.1                  #
#########################################

Get WiFi.Radio.1 capabilities (AP + STA), keep only *Support=, normalize and sort:

  $ wifi_out=$(R "ba-cli 'WiFi.Radio.1.Capabilities.WiFi7APRole.?' ; ba-cli 'WiFi.Radio.1.Capabilities.WiFi7STARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort)

  $ R "ba-cli 'WiFi.Radio.1.Capabilities.WiFi7APRole.?' ; ba-cli 'WiFi.Radio.1.Capabilities.WiFi7STARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort
  EMLMRSupport=0
  EMLMRSupport=0
  EMLSRSupport=1
  EMLSRSupport=1
  NSTRSupport=0
  NSTRSupport=1
  STRSupport=0
  STRSupport=1
 
Get DataElements Device.1.Radio.1 capabilities (AP + bSTA), same normalization:

  $ de_out=$(R "ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.1.Capabilities.WiFi7APRole.?' ; ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.1.Capabilities.WiFi7bSTARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort)

  $ R "ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.1.Capabilities.WiFi7APRole.?' ; ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.1.Capabilities.WiFi7bSTARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort
  EMLMRSupport=0
  EMLMRSupport=0
  EMLSRSupport=1
  EMLSRSupport=1
  NSTRSupport=0
  NSTRSupport=1
  STRSupport=0
  STRSupport=1

Compare: same values => OK, else MISMATCH and show both:

  $ [ "$wifi_out" = "$de_out" ] && echo OK || { echo MISMATCH; echo '--- WiFi.Radio.1'; echo "$wifi_out"; echo '--- DataElements'; echo "$de_out"; }
  OK

#########################################
#         WiFi.Radio.2                  #
#########################################

Get WiFi.Radio.2 capabilities (AP + STA), keep only *Support=, normalize and sort:

  $ wifi_out=$(R "ba-cli 'WiFi.Radio.2.Capabilities.WiFi7APRole.?' ; ba-cli 'WiFi.Radio.2.Capabilities.WiFi7STARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort)

Get DataElements Device.1.Radio.2 capabilities (AP + bSTA), same normalization:

  $ de_out=$(R "ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.2.Capabilities.WiFi7APRole.?' ; ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.2.Capabilities.WiFi7bSTARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort)

Compare: same values => OK, else MISMATCH and show both:

  $ [ "$wifi_out" = "$de_out" ] && echo OK || { echo MISMATCH; echo '--- WiFi.Radio.2'; echo "$wifi_out"; echo '--- DataElements'; echo "$de_out"; }
  OK

#########################################
#         WiFi.Radio.3                  #
#########################################

Get WiFi.Radio.3 capabilities (AP + STA), keep only *Support=, normalize and sort:

  $ wifi_out=$(R "ba-cli 'WiFi.Radio.3.Capabilities.WiFi7APRole.?' ; ba-cli 'WiFi.Radio.3.Capabilities.WiFi7STARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort)

Get DataElements Device.1.Radio.3 capabilities (AP + bSTA), same normalization:

  $ de_out=$(R "ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.3.Capabilities.WiFi7APRole.?' ; ba-cli 'Device.WiFi.DataElements.Network.Device.1.Radio.3.Capabilities.WiFi7bSTARole.?'" | grep -E 'Support=' | sed 's/.*\.\(EMLMRSupport\|EMLSRSupport\|NSTRSupport\|STRSupport\)=/\1=/' | sort)

Compare: same values => OK, else MISMATCH and show both:

  $ [ "$wifi_out" = "$de_out" ] && echo OK || { echo MISMATCH; echo '--- WiFi.Radio.3'; echo "$wifi_out"; echo '--- DataElements'; echo "$de_out"; }
  OK

Final log:

  $ R logger -t cram "Radio Capability Test Completed!"
