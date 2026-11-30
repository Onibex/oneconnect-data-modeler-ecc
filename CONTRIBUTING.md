# Contributing · Cómo contribuir

## Contributing to the Onibex OneConnect Data Modeler for SAP ECC

This repository holds the ABAP source of the Data Modeler and its documentation. Corrections and improvements are welcome. Read this page before you open a pull request.

**This repository is source-available, not open source.** You can read, evaluate and study it, and Onibex maintains it. See [`LICENSE`](LICENSE) for the terms and [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md) for production use. Contributions are welcome on that footing.

### Before your pull request

- **Open an issue first for anything large.** Settle how the change should look before you code it. Small fixes (a typo, a broken link) can go straight to a pull request.
- **One concern per pull request.** A fix and a rename are two reviews.
- **Explain why.** The diff shows what changed. The description should say what changes for someone who uses the Data Modeler.
- **Keep customer data out.** No customer names, SAP system names, user names, hosts or transport request numbers in code, comments, examples or screenshots.

### Changing the ABAP code

The code lives in `abap/`, one abapGit package per folder:

1. `ZONIBEX_ONECONNECT`
2. `ZONIBEX_ONECONNECT_BOR_EVENT`
3. `ZONIBEX_BTE`
4. `ZONIBEX_DL`
5. `ZONIBEX_BW`

Rules:

- Keep the abapGit structure of each package as it is: the `.abapgit.xml` file and the `src/` folder. Do not rename or move files by hand.
- The code must stay valid for **SAP NetWeaver 7.40 SP08**. Do not use syntax from a later release.
- Test every code change by importing the package with abapGit into an SAP ECC system on SAP NetWeaver 7.40 SP08 or higher, and activating it. State in the pull request which release you used and what you ran.
- Respect the import order: a package may depend on the ones before it in the list above. `ZONIBEX_BW` needs objects of `ZONIBEX_DL` to activate.
- Export your change from SAP with abapGit so the files match what SAP produces. A hand-edited XML file that SAP would write differently creates noise in the next export.

### Changing the documentation

The documentation is in `docs/en/` and `docs/es/`.

- Every page exists in both languages, with the same file name and the same content. Change both in the same pull request, or say in the description that one is pending.
- Relative links must resolve. Check them before you push.
- Describe what the product does today. Release history belongs in `CHANGELOG.md`.
- The object lists in `docs/*/06-object-list/` are generated from the code. Do not edit them by hand; say in an issue if one is out of date.
- A documentation error is a bug. Reporting it with a **Documentation** issue is a contribution.

### Commits and branches

- Branch from `main`. Use a short name that says what the branch is for, such as `fix/log-message-text` or `docs/es-installation`.
- Write the commit subject in the imperative and keep it under about 70 characters. Use the body for the reason.
- Prefer a [Conventional Commits](https://www.conventionalcommits.org/) prefix (`fix:`, `feat:`, `docs:`, `chore:`).
- Do not commit `.zip` files. The repository stores the unpacked abapGit files only.
- Add a line under `[Unreleased]` in [`CHANGELOG.md`](CHANGELOG.md) when the change is visible to users.

### What CI checks

Four jobs run on every pull request and on every push to `main`:

| Job | Workflow | What it does |
|---|---|---|
| ABAP syntax (abaplint, ABAP 7.40) | `.github/workflows/ci.yml` | Parses every ABAP source in `abap/` with `.github/abaplint.json` (`v740sp08`) and fails on a `BREAK` or `BREAK-POINT` statement outside the files listed in that configuration. It checks the grammar, not types or activation. The final check is always the activation in an SAP system. |
| Documentation (links, English/Spanish parity) | `.github/workflows/ci.yml` | Runs `python scripts/docs_check.py`. It fails on a broken relative link or anchor, and on an English page whose Spanish page is missing or has a different number of headings, table rows, links, code blocks or technical names. |
| License headers and content | `.github/workflows/license.yml` | Runs `python scripts/license_headers.py --check`, which fails if a source file is missing the Onibex license header (the third-party code listed in [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md) is excluded and must not carry it); `python scripts/xml_provenance.py`, which fails on SAP documentation, on translations in languages other than English and Spanish, on an original language other than English or Spanish, or on German text in the text fields of the XML files; and `python scripts/content_check.py`, which fails on IP addresses, user names or system IDs fixed in the code, transport request numbers, e-mail addresses outside onibex.com and internal URLs. |
| Secret scanning | `.github/workflows/license.yml` | Scans the pull request diff, and the full history on `main`, with gitleaks and `.gitleaks.toml`. |

A green run does not replace the import test in SAP.

### Security

Vulnerabilities are not reported in public issues: follow [`SECURITY.md`](SECURITY.md).

### The terms

By submitting a contribution you confirm that it is yours to give, and you grant Onibex, LLC permission to include it in this repository and distribute it under the terms of [`LICENSE`](LICENSE).

What you build *around* the Data Modeler is yours. The license covers this repository's own material, not what you write against it.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.

---

## Cómo contribuir al Onibex OneConnect Data Modeler for SAP ECC

Este repositorio contiene el código ABAP del Data Modeler y su documentación. Las correcciones y mejoras son bienvenidas. Lee esta página antes de abrir un pull request.

**Este repositorio es source-available (código fuente disponible), no código abierto.** Puedes leerlo, evaluarlo y estudiarlo, y Onibex lo mantiene. Lee [`LICENSE`](LICENSE) (en inglés) para los términos y [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md) para el uso en producción. Las contribuciones son bienvenidas en esas condiciones.

### Antes de tu pull request

- **Abre primero un issue si el cambio es grande.** Acordad la forma del cambio antes de escribirlo. Las correcciones pequeñas (una errata, un enlace roto) pueden ir directo a un pull request.
- **Un tema por pull request.** Una corrección y un renombrado son dos revisiones.
- **Explica el porqué.** El diff muestra qué cambió. La descripción debe decir qué cambia para quien usa el Data Modeler.
- **Sin datos de clientes.** Nada de nombres de clientes, de sistemas SAP, de usuarios, hosts ni números de orden de transporte en el código, los comentarios, los ejemplos o las capturas.

### Cambios en el código ABAP

El código está en `abap/`, un paquete abapGit por carpeta:

1. `ZONIBEX_ONECONNECT`
2. `ZONIBEX_ONECONNECT_BOR_EVENT`
3. `ZONIBEX_BTE`
4. `ZONIBEX_DL`
5. `ZONIBEX_BW`

Reglas:

- Mantén la estructura abapGit de cada paquete tal como está: el archivo `.abapgit.xml` y la carpeta `src/`. No renombres ni muevas archivos a mano.
- El código debe seguir siendo válido para **SAP NetWeaver 7.40 SP08**. No uses sintaxis de una versión posterior.
- Prueba cada cambio de código importando el paquete con abapGit en un SAP ECC con SAP NetWeaver 7.40 SP08 o superior, y activándolo. Indica en el pull request qué versión usaste y qué ejecutaste.
- Respeta el orden de importación: un paquete puede depender de los que lo preceden en la lista anterior. `ZONIBEX_BW` necesita objetos de `ZONIBEX_DL` para activarse.
- Exporta tu cambio desde SAP con abapGit para que los archivos coincidan con lo que genera SAP. Un XML editado a mano que SAP escribiría distinto mete ruido en la siguiente exportación.

### Cambios en la documentación

La documentación está en `docs/en/` y `docs/es/`.

- Cada página existe en los dos idiomas, con el mismo nombre de archivo y el mismo contenido. Cambia ambas en el mismo pull request, o indica en la descripción que una queda pendiente.
- Los enlaces relativos deben resolver. Compruébalos antes de subir el cambio.
- Describe lo que el producto hace hoy. El historial de versiones va en [`CHANGELOG.md`](CHANGELOG.md).
- Las listas de objetos de `docs/*/06-object-list/` se generan a partir del código. No las edites a mano; si alguna está desactualizada, avísalo en un issue.
- Un error en la documentación es un bug. Reportarlo con un issue de **Documentation** es una contribución.

### Commits y ramas

- Crea la rama desde `main`. Usa un nombre corto que diga para qué es, como `fix/log-message-text` o `docs/es-installation`.
- Escribe el asunto del commit en imperativo, de unos 70 caracteres como máximo. Usa el cuerpo para el motivo.
- Conviene usar un prefijo de [Conventional Commits](https://www.conventionalcommits.org/) (`fix:`, `feat:`, `docs:`, `chore:`).
- No subas archivos `.zip`. El repositorio guarda solo los archivos abapGit descomprimidos.
- Añade una línea en `[Unreleased]` de [`CHANGELOG.md`](CHANGELOG.md) cuando el cambio sea visible para los usuarios.

### Qué revisa la CI

Cuatro jobs corren en cada pull request y en cada push a `main`:

| Job | Workflow | Qué hace |
|---|---|---|
| ABAP syntax (abaplint, ABAP 7.40) | `.github/workflows/ci.yml` | Analiza todo el código ABAP de `abap/` con `.github/abaplint.json` (`v740sp08`) y falla con una sentencia `BREAK` o `BREAK-POINT` fuera de los archivos listados en esa configuración. Revisa la gramática, no los tipos ni la activación. La verificación final es siempre la activación en un sistema SAP. |
| Documentation (links, English/Spanish parity) | `.github/workflows/ci.yml` | Corre `python scripts/docs_check.py`. Falla con un enlace relativo o un ancla rotos, y con una página en inglés cuya página en español falta o tiene otra cantidad de títulos, filas de tabla, enlaces, bloques de código o nombres técnicos. |
| License headers and content | `.github/workflows/license.yml` | Corre `python scripts/license_headers.py --check`, que falla si a un archivo fuente le falta la cabecera de licencia de Onibex (el código de terceros listado en [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md) queda excluido y no debe llevarla); `python scripts/xml_provenance.py`, que falla con documentación de SAP, con traducciones en idiomas distintos del inglés y el español, con un idioma original distinto del inglés o el español, o con texto en alemán en los campos de texto de los XML; y `python scripts/content_check.py`, que falla con direcciones IP, usuarios o ID de sistema fijos en el código, números de orden de transporte, direcciones de correo fuera de onibex.com y URL internas. |
| Secret scanning | `.github/workflows/license.yml` | Escanea el diff del pull request, y todo el historial en `main`, con gitleaks y `.gitleaks.toml`. |

Una ejecución en verde no reemplaza la prueba de importación en SAP.

### Seguridad

No abras un issue público para una vulnerabilidad. Lee [`SECURITY.md`](SECURITY.md).

### Los términos

Al enviar una contribución confirmas que puedes aportarla y concedes a Onibex, LLC permiso para incluirla en este repositorio y distribuirla bajo los términos de [`LICENSE`](LICENSE).

Lo que construyas *alrededor* del Data Modeler es tuyo. La licencia cubre el material propio de este repositorio, no lo que escribas para usarlo.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
