Al cierre del Sprint 2, el entorno dev de Render se convierte en el entorno de producción. Los seis web services y la instancia PostgreSQL pasan al entorno Production del proyecto SGT, pierden el sufijo -dev en su nombre y se despliegan desde la rama main de cada repositorio, que antes integra develop. Los Blueprints se desconectan para que una sincronización no vuelva a crear los servicios -dev ni restaure sus valores.

Los dominios de las aplicaciones web se registran como registros CNAME en Namecheap: app.sgt.soulware.lat apunta al BFF de SGT y poi.sgt.soulware.lat al BFF de POI.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/06-dns-dominios.png" alt="Registros CNAME de soulware.lat hacia los BFF de SGT y POI." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Registros CNAME de soulware.lat hacia los BFF de SGT y POI.</p>
</div>

En Render, el dominio poi.sgt.soulware.lat se agrega como dominio personalizado del servicio poi-bff, ya dentro del entorno Production.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/07-poi-bff-dominio.png" alt="Dominio personalizado poi.sgt.soulware.lat en el servicio poi-bff." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Dominio personalizado poi.sgt.soulware.lat en el servicio poi-bff.</p>
</div>

Cada cambio se aplica con scripts numerados que llaman a la API de Render y registran cada comando con su salida, sin mostrar claves ni secretos: integración de develop en main, desconexión de los Blueprints, nuevos secretos de cliente y un nuevo par de claves de firma para Staff, traslado y renombrado de los servicios con sus variables de producción, despliegue desde main y carga de los datos. Los registros de Staff pasan al entorno prod con identificadores sin -dev, por lo que la pantalla de inicio de sesión y el hub ya no muestran el entorno.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/08-migracion-produccion.png" alt="Scripts de la migración a producción y registro de su ejecución." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Scripts de la migración a producción y registro de su ejecución.</p>
</div>
