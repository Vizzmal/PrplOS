Create R alias:

  $ alias R="${CRAM_REMOTE_COMMAND:-}"
  $ . "${TESTDIR}/../scripts/ap_mld.sh"

WiFi.APMLD vs DataElements Network.Device APMLD (MLDMACAddress, BSSID, LinkID, RUID)

  $ enable_mlo_for_test
  01/opt/prplmesh/bin/beerocks_agent
  /opt/prplmesh/bin/beerocks_controller
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan0
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan1
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan2
  /opt/prplmesh/bin/beerocks_vendor_message
  /opt/prplmesh/bin/ieee1905_transport
  MLO_ENABLED

  $ create_network_ap_and_push_agent
  
  {"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{}}
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"Band2_4G":1}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"Band5GH":1}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"Band5GL":1}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"Band6G":1}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"Enable":1}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"SSID":"prplOS"}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.Security.":{"ModeEnabled":"WPA3-Personal"}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.Security.":{"SAEPassphrase":"password"}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.Security.":{"KeyPassphrase":"password"}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"MultiApMode":"Fronthaul"}}]
  
  
  [{"X_PRPLWARE-COM_WiFiController.Network.AccessPoint.1.":{"MLDUnit":7}}]
  
  OPERATIONAL (15)
  
  X_PRPLWARE-COM_WiFiController.Network.AccessPointCommit() returned
  [""]
  
  AP_COMMIT_OK

  $ verify_mldunit_set_by_agent
  0
  0
  0

  $ wifi_apmld=$(get_wifi_apmld_normalized)
  $ de_apmld=$(get_dataelements_apmld_normalized 2)

  $ [ "$wifi_apmld" = "$de_apmld" ] && echo OK || { echo MISMATCH; echo '--- WiFi.APMLD'; echo "$wifi_apmld"; echo '--- DataElements'; echo "$de_apmld"; }
  OK

  $ revert_mlo_to_defaults
  
  [{"Device.WiFi.SSID.1.":{"MLDUnit":-1}}]
  
  
  [{"Device.WiFi.SSID.3.":{"MLDUnit":1}}]
  
  
  [{"Device.WiFi.SSID.4.":{"MLDUnit":-1}}]
  
  
  [{"Device.WiFi.SSID.6.":{"MLDUnit":1}}]
  
  
  [{"Device.WiFi.SSID.7.":{"MLDUnit":-1}}]
  
  
  [{"Device.WiFi.SSID.9.":{"MLDUnit":1}}]
  
  
  [{"Device.WiFi.SSID.16.":{"MLDUnit":0}}]
  
  
  [{"Device.WiFi.SSID.17.":{"MLDUnit":1}}]
  
  
  [{"Device.WiFi.SSID.18.":{"MLDUnit":0}}]
  
  01/opt/prplmesh/bin/beerocks_agent
  /opt/prplmesh/bin/beerocks_controller
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan0
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan1
  /opt/prplmesh/bin/beerocks_fronthaul -i wlan2
  /opt/prplmesh/bin/beerocks_vendor_message
  /opt/prplmesh/bin/ieee1905_transport
  MLO_DEFAULTS_RESTORED

Final log:

  $ R logger -t cram "APMLD Test Completed!"
