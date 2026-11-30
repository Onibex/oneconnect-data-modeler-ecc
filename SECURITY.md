# Security policy · Política de seguridad

## Reporting a vulnerability

The Data Modeler runs inside SAP systems and moves business data out of them. Report vulnerabilities privately so they can be fixed before they are public.

**Report security problems privately, never in a public issue.**

Use GitHub private vulnerability reporting: open the **Security** tab of this repository and choose **Report a vulnerability**. The report reaches the maintainers and nobody else. When private reporting is not available to you, send the report by e-mail to support@onibex.com, with "Security" as the subject.

Include:

- the affected package and object (for example a class, function module or program);
- the SAP release (SAP_BASIS and SAP_APPL levels) where you saw it;
- how to reproduce it, and what impact you expect;
- no customer data, user names or system names.

### Scope

In scope: the ABAP code in `abap/`, and the documentation when it tells a reader to do something unsafe.

Out of scope: weaknesses in SAP standard software or in third-party components with no path through this code (report those to their owners), and problems that need a configuration the documentation warns against.

### Supported versions

All published versions are supported. Fixes are released as a new version; there is no separate patch line.

### Response

Reports are acknowledged within 5 business days. Confirmed vulnerabilities are fixed and described in an advisory, and the reporter is credited unless they prefer not to be.

---

## Cómo reportar una vulnerabilidad

El Data Modeler corre dentro de sistemas SAP y saca datos de negocio de ellos. Reporta las vulnerabilidades en privado para poder corregirlas antes de que sean públicas.

**No abras un issue público por un problema de seguridad.**

Usa el reporte privado de vulnerabilidades de GitHub: abre la pestaña **Security** de este repositorio y elige **Report a vulnerability**. El reporte llega solo a los mantenedores. Si no tienes acceso al reporte privado, envía el reporte por correo a support@onibex.com, con el asunto "Security".

Incluye:

- qué paquete y qué objeto están afectados (una clase, un módulo de funciones, un programa...);
- la versión de SAP (niveles de SAP_BASIS y SAP_APPL) donde lo viste;
- cómo reproducirlo y qué impacto esperas;
- ningún dato de clientes, nombres de usuario ni nombres de sistema.

### Alcance

Dentro del alcance: el código ABAP de `abap/`, y la documentación cuando indica al lector algo inseguro.

Fuera del alcance: debilidades del software estándar de SAP o de componentes de terceros sin un camino a través de este código (repórtalas a sus responsables), y problemas que exigen una configuración contra la que la documentación advierte.

### Versiones con soporte

Todas las versiones publicadas tienen soporte. Las correcciones salen como una versión nueva; no hay una línea de parches aparte.

### Respuesta

Cada reporte recibe un acuse de recibo en un plazo de 5 días hábiles. Las vulnerabilidades confirmadas se corrigen y se describen en un aviso, y se da crédito a quien las reportó salvo que prefiera no aparecer.
