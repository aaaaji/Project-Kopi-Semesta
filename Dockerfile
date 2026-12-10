
FROM odoo:19.0

USER root

# Pasang lxml pengganti untuk mengatasi SIGBUS
# pada lxml bawaan image Odoo.
RUN python3 -m pip install \
    --no-cache-dir \
    --only-binary=:all: \
    --target=/opt/odoo-overrides \
    lxml==6.1.3

# Prioritaskan library pengganti.
ENV PYTHONPATH=/opt/odoo-overrides

# Jalankan Odoo sebagai pengguna non-root.
USER odoo
