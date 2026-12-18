# Wallet Watch: Preguntas frecuentes

## Lo básico

### ¿Qué es Wallet Watch?
Wallet Watch es un panel privado de gastos. Importas tus extractos bancarios y te muestra a dónde va tu dinero: gastos por categoría, mes a mes y semana a semana, frente a tus ingresos. También puedes seguir presupuestos y metas de ahorro.

### ¿Necesito una cuenta o una suscripción?
No. No hay registro, ni cuenta, ni suscripción. Wallet Watch es gratis y funciona por completo en tu teléfono.

### ¿Se conecta a mi banco?
No. Wallet Watch nunca se conecta a tu banco ni a ningún otro sitio. Tú mismo descargas los extractos de tu banco y eliges cuáles importar.

### ¿En qué teléfonos funciona?
En Android 11 o posterior. Se instala con el archivo APK de la página de versiones del proyecto en GitHub, y las versiones nuevas se instalan como actualizaciones sin perder tus datos.

### ¿Qué muestran los datos de ejemplo?
Hasta que importas tus propios extractos, el panel muestra cifras inventadas para que veas cómo funciona todo. Una etiqueta de «Datos de ejemplo» junto al título de cada sección te lo recuerda. Al importar tus propios extractos, los datos de ejemplo se sustituyen.

---

## Importar tus extractos

### ¿Qué archivos puedo importar?
- **Extractos bancarios en PDF**, también los protegidos con contraseña.
- **Archivos CSV** descargados de tu banco.
- **Archivos de Excel** (.xlsx) descargados de tu banco. Un archivo .xls antiguo hay que guardarlo antes como .xlsx o CSV.
- **Archivos OFX, QFX y QBO**, la descarga que muchos bancos ofrecen para Quicken, QuickBooks o Microsoft Money. Las fechas, los importes y el dinero que entra o sale se leen exactamente de estos archivos.
- **Archivos QIF**, el formato antiguo de Quicken que muchos bancos aún ofrecen.

Puedes elegir hasta 12 archivos a la vez. Cada archivo puede ocupar hasta 20 MB.

### ¿Cómo importo?
Toca **Importar** arriba en el panel y elige tus archivos. En un ordenador también puedes soltar los archivos en cualquier parte de la página. Con datos CSV, OFX o QIF también puedes pegar el contenido del archivo en el cuadro de **Usa tus propios datos** y tocar **Cargar datos pegados**.

### ¿Puedo revisar lo que se importa antes de guardarlo?
Sí. Cada importación abre una pantalla de revisión con los movimientos encontrados, y no se guarda nada hasta que confirmas. En esa pantalla puedes:
- desmarcar cualquier movimiento que no quieras;
- corregir una categoría mal adivinada;
- elegir a qué cuenta van los movimientos;
- elegir **Añadir a mis datos** o **Sustituir mis datos**.

### ¿Qué pasa con un PDF protegido con contraseña?
Wallet Watch te pide la contraseña. Elige **Abrir** para leer el archivo, u **Omitir este archivo** para dejarlo fuera y seguir con los demás. La contraseña solo se usa para abrir el archivo. Nunca se guarda.

### ¿Puedo detener una importación a medias?
Sí. Cierra la ventana «Leyendo los extractos» o usa el gesto Atrás del teléfono. La lectura se detiene al momento y no se guarda nada de esa importación.

### ¿Y si importo el mismo extracto dos veces?
Wallet Watch reconoce los movimientos que ya están en tus datos, incluso los que has renombrado. Aparecen marcados en la pantalla de revisión y sin seleccionar, así que nada se añade dos veces.

### ¿Por qué no puede leer algunos PDF?
Los extractos escaneados, que son imágenes de páginas, no tienen texto que Wallet Watch pueda leer. Descarga el extracto de tu banco en PDF, CSV, Excel, OFX o QIF.

### ¿Qué necesita un archivo CSV o de Excel?
Cada movimiento necesita una fecha, una descripción y un importe:
- una columna de comercio o beneficiario puede hacer de descripción;
- una columna de cargos puede hacer de importe;
- si el archivo tiene una columna de categoría, Wallet Watch la usa; si no, adivina cada categoría a partir de la descripción;
- en un archivo de Excel se lee cada hoja con estas columnas, y se omiten las filas por encima de los nombres de columna.

### ¿Cómo se calculan los ingresos?
El dinero que entra se clasifica en **Salario** y **Trabajo extra**, o en las categorías de ingresos que tú crees. Parte del dinero que entra no cuenta como ingreso:
- **Las transferencias y los pagos de tarjeta** no se cuentan como ingresos.
- **Los reembolsos** tampoco son ingresos. Cada uno reduce el gasto en la categoría de lo que se compró.
- **Los intereses del ahorro** no se cuentan. Cada importación te dice cuántos pagos de intereses ha omitido, para que puedas añadirlos tú si quieres contarlos.

### ¿Puedo añadir movimientos a mano?
Sí. En **Usa tus propios datos**, **Añadir gasto o ingreso** te permite introducir un gasto, un ingreso o un reembolso. Eliges la fecha, la descripción, la categoría y el importe, y la cuenta si tienes más de una.

---

## Usar el panel

### ¿Cómo elijo qué fechas se muestran?
Usa los botones de arriba: **30 días**, **3 meses**, **6 meses**, **12 meses**, **Este año** o **Todo**. También puedes escribir tus propias fechas de inicio y fin. Todas las secciones del panel se actualizan.

### ¿Cómo oculto o muestro categorías?
Toca las etiquetas de categoría cerca de la parte superior del panel. Una categoría oculta queda fuera de todos los gráficos y totales hasta que vuelves a tocarla.

### ¿Qué muestra cada sección?

**Mayores gastos**
Tus cuatro categorías de mayor gasto en las fechas elegidas, con la parte del gasto de cada una y su cifra semanal. Tu gasto total, tus medias mensual y semanal y tu mayor categoría aparecen junto a **Gasto mensual por categoría**.

**Objetivos**
Tus presupuestos de gasto y metas de ahorro, cada uno con su progreso. Consulta «Objetivos y presupuestos» más abajo.

**Gasto mensual por categoría**
Un gráfico de barras apiladas para cada mes:
- Pasa el cursor o toca un mes para ver su desglose.
- Toca una categoría encima del gráfico para ocultarla o mostrarla.
- La línea roja discontinua son tus ingresos. Un interruptor junto a «Ingresos» muestra u oculta la línea.

**Ingresos**
El dinero que entra frente a todo lo que has gastado:
- cuatro recuadros: Ingresos, Gastado, Restante y la parte de los ingresos que conservas;
- un gráfico circular con la parte de tus ingresos de cada tipo (toca o pasa el cursor por un sector o una fila para resaltarlo);
- **Mostrar gráfico**: un gráfico de ingresos mes a mes;
- **Mostrar movimientos**: tus ingresos recibidos, donde puedes cambiar la categoría de cada pago o crear una nueva categoría de ingresos.

**A dónde fue**
La parte de tu gasto de cada categoría. Cambia entre las vistas **Círculo**, **Barra** y **Mapa de árbol**, y toca una categoría para ver sus movimientos.

**Resumen semanal**
El gasto semana a semana, con tu semana media y tus ingresos marcados. También muestra el gasto medio de cada día de la semana y cuánto te queda por semana. Las semanas van de lunes a domingo.

**Semana a semana**
Tus semanas completas más recientes (hasta ocho), cada una desglosada por categoría y comparada con tu semana media:
- las semanas por encima de la media aparecen en rojo, con cuánto más gastaste;
- las semanas por debajo de la media aparecen en verde, con cuánto menos gastaste.

**Movimientos**
Todos los movimientos de las fechas elegidas. Puedes:
- buscar en las descripciones;
- filtrar por categoría;
- cambiar la categoría de cualquier movimiento;
- renombrar un movimiento (ver más abajo).

### ¿Puedo renombrar un movimiento?
Sí. Renombra un solo movimiento, o marca **Renombrar también movimientos similares** para renombrar todos los movimientos cuya descripción contenga el texto que elijas. Por ejemplo, puedes renombrar de una vez todas las recargas de una tarjeta de transporte.

---

## Categorías

### ¿Qué categorías vienen incluidas?
**Gastos:** Comida, Transporte, Ocio, Suscripciones, Compras, Facturas, Salud, Vivienda, Ahorro, Inversiones, Préstamos, Tarjetas de crédito y Otros.
**Ingresos:** Salario y Trabajo extra.

### ¿Puedo crear mis propias categorías?
Sí. Puedes crear hasta 30, cada una con su nombre, icono y color. Al crear una, eliges si es de **Gastos** o de **Ingresos**. Puedes añadir una categoría desde cualquiera de estos sitios:
- **Ajustes → Tus categorías → Añadir categoría**;
- el enlace **Añadir una categoría propia** bajo A dónde fue;
- el enlace **Añadir una categoría de ingresos** encima de tus ingresos recibidos;
- **Nueva categoría de ingresos…** al final de la lista de categorías de un ingreso. Esto mueve ese pago a la nueva categoría.

Tus propias categorías aparecen en todos los gráficos, listas y exportaciones, igual que las incluidas.

### ¿Qué pasa si borro una de mis categorías?
- Sus gastos pasan a **Otros**.
- Sus ingresos pasan a **Trabajo extra**.

Antes de borrar nada, se te indica cuántos movimientos se moverán.

---

## Objetivos y presupuestos

### ¿Qué tipos de objetivos puedo fijar?
Toca **Fijar un objetivo** para añadir cualquiera de los dos tipos:
- **Presupuesto de gasto:** un límite para una categoría por semana, mes o año, con un presupuesto por categoría. Se compara con la semana, el mes o el año que incluye el final de las fechas elegidas.
- **Meta de ahorro:** un importe objetivo con nombre, una fecha de inicio y una fecha de fin opcional. Puedes tener hasta tres. El dinero que entra en Ahorro entre esas fechas cuenta para ellas. Si tienes más de una meta de ahorro, la más antigua se llena primero.

Una línea fina en la barra de progreso de cada objetivo indica dónde estarías a un ritmo constante. Puedes editar o borrar un objetivo cuando quieras.

---

## Cuentas

### ¿Puedo mantener separadas distintas cuentas bancarias?
Sí. Puedes tener hasta 12 cuentas:
- añade una con el botón **+** de arriba;
- elige una cuenta al importar, para que sus extractos se queden en ella;
- pon nombre a cada cuenta en Ajustes.

### ¿Puedo ver todas mis cuentas juntas?
Sí. **Combinar cuentas** las muestra como una sola, y **Separar cuentas** las vuelve a separar. También puedes mostrar u ocultar cada cuenta. Si tus cuentas están en monedas distintas, al combinarlas se te pide un tipo de cambio para cada una y todo se muestra en una sola moneda con esos tipos. Lo guardado en cada cuenta no cambia, y **Cambiar tipos de cambio** te permite actualizarlos. Para ver una cuenta en otra moneda, usa el botón con dos monedas y flechas junto a su nombre (**Copiar en otra moneda**): elige la moneda, escribe el tipo de cambio y se crea una copia de la cuenta con todos los importes convertidos. La original no cambia.

### ¿Qué pasa si elimino una cuenta?
Sus movimientos se borran con ella. Antes se te pide que lo confirmes.

---

## A tu manera (Ajustes)

### ¿Qué puedo cambiar en Ajustes?
Abre Ajustes con el botón del engranaje del menú (tres puntos), arriba en el panel.

| Ajuste | Qué puedes cambiar |
|---|---|
| **Idioma** | Cualquiera de los idiomas de la app, cada uno con su propio nombre y bandera, o **Automático** para seguir el de tu teléfono. Los idiomas que se escriben de derecha a izquierda, como el árabe, se muestran así. Las fechas y los importes siguen el idioma. |
| **Esquema de colores** | **Noche** (un fondo ciruela oscuro con colores vivos) o **Día** (un fondo claro y suave, fácil de leer a la luz del día). |
| **Tamaño de la interfaz** | Textos, gráficos y botones en tamaño Pequeño, Normal, Grande o Muy grande. |
| **Diseño del panel** | Sube o baja secciones, oculta las que no uses o pulsa **Restablecer orden**. También puedes reordenar las secciones directamente desde el panel con el botón **Ordenar secciones**. |
| **Marcadores de categoría** | Muestra las categorías con colores, iconos o ambos en las etiquetas, las leyendas, los detalles emergentes y la lista de movimientos. Los gráficos siempre usan color. |
| **Tus categorías** | Añade, edita o borra tus propias categorías. |
| **Colores de categoría** | Da un color nuevo a cualquier categoría, con las muestras, la rueda de color o un código de color. El cambio se aplica en todas partes, en ambos esquemas. Si dos categorías se vuelven difíciles de distinguir, se te avisa. **Restablecer todos los colores** vuelve a los predeterminados. |
| **Cuentas** | Cambia el nombre de las cuentas o elimínalas. |
| **Logotipo de la app** | Cuatro logotipos: Cartera vigilante, Esfera del dinero, Pulso WW y Lupa de gastos. En el teléfono, el logotipo que elijas también es el icono de la pantalla de inicio. Cada uno viene en color y en monocromo. El icono de la pantalla de inicio cambia cuando sales de la app. |
| **Bloqueo de la app** | Cómo desbloqueas la app (consulta «Seguridad» más abajo). |
| **Tus datos** | **Borrar todos mis datos** (ver más abajo). |
| **Restablecer app** | Devuelve todos los ajustes a sus valores predeterminados y quita las categorías que añadiste (su contenido pasa a categorías predefinidas). Tus movimientos, cuentas y objetivos se conservan. |

Se puede usar cualquier moneda del mundo. Una importación la fija cuando el archivo indica en qué moneda está (un archivo OFX, una columna de moneda, una moneda en el nombre de una columna o en el formato de número, o símbolos como € o ₹ junto a los importes). También puedes elegir la **moneda** en **Usa tus propios datos**, en el panel. Si una importación trae extractos en más de una moneda, o en una moneda distinta de la de tus datos, la pantalla de revisión ofrece convertirlos: elige la moneda que quieres usar y escribe el tipo de cambio de cada una de las demás, por ejemplo el que aplicó tu banco. Los tipos de cambio no se buscan en internet. Al convertir tus datos a otra moneda también se convierten tus presupuestos y objetivos, y la próxima vez se te ofrece el último tipo que usaste. Si eliges **No convertir**, los importes en cada otra moneda van a una cuenta propia, en esa moneda, así que nunca se suman monedas distintas. Los presupuestos y objetivos siguen en tu moneda principal.

### ¿Por qué los colores de las categorías son los que son?
Los colores predeterminados se eligieron con una búsqueda por ordenador para que cada categoría se vea lo más distinta posible de todas las demás, en ambos esquemas, también para personas con daltonismo rojo-verde. Las categorías llevan además iconos y nombres, así que nunca dependes solo del color.

---

## Exportar

### ¿Puedo sacar mis datos de Wallet Watch?
Sí. Toca **Compartir o exportar** y elige:
- **Qué incluir:** movimientos, gráficos y objetivos;
- **El formato:** un informe PDF, una imagen (PNG), un archivo CSV, un libro de Excel o una hoja de cálculo OpenDocument.

En el teléfono, Android te pregunta dónde guardar el archivo. Para enviarlo directamente a otra app, como el correo o una app de mensajería, toca **Compartir con una app**.

### ¿Están protegidos los archivos exportados?
**No.** Un archivo exportado es un archivo normal, lo guardes donde lo guardes. No está cifrado ni lo protege el bloqueo de la app. Trátalo como un extracto bancario en papel: guárdalo en un lugar seguro y bórralo cuando ya no lo necesites. Lo mismo vale para un archivo que compartes: la app con la que lo compartes recibe una copia normal.

---

## Almacenamiento de datos y privacidad

### ¿Dónde se guardan mis datos?
Solo en tu teléfono, dentro del almacenamiento privado de Wallet Watch, que otras apps no pueden leer. Wallet Watch no tiene servidores y nunca se sube nada.

### ¿Puede Wallet Watch enviar mis datos a algún sitio?
No. La app no tiene el permiso de internet de Android, así que el propio Android bloquea cualquier conexión que la app intente hacer. Como segunda protección, la página dentro de la app tiene una política de seguridad que también bloquea las peticiones de red. La app usa la fuente de tu teléfono, y el lector de PDF y las banderas de idioma vienen dentro de ella, así que no se descarga nada mientras la usas.

### ¿Se incluyen mis datos en las copias de seguridad del teléfono?
No. La copia de seguridad en la nube y la transferencia entre teléfonos están desactivadas para Wallet Watch, así que tus datos no pueden salir del teléfono en una copia de seguridad.

**Ten en cuenta:** como no hay copia de seguridad, tus datos no se copian en ningún otro sitio. Si pierdes o restableces el teléfono, se pierden. Exporta una copia si quieres tenerla, y guárdala en un lugar seguro (consulta «¿Están protegidos los archivos exportados?»).

### ¿Qué datos guarda Wallet Watch?
- **Datos importados:** tus movimientos, cuentas, categorías, presupuestos y objetivos.
- **Ajustes de visualización:** idioma, esquema, tamaño, diseño, marcadores y colores.

Ambos se guardan cifrados (consulta la siguiente sección).

Los archivos de tus extractos no se guardan. Wallet Watch lee los movimientos que contienen, y los archivos originales se quedan donde los elegiste.

### ¿Recoge Wallet Watch estadísticas de uso o muestra anuncios?
No. No hay seguimiento, ni estadísticas de uso, ni anuncios, ni informes de errores.

---

## Cifrado

### ¿Están cifrados mis datos?
Sí. Todo lo que guarda Wallet Watch se cifra antes de escribirse en el almacenamiento: tus movimientos, cuentas, categorías, presupuestos, objetivos y ajustes.

### ¿Cómo se cifran?
- **El algoritmo:** AES-256-GCM, un estándar muy utilizado. AES-256 mantiene los datos en secreto. GCM además detecta si el archivo guardado se ha manipulado, de modo que los datos alterados se rechazan en lugar de cargarse.
- **La clave:** una clave de datos aleatoria de 256 bits, creada en tu teléfono al configurar el bloqueo de la app.
  - Nunca se guarda tal cual. Queda bloqueada con tu código o patrón y con el bloqueo de pantalla del teléfono, y solo está en memoria mientras la app está desbloqueada.
  - Esos bloqueos usan claves del almacén de claves de Android (Android Keystore), que en la mayoría de los teléfonos está respaldado por hardware seguro, separado del resto del sistema.
  - El bloqueo con código solo funciona mientras el teléfono está desbloqueado. Con el teléfono bloqueado, los datos no se pueden descifrar, ni siquiera Wallet Watch.
- **Aleatoriedad nueva en cada guardado:** cada guardado se cifra con un valor aleatorio nuevo, así que guardar los mismos datos dos veces nunca produce el mismo archivo cifrado.

### ¿Podría alguien leer mis datos si copiara los archivos de mi teléfono?
No. Solo obtendrían datos cifrados. Sin tu código, patrón o bloqueo de pantalla, y sin claves que no se pueden sacar del almacén de claves del teléfono, no se pueden descifrar.

### ¿Se guarda mi código o mi patrón de la app?
Nunca. En cambio, es lo que bloquea la clave de datos:
- primero, el código o patrón pasa por PBKDF2-SHA256 con una sal aleatoria, ajustado para que cada intento tarde unos 0,7 segundos en tu teléfono, lo que hace lento adivinarlo;
- después, el resultado se sella con HMAC-SHA256, usando una segunda clave que vive en el almacén de claves de Android y no se puede exportar.

La clave de datos queda bloqueada con ese resultado. Así que solo se puede adivinar en tu teléfono, un intento lento tras otro, y sin el código o patrón correcto la clave de datos no se puede recuperar, ni siquiera con el control total del teléfono.

### ¿Cómo es seguro el desbloqueo con huella o cara?
El hardware seguro del teléfono comprueba él mismo tu huella, tu cara o tu bloqueo de pantalla, y solo entonces libera la clave que abre tus datos, así que fingir un mensaje de "éxito" en un teléfono manipulado no basta. El teléfono también limita los intentos fallidos repetidos. Si usas el desbloqueo con huella y quitas el bloqueo de pantalla del teléfono, Android borra esa clave y los datos ya no se pueden abrir.

### ¿Qué pasa con el cifrado cuando borro mis datos?
Borrar tus datos tiene dos pasos:
1. Todas las copias de los archivos cifrados se sobrescriben con bytes aleatorios y luego se borran.
2. La clave de datos se sustituye por una nueva.

A veces el almacenamiento del teléfono conserva fragmentos antiguos después de sobrescribir un archivo. Sin embargo, una vez que la clave ha desaparecido, ningún fragmento que quede podrá descifrarse nunca. Si elegiste conservar tus ajustes, se vuelven a guardar con una clave totalmente nueva.

---

## Seguridad

### ¿Cómo bloqueo la app?
Wallet Watch siempre se abre bloqueada. La primera vez que la usas, eliges cómo desbloquearla:
- **Huella o cara**, con el bloqueo de pantalla del teléfono como alternativa;
- **Un código** solo para Wallet Watch, de 6 a 8 cifras (los códigos fáciles como 123456 se rechazan);
- **Un patrón** solo para Wallet Watch, uniendo al menos 6 puntos.

Puedes cambiarlo después en **Ajustes → Bloqueo de la app**. Antes se te pedirá que confirmes que eres tú.

### ¿Cuándo vuelve a bloquearse?
En cuanto sales de la app: al cambiar de app, al ir a la pantalla de inicio o al apagar la pantalla. Sigue desbloqueada un momento mientras eliges archivos para importar o dónde guardar una exportación. Lo mismo ocurre mientras la lista para compartir está abierta. Si usas Atrás en el panel, se te pregunta si quieres **Salir** de la app o **Bloquear**la, lo que la deja abierta detrás del bloqueo.

### ¿Y si alguien intenta adivinar mi código o mi patrón?
Tras 5 intentos fallidos, cada nuevo fallo obliga a esperar. La primera espera es de 30 segundos y cada una de las siguientes se duplica, hasta unos 32 minutos. Cambiar la hora del teléfono no acorta la espera. Además, cada intento exige un trabajo extra deliberado, así que adivinar sigue siendo lento incluso para quien se salte las esperas.

### He olvidado mi código o mi patrón. ¿Y ahora?
Toca **¿Olvidaste tu código?** o **¿Olvidaste tu patrón?** en la pantalla de bloqueo:
- **Si tu teléfono tiene bloqueo de pantalla:** confírmalo y elige una nueva forma de desbloquear. Tus datos se conservan.
- **Si tu teléfono no tiene bloqueo de pantalla:** la única forma de volver a entrar es borrar tus datos de gastos y empezar de nuevo. No se puede deshacer.

### ¿Puede alguien hacer una captura de pantalla de mis finanzas?
No. Las capturas y la grabación de pantalla están bloqueadas dentro de Wallet Watch, y la app aparece en blanco en la vista de apps recientes. Wallet Watch también oculta las ventanas flotantes de otras apps mientras está abierta, para que no puedan dibujarse encima y engañarte para que toques algo.

### ¿Pueden otras apps o sitios web entrar en Wallet Watch?
No. Dentro de la app solo puede funcionar la página propia de Wallet Watch. Los enlaces a otras páginas y el acceso a otros archivos están bloqueados. Los archivos que eliges para importar los lee el propio código de la app y nada más.

### ¿Cómo lo borro todo?
Ve a **Ajustes → Tus datos → Borrar todos mis datos**. Esto borra para siempre y de forma segura tus movimientos, cuentas, categorías y objetivos, como se explica en «¿Qué pasa con el cifrado cuando borro mis datos?». Puedes marcar **Restablecer también mis ajustes** para borrar también tu esquema, tamaño, diseño, marcadores y colores de categoría. No se puede deshacer.

Desinstalar Wallet Watch también borra todos sus datos y claves.

---

## La versión web

### ¿Hay una versión que funcione en un navegador?
Wallet Watch empezó como una página web, y esa versión sigue funcionando en un navegador. Sin embargo, las protecciones de la app del teléfono no se aplican allí:
- no hay bloqueo de la app;
- no hay cifrado con el almacén de claves;
- no se bloquean las capturas de pantalla.

En un navegador, tus datos se quedan en el almacenamiento de ese navegador en tu ordenador y no se envían a ningún sitio, pero no están cifrados. Para datos financieros reales, usa la app de Android.

---

## Ayuda

### ¿Dónde puedo ver qué cambió en cada versión?
El número de versión está al final de Ajustes. El registro de cambios en la página del proyecto en GitHub recoge todos los cambios de cada versión.

### ¿El código fuente de Wallet Watch es público?
Sí. Todo el código fuente está en GitHub bajo la licencia PolyForm Noncommercial License 1.0.0. Puedes usarlo, modificarlo y compartirlo para uso personal, investigación y otros fines no comerciales, pero no venderlo ni ganar dinero con él de ninguna otra forma. Usa dos bibliotecas de terceros, ambas incluidas en la app y con sus propias licencias: pdf.js de Mozilla (licencia Apache 2.0) para leer los PDF, y flag-icons (licencia MIT) para las banderas de idioma.
