#!/bin/bash
# Rob 2026-12-17

# Speedtest upload Google Lens 
# This gives us a crude upload speed test for finding an upload bottleneck 
# lens.google.com is not a server designed for doing speedtests but does give a rough realworld speed  
# does not require extra tools to be installed, just dd and curl
# Best not to spam google for this, but for a once off they may not care enough to create a WAF rule.


# 5MB is better on faster connections, 1MB is better on slower connections (seconds are too corse?)
dd if=/dev/zero of=/tmp/speedtest.bin bs=1M count=1

# upload file to Google lens, not a speed test server ;) but does give us a crude result for testing
curl -4 --connect-timeout 5 --max-time 20 -H 'Expect:' -T /tmp/speedtest.bin -o /dev/null -w '\nHTTP: %{http_code}\nUploaded: %{size_upload} bytes\nSpeed: %{speed_upload} bytes/sec\nTime: %{time_total}s\n' https://lens.google.com/v3/upload

# clean up our temp test file
rm /tmp/speedtest.bin