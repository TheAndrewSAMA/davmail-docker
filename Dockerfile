FROM eclipse-temurin:21-jre-alpine

ARG DAVMAIL_DIR
ARG DAVMAIL_VERSION

RUN apk add --no-cache \
        ca-certificates \
        curl \
        tzdata \
        unzip

RUN mkdir -p /opt/davmail /tmp/davmail /config \
    && curl -fSL "https://sourceforge.net/projects/davmail/files/davmail/${DAVMAIL_DIR}/davmail-${DAVMAIL_VERSION}.zip/download" \
        -o /tmp/davmail.zip \
    && unzip -q /tmp/davmail.zip -d /tmp/davmail \
    && if [ -f /tmp/davmail/davmail.jar ]; then \
           mv /tmp/davmail/* /opt/davmail/; \
       else \
           mv /tmp/davmail/*/* /opt/davmail/; \
       fi \
    && rm -rf /tmp/davmail /tmp/davmail.zip

WORKDIR /opt/davmail
VOLUME ["/config"]

# Porte standard DavMail: SMTP, CalDAV, POP, IMAP, LDAP
EXPOSE 1025 1080 1110 1143 1389

ENTRYPOINT [ \
    "java", \
    "-Djava.awt.headless=true", \
    "-cp", "/opt/davmail/davmail.jar:/opt/davmail/lib/*", \
    "davmail.DavGateway" \
]
CMD ["/config/davmail.properties"]
