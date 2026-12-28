FROM debian:bookworm-slim
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends libreoffice-writer fonts-liberation2 fonts-dejavu-core xvfb x11vnc openbox novnc websockify x11-utils python3 && rm -rf /var/lib/apt/lists/* && useradd -m -u 1001 learner && mkdir /work && chown learner /work && chmod 755 /work
RUN test -f /usr/share/novnc/vnc.html && rm -f /usr/share/novnc/index.html && command -v libreoffice && command -v websockify
COPY index.html /usr/share/novnc/index.html
COPY launch.sh /launch.sh
COPY starter.odt /starter.odt
RUN ln -s /work/practice.odt /usr/share/novnc/practice.odt && touch /usr/share/novnc/session.js && chown learner /usr/share/novnc/session.js
USER learner
ENV DISPLAY=:99 HOME=/home/learner LANG=C.UTF-8
WORKDIR /work
CMD ["sh","/launch.sh"]
