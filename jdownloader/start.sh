#!/bin/sh

# Pre-configure MyJDownloader credentials if provided via environment variables
if [ -n "$MYJD_EMAIL" ] && [ -n "$MYJD_PASSWORD" ]; then
    mkdir -p /opt/jdownloader/cfg
    cat <<EOF > /opt/jdownloader/cfg/org.jdownloader.api.myjdownloader.MyJDownloaderSettings.json
{
  "email" : "$MYJD_EMAIL",
  "password" : "$MYJD_PASSWORD",
  "autoconnectenabledv2" : true
}
EOF
fi

# Run JDownloader 2 in headless mode
exec java -Djava.awt.headless=true -jar /opt/jdownloader/JDownloader.jar