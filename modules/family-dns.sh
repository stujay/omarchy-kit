# A basic web filter, not full parental control. Undo: sudo rm the file below, then restart systemd-resolved.
run sudo install -Dm644 "$KIT/files/family-dns.conf" /etc/systemd/resolved.conf.d/family-dns.conf
run sudo systemctl restart systemd-resolved
say "  Check it: open https://phishing.testcategory.com (it should fail to load)"
