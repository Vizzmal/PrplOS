Create R alias:

  $ alias R="${CRAM_REMOTE_COMMAND:-}"

Install minidlna if not already present:

  $ sudo sed -i 's|http://deb.debian.org/debian|http://archive.debian.org/debian|g' /etc/apt/sources.list 2>/dev/null
  $ sudo sed -i 's|http://deb.debian.org/debian-security|http://archive.debian.org/debian-security|g' /etc/apt/sources.list 2>/dev/null
  $ which minidlnad >/dev/null 2>&1 || (sudo apt-get update >/dev/null 2>&1 && sudo apt-get install -y minidlna >/dev/null 2>&1)

Test 1: Service Advertisement (start minidlna):

Create minidlna configuration:

  $ mkdir -p /tmp/minidlna-test/media
  $ cat > /tmp/minidlna-test/minidlna.conf << EOF
  > port=8200
  > network_interface=$TESTBED_LAN_INTERFACE
  > friendly_name=CramTestUPnPDevice
  > serial=12345678
  > model_number=1
  > media_dir=/tmp/minidlna-test/media
  > db_dir=/tmp/minidlna-test/db
  > log_dir=/tmp/minidlna-test/log
  > inotify=no
  > enable_tivo=no
  > strict_dlna=no
  > notify_interval=5
  > max_connections=1
  > EOF

Start minidlna:

  $ minidlnad -f /tmp/minidlna-test/minidlna.conf -P /tmp/minidlna-test/minidlna.pid >/dev/null 2>&1 &
  $ sleep 5

Verify minidlna is running (check if process exists):

  $ test -f /tmp/minidlna-test/minidlna.pid && kill -0 $(cat /tmp/minidlna-test/minidlna.pid) 2>/dev/null && echo "minidlna running"
  minidlna running

Verify device entry appears in TR-181 datamodel:

  $ R 'ba-cli "Device.UPnP.Description.DeviceInstance.[FriendlyName==\"CramTestUPnPDevice\"].?"' | grep -v '>' | head -1
  Device.UPnP.Description.DeviceInstance.[0-9]+.* (re)

Verify service entry appears in TR-181 datamodel:

  $ R 'ba-cli "Device.UPnP.Description.ServiceInstance.?"' | grep -v '>' | grep -i 'ContentDirectory\|ConnectionManager' | head -1
  Device.UPnP.Description.ServiceInstance.[0-9]+.*(ContentDirectory|ConnectionManager).* (re)

Verify device entry appears in gmap datamodel:

  $ R 'ba-cli "Devices.Device.[FriendlyName==\"CramTestUPnPDevice\"].?"' | grep -v '>' | head -1
  Devices.Device.[0-9]+.* (re)

Verify service entry appears in gmap datamodel:

  $ R 'ba-cli "Devices.Device.?"' | grep -v '>' | grep 'ContentDirectory\|ConnectionManager' | head -1
  Devices.Device.[0-9]+.Service.[0-9]+.*(ContentDirectory|ConnectionManager).* (re)

Test 2: Explicit Departure (Stop minidlna):

  $ kill $(cat /tmp/minidlna-test/minidlna.pid 2>/dev/null) 2>/dev/null

Wait for beybey to propagate (based on SSDP TTL):

  $ sleep 35

Verify entries are desactivated from gmap datamodel:

  $ R 'ba-cli "Devices.Device.[FriendlyName==\"CramTestUPnPDevice\"].Active?"' | grep -v '>' | head -1
  Devices.Device.[0-9]+.Active=0 (re)

Cleanup:

  $ rm -rf /tmp/minidlna-test
