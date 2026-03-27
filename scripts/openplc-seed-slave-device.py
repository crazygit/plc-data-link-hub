#!/usr/bin/env python2
import cookielib
import os
import sys
import time
import urllib
import urllib2


BASE_URL = os.environ.get('OPENPLC_BASE_URL', 'http://openplc:8080')
USERNAME = os.environ.get('OPENPLC_USERNAME', 'openplc')
PASSWORD = os.environ.get('OPENPLC_PASSWORD', 'openplc')
DEVICE_NAME = os.environ.get('OPENPLC_SLAVE_DEVICE_NAME', 'modbus_default_slave')
DEVICE_IP = os.environ.get('OPENPLC_SLAVE_DEVICE_IP', '172.28.0.5')


def build_opener():
    jar = cookielib.CookieJar()
    return urllib2.build_opener(urllib2.HTTPCookieProcessor(jar))


def wait_for_login(opener, timeout_sec):
    deadline = time.time() + timeout_sec
    login_url = BASE_URL + '/login'
    while time.time() < deadline:
        try:
            response = opener.open(login_url, timeout=5)
            body = response.read()
            if 'username' in body and 'password' in body:
                return True
        except Exception:
            pass
        time.sleep(1)
    return False


def login(opener):
    payload = urllib.urlencode({
        'username': USERNAME,
        'password': PASSWORD,
    })
    request = urllib2.Request(BASE_URL + '/login', payload)
    response = opener.open(request, timeout=5)
    body = response.read()
    return ('Dashboard' in body) or ('Programs' in body) or ('logout' in body.lower())


def slave_exists(opener):
    response = opener.open(BASE_URL + '/modbus', timeout=5)
    body = response.read()
    return DEVICE_NAME in body


def create_slave(opener):
    payload = urllib.urlencode({
        'device_name': DEVICE_NAME,
        'device_protocol': 'TCP',
        'device_id': '1',
        'device_ip': DEVICE_IP,
        'device_port': '5020',
        'device_cport': '',
        'device_baud': '9600',
        'device_parity': 'None',
        'device_data': '8',
        'device_stop': '1',
        'di_start': '0',
        'di_size': '0',
        'do_start': '0',
        'do_size': '0',
        'ai_start': '0',
        'ai_size': '3',
        'aor_start': '0',
        'aor_size': '1',
        'aow_start': '0',
        'aow_size': '1',
    })
    request = urllib2.Request(BASE_URL + '/add-modbus-device', payload)
    opener.open(request, timeout=5).read()


def restart_runtime(opener):
    opener.open(BASE_URL + '/stop_plc', timeout=5).read()
    time.sleep(1)
    opener.open(BASE_URL + '/start_plc', timeout=5).read()


def main():
    opener = build_opener()
    if not wait_for_login(opener, 90):
        sys.stderr.write('OpenPLC login page did not become ready in time\n')
        return 1

    if not login(opener):
        sys.stderr.write('OpenPLC login failed\n')
        return 1

    if slave_exists(opener):
        print('OpenPLC slave device already present: %s' % DEVICE_NAME)
        return 0

    create_slave(opener)
    time.sleep(1)

    if not slave_exists(opener):
        sys.stderr.write('OpenPLC slave device seed did not appear after creation\n')
        return 1

    restart_runtime(opener)
    time.sleep(3)

    print('OpenPLC slave device created: %s' % DEVICE_NAME)
    return 0


if __name__ == '__main__':
    sys.exit(main())
