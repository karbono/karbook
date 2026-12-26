// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'K A R B O O K';

  @override
  String get online => 'En línea';

  @override
  String get offline => 'Sin conexión';

  @override
  String get stillOffline => 'Aún sin conexión. Toca para intentarlo de nuevo.';

  @override
  String get retry => 'Reintentar';

  @override
  String get listsNone => 'No hay colecciones ni listas de reproducción';

  @override
  String get listsNoneHint =>
      'Las colecciones y listas de reproducción se crean en tu servidor Audiobookshelf y aparecen aquí.';

  @override
  String get listsLoadFailed => 'No se han podido cargar tus listas';

  @override
  String get listsLoadFailedHint =>
      'Karbook no ha podido llegar al servidor para cargar colecciones y listas de reproducción.';

  @override
  String get listsNoneBookOrbit =>
      'No hay colecciones ni alcances inteligentes';

  @override
  String get listsNoneHintBookOrbit =>
      'Las colecciones y alcances inteligentes se crean en tu servidor BookOrbit y aparecen aquí.';

  @override
  String get listsLoadFailedHintBookOrbit =>
      'Karbook no ha podido acceder a tu servidor para obtener las colecciones y alcances inteligentes.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Borrar';

  @override
  String get remove => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get done => 'Hecho';

  @override
  String get edit => 'Editar';

  @override
  String get search => 'Buscar';

  @override
  String get apply => 'Aplicar';

  @override
  String get enable => 'Activar';

  @override
  String get clear => 'Limpiar';

  @override
  String get off => 'Apagado';

  @override
  String get disabled => 'Desactivado';

  @override
  String get later => 'Después';

  @override
  String get whatsNewTitle => 'Karbook se ha actualizado';

  @override
  String whatsNewContent(String version) {
    return 'Ya estás usando la versión $version.';
  }

  @override
  String get whatsNewButton => 'Ver novedades';

  @override
  String get whatsNewKeepShowing =>
      'Mostrar esto después de cada actualización';

  @override
  String get whatsNewKeepShowingHint => 'Puedes volver a activarlo en Ajustes';

  @override
  String get settingsWhatsNew =>
      'Mostrar las novedades después de las actualizaciones';

  @override
  String get settingsWhatsNewSubtitle =>
      'Después de las actualizaciones, una ventana emergente muestra un enlace a las notas de la versión';

  @override
  String get gotIt => 'Entendido';

  @override
  String get betaLoggingTitle => 'Los registros están activados';

  @override
  String get betaLoggingContent =>
      'Como esta es una versión beta, Karbook ahora guarda registros para ayudar a localizar problemas. Se quedan en este dispositivo a no ser que los compartas.\n\nPuedes enviarlos o desactivarlos en Ajustes, en Problemas y soporte. Si los desactivas, las próximas betas los mantendrán desactivados.';

  @override
  String get preview => 'Vista previa';

  @override
  String get or => 'o';

  @override
  String get file => 'Archivo';

  @override
  String get more => 'Más';

  @override
  String get unknown => 'Desconocido';

  @override
  String get untitled => 'Sin título';

  @override
  String get noThanks => 'No, gracias';

  @override
  String get stay => 'Quedarse';

  @override
  String get homeTitle => 'Inicio';

  @override
  String get continueListening => 'Continuar escuchando';

  @override
  String get continueReading => 'Seguir leyendo';

  @override
  String get continueSeries => 'Continuar serie';

  @override
  String get recentlyAdded => 'Añadido recientemente';

  @override
  String get listenAgain => 'Volver a escuchar';

  @override
  String get discover => 'Descubrir';

  @override
  String get newEpisodes => 'Nuevos episodios';

  @override
  String get downloads => 'Descargas';

  @override
  String get noDownloadedBooks => 'No hay libros descargados';

  @override
  String get yourLibraryIsEmpty => 'Tu biblioteca está vacía';

  @override
  String get downloadBooksWhileOnline =>
      'Descarga libros con conexión para escucharlos sin ella';

  @override
  String get customizeHome => 'Personalizar inicio';

  @override
  String get dragToReorderTapEye =>
      'Arrastra para reordenar, toca el ojo para mostrar/ocultar';

  @override
  String get loginTagline => 'Empieza a escuchar';

  @override
  String get loginConnectToServer => 'Conectar a tu servidor';

  @override
  String get loginServerAddress => 'Dirección del servidor';

  @override
  String get loginServerHint => 'mi.servidor.com';

  @override
  String get loginServerHelper =>
      'También sirve IP:puerto (p. ej., 192.168.1.5:13378)';

  @override
  String get loginCouldNotReachServer => 'No se pudo acceder al servidor';

  @override
  String get loginAdvanced => 'Avanzado';

  @override
  String get loginCustomHttpHeaders => 'Cabeceras HTTP personalizadas';

  @override
  String get loginCustomHeadersDescription =>
      'Para túneles de Cloudflare o proxies inversos que requieren cabeceras adicionales. Añádelas antes de introducir la URL de tu servidor.';

  @override
  String get loginHeaderName => 'Nombre de la cabecera';

  @override
  String get loginHeaderValue => 'Valor';

  @override
  String get loginAddHeader => 'Añadir cabecera';

  @override
  String get loginSelfSignedCertificates => 'Certificados autofirmados';

  @override
  String get loginTrustAllCertificates =>
      'Confiar en todos los certificados (para configuraciones CA autofirmadas o personalizadas)';

  @override
  String get loginApiKey => 'Clave API';

  @override
  String get loginApiKeyDescription =>
      'Usa una clave API generada por el administrador en lugar de usuario y contraseña. Útil si falla la renovación del token de tu cuenta.';

  @override
  String get loginWaitingForSso => 'Esperando al SSO...';

  @override
  String get loginRedirectUri => 'URI de redirección: absorb://oauth';

  @override
  String get loginOrSignInManually => 'o inicia sesión manualmente';

  @override
  String get loginUsername => 'Nombre de usuario';

  @override
  String get loginUsernameRequired => 'Introduce tu nombre de usuario';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginSignIn => 'Iniciar sesión';

  @override
  String loginSignInAs(String username) {
    return '¿Iniciar sesión como $username?';
  }

  @override
  String get loginSignInToServer => '¿Iniciar sesión en este servidor?';

  @override
  String loginSignedInAs(String username) {
    return 'Sesión iniciada como $username';
  }

  @override
  String get adminCreateSetupFile => 'Compartir inicio de sesión';

  @override
  String adminSetupFileDescription(String username) {
    return 'Crea un enlace privado de inicio de sesión para $username que solo funciona en la aplicación Karbook.';
  }

  @override
  String get adminSetupFileServerUrl =>
      'URL del servidor que utilizará el nuevo usuario';

  @override
  String get adminSetupFileNoteWithHeaders =>
      'Se incluirá una clave API dedicada y tus cabeceras personalizadas para que puedan llegar al servidor. Trata el enlace como una contraseña.';

  @override
  String get adminSetupFileNote =>
      'Se incluirá una clave API dedicada. Trata el enlace como una contraseña.';

  @override
  String get adminSetupFileCreate => 'Crear enlace';

  @override
  String get adminSetupFileSaveTitle => 'Guardar archivo de configuración';

  @override
  String get adminSetupFileKeyError =>
      'No se pudo crear una clave API para este usuario';

  @override
  String adminSetupFileSaved(String username) {
    return 'Archivo de configuración para $username guardado';
  }

  @override
  String adminSetupFileFailed(String error) {
    return 'No se pudo crear el inicio de sesión: $error';
  }

  @override
  String get setupLinkShareTitle => 'Compartir inicio de sesión';

  @override
  String setupLinkShareDescription(String username) {
    return 'Envía este enlace privado o haz que escanee el código QR para iniciar sesión como $username.';
  }

  @override
  String setupLinkPrivateWarning(String username) {
    return 'Cualquiera que tenga este enlace puede iniciar sesión como $username. Trátalo como una contraseña.';
  }

  @override
  String get setupLinkShare => 'Compartir enlace';

  @override
  String get setupLinkCopy => 'Copiar enlace';

  @override
  String get setupLinkCopied => 'Enlace de inicio de sesión copiado';

  @override
  String get setupLinkSaveFile => 'Guardar archivo de configuración';

  @override
  String get setupLinkQrError =>
      'Este enlace de configuración es demasiado grande para un código QR. Comparte el enlace en su lugar.';

  @override
  String setupLinkShareSubject(String username) {
    return 'Acceso a Karbook para $username';
  }

  @override
  String get setupLinkConfirmTitle => '¿Iniciar sesión con este enlace?';

  @override
  String setupLinkConfirmBody(String server, String username) {
    return '¿Iniciar sesión en $server como $username? Continúa solo si confías en quien te ha enviado el enlace.';
  }

  @override
  String get setupLinkInvalid =>
      'Este enlace de inicio de sesión no es válido o está incompleto';

  @override
  String get setupLinkSigningIn => 'Comprobando el enlace...';

  @override
  String get loginPlayDownloads => 'Reproducir tus descargas';

  @override
  String signedOutDownloadsNote(String username) {
    return 'Has cerrado sesión. Lo que escuches aquí se sincronizará con $username cuando vuelvas a iniciar sesión.';
  }

  @override
  String get loginPasteLink => 'Pegar enlace de inicio de sesión';

  @override
  String get loginPasteLinkHelp =>
      'Pega el enlace de inicio de sesión completo que has recibido. Trátalo como una contraseña.';

  @override
  String get loginFailed => 'Error al iniciar sesión';

  @override
  String get loginSsoFailed =>
      'El inicio de sesión SSO ha fallado o se ha cancelado';

  @override
  String get loginSsoAuthFailed =>
      'La autenticación SSO ha fallado. Inténtalo de nuevo.';

  @override
  String get loginRestoreFromBackup => 'Importar';

  @override
  String get loginInvalidBackupFile =>
      'Archivo de copia de seguridad no válido';

  @override
  String get loginRestoreBackupTitle => '¿Restaurar copia de seguridad?';

  @override
  String loginRestoreBackupWithAccounts(int count) {
    return 'Se restaurarán todos los ajustes y $count cuenta(s) guardada(s). Se iniciará sesión automáticamente.';
  }

  @override
  String get loginRestoreBackupNoAccounts =>
      'Se restaurarán todos los ajustes. Esta copia no incluye cuentas.';

  @override
  String get loginRestore => 'Restaurar';

  @override
  String loginRestoredAndSignedIn(String username) {
    return 'Ajustes restaurados y sesión iniciada como $username';
  }

  @override
  String get loginSessionExpired =>
      'Ajustes restaurados. La sesión ha caducado: inicia sesión para continuar.';

  @override
  String get loginSettingsRestored => 'Ajustes restaurados';

  @override
  String loginRestoreFailed(String error) {
    return 'Error al restaurar: $error';
  }

  @override
  String get loginSavedAccounts => 'cuentas guardadas';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get librarySearchBooksHint =>
      'Buscar libros, series, autores, narradores...';

  @override
  String get librarySearchShowsHint => 'Buscar programas y episodios...';

  @override
  String get libraryTabLibrary => 'Biblioteca';

  @override
  String get libraryTabSeries => 'Series';

  @override
  String get libraryTabAuthors => 'Autores';

  @override
  String get libraryTabNarrators => 'Narradores';

  @override
  String get libraryNoBooks => 'No se han encontrado libros';

  @override
  String get libraryNoUnfinishedBooks => 'No hay libros sin terminar';

  @override
  String get libraryNoBooksInProgress => 'No hay libros en curso';

  @override
  String get libraryNoFinishedBooks => 'No hay libros terminados';

  @override
  String get libraryAllBooksStarted => 'Has empezado todos los libros';

  @override
  String get libraryNoDownloadedBooks => 'No hay libros descargados';

  @override
  String get libraryNoSeriesFound => 'No se han encontrado series';

  @override
  String get libraryNoBooksWithEbooks => 'No hay libros con eBooks';

  @override
  String get libraryNoBooksMissingMetadata =>
      'A ningún libro le faltan estos metadatos';

  @override
  String get libraryNoItemsMatchingFilter =>
      'Ningún elemento coincide con este filtro';

  @override
  String libraryNoBooksInGenre(String genre) {
    return 'No hay libros en \"$genre\"';
  }

  @override
  String libraryNoBooksWithTag(String tag) {
    return 'No hay libros con la etiqueta \"$tag\"';
  }

  @override
  String get libraryClearFilter => 'Borrar filtro';

  @override
  String get libraryNoAuthorsFound => 'No se han encontrado autores';

  @override
  String get libraryNoNarratorsFound => 'No se han encontrado narradores';

  @override
  String get libraryNoResults => 'No hay resultados';

  @override
  String get librarySearchBooks => 'Libros';

  @override
  String get librarySearchShows => 'Programas';

  @override
  String get librarySearchEpisodes => 'Episodios';

  @override
  String get librarySearchSeries => 'Series';

  @override
  String get librarySearchAuthors => 'Autores';

  @override
  String get librarySearchTags => 'Etiquetas';

  @override
  String get librarySearchGenres => 'Géneros';

  @override
  String librarySeriesCount(int count) {
    return '$count series';
  }

  @override
  String libraryAuthorsCount(int count) {
    return '$count autores';
  }

  @override
  String libraryNarratorsCount(int count) {
    return '$count narradores';
  }

  @override
  String libraryBooksCount(int loaded, int total) {
    return '$loaded/$total libros';
  }

  @override
  String get sort => 'Ordenar';

  @override
  String get filter => 'Filtro';

  @override
  String get libraryViewGrid => 'Cuadrícula';

  @override
  String get libraryViewList => 'Lista';

  @override
  String get filterActive => 'Filtro ●';

  @override
  String get name => 'Nombre';

  @override
  String get title => 'Título';

  @override
  String get author => 'Autor';

  @override
  String get dateAdded => 'Fecha en que se añadió';

  @override
  String get numberOfBooks => 'Número de libros';

  @override
  String get sortTotalDuration => 'Duración total';

  @override
  String get sortLastBookAdded => 'Último libro añadido';

  @override
  String get sortLastBookUpdated => 'Último libro actualizado';

  @override
  String get publishedYear => 'Año de publicación';

  @override
  String get duration => 'Duración';

  @override
  String get random => 'Aleatorio';

  @override
  String get collapseSeries => 'Contraer serie';

  @override
  String get notFinished => 'Sin terminar';

  @override
  String get inProgress => 'En curso';

  @override
  String get filterFinished => 'Terminado';

  @override
  String get notStarted => 'Sin empezar';

  @override
  String get downloaded => 'Descargado';

  @override
  String get hasEbook => 'Tiene eBook';

  @override
  String get noEbook => 'Sin eBook';

  @override
  String get hasSupplementaryEbook => 'Tiene eBook complementario';

  @override
  String get noSupplementaryEbook => 'No tiene eBook complementario';

  @override
  String get noSeries => 'Sin serie';

  @override
  String get publishedDecade => 'Década de publicación';

  @override
  String get tracks => 'Pistas';

  @override
  String get noTracks => 'Sin pistas';

  @override
  String get singleTrack => 'Pista única';

  @override
  String get multipleTracks => 'Varias pistas';

  @override
  String get abridged => 'Abreviado';

  @override
  String get issues => 'Problemas';

  @override
  String get rssFeedOpen => 'Feed RSS abierto';

  @override
  String get explicitContent => 'Explícito';

  @override
  String get missingMetadata => 'Faltan metadatos';

  @override
  String get genre => 'Género';

  @override
  String get tag => 'Etiqueta';

  @override
  String get clearFilter => 'Borrar filtro';

  @override
  String get noGenresFound => 'No se encontraron géneros';

  @override
  String get noTagsFound => 'No se encontraron etiquetas';

  @override
  String get asc => 'ASC';

  @override
  String get desc => 'DESC';

  @override
  String get fileSize => 'Tamaño del archivo';

  @override
  String get lastUpdated => 'Actualizado por última vez';

  @override
  String get fileCreated => 'Archivo creado';

  @override
  String get lastModified => 'Última modificación';

  @override
  String get authorFirstLast => 'Autor (Nombre y apellido)';

  @override
  String get authorLastFirst => 'Autor (Apellido, Nombre)';

  @override
  String get progressSort => 'Progreso';

  @override
  String get dateStarted => 'Fecha de inicio';

  @override
  String get dateFinished => 'Fecha de finalización';

  @override
  String get episodeCount => 'Número de episodios';

  @override
  String get sequence => 'Orden en la serie';

  @override
  String get absorbingTitle => 'En curso';

  @override
  String get absorbingStop => 'Detener';

  @override
  String get absorbingManageQueue => 'Gestionar cola';

  @override
  String get absorbingPanelPin => 'Mantener abierto junto al reproductor';

  @override
  String get absorbingPanelUnpin => 'Flotar sobre el reproductor';

  @override
  String get miniPlayer => 'Minirreproductor';

  @override
  String get fullScreenWindow => 'Pantalla completa';

  @override
  String get fullScreenLeave => 'Salir de pantalla completa';

  @override
  String get miniPlayerBack => 'Volver a Karbook';

  @override
  String get desktopAbsorbingQueueHint =>
      'Usa Añadir a En curso en un libro o episodio para ponerlo aquí. Se reproducen en este orden.';

  @override
  String get desktopUnknownAuthor => 'Autor desconocido';

  @override
  String get desktopMute => 'Silenciar';

  @override
  String get desktopUnmute => 'Activar sonido';

  @override
  String desktopVolumePercent(int percent) {
    return 'Volumen $percent por ciento';
  }

  @override
  String get desktopReplaceCovers => 'Reemplazar portadas';

  @override
  String get desktopReplaceDetails => 'Reemplazar detalles';

  @override
  String get workspaceAccount => 'Cuenta';

  @override
  String get workspaceDeselect => 'Deseleccionar';

  @override
  String get workspaceSmallerCovers => 'Portadas más pequeñas';

  @override
  String get workspaceBiggerCovers => 'Portadas más grandes';

  @override
  String get workspaceKeepSidebarOpen => 'Mantener barra lateral desplegada';

  @override
  String get workspaceUnpinSidebar => 'Desfijar barra lateral';

  @override
  String get workspaceSmartScope => 'Alcance inteligente';

  @override
  String get absorbingDone => 'Hecho';

  @override
  String get absorbingNoDownloadedEpisodes => 'No hay episodios descargados';

  @override
  String get absorbingNoDownloadedBooks => 'No hay libros descargados';

  @override
  String get absorbingNothingPlayingYet => 'Aún no suena nada';

  @override
  String get absorbingNothingAbsorbingYet => 'Aún no hay nada en curso';

  @override
  String get absorbingDownloadEpisodesToListen =>
      'Descarga episodios para escucharlos sin conexión';

  @override
  String get absorbingDownloadBooksToListen =>
      'Descarga libros para escucharlos sin conexión';

  @override
  String get absorbingStartEpisodeFromShows =>
      'Empieza un episodio desde la pestaña Programas';

  @override
  String get absorbingStartBookFromLibrary =>
      'Empieza un libro desde la pestaña Biblioteca';

  @override
  String get carModeTitle => 'Modo coche';

  @override
  String get carModeNoBookLoaded => 'Ningún libro cargado';

  @override
  String get carModeBookLabel => 'Libro';

  @override
  String get carModeChapterLabel => 'Capítulo';

  @override
  String get carModeBookmarkDefault => 'Marcador';

  @override
  String get carModeBookmarkAdded => 'Marcador añadido';

  @override
  String get downloadsTitle => 'Descargas';

  @override
  String get downloadsCancelSelection => 'Cancelar selección';

  @override
  String get downloadsSelect => 'Seleccionar';

  @override
  String get downloadsNoDownloads => 'No hay descargas';

  @override
  String get downloadsDownloading => 'Descargando';

  @override
  String get downloadsQueued => 'En cola';

  @override
  String get downloadsCompleted => 'Completadas';

  @override
  String get downloadsEbooks => 'Ebooks';

  @override
  String get downloadsWaiting => 'Esperando...';

  @override
  String get downloadsCancel => 'Cancelar';

  @override
  String get downloadsDelete => 'Borrar';

  @override
  String downloadsDeleteCount(int count) {
    return '¿Borrar $count descarga(s)?';
  }

  @override
  String get downloadsFreeUpSpace => 'Liberar espacio';

  @override
  String get downloadsPickFinished => 'Terminados';

  @override
  String get downloadsPickUnopened => 'Sin abrir en un mes';

  @override
  String get downloadsPickLarge => 'Más de 500 MB';

  @override
  String get downloadsDeleteContent =>
      'Los archivos descargados se eliminarán de este dispositivo.';

  @override
  String downloadsDeletedCount(int count) {
    return '$count descarga(s) borrada(s)';
  }

  @override
  String get downloadsRemoveTitle => '¿Eliminar descarga?';

  @override
  String downloadsRemoveContent(String title) {
    return '¿Borrar \"$title\" de este dispositivo?';
  }

  @override
  String downloadsRemovedTitle(String title) {
    return '\"$title\" eliminado';
  }

  @override
  String downloadFailedMissingFile(String title) {
    return 'No se ha podido descargar \"$title\": falta uno de sus archivos en el servidor. Escanear la biblioteca puede solucionarlo.';
  }

  @override
  String downloadFailedNoSpace(String title) {
    return 'No se ha podido descargar \"$title\": no hay espacio suficiente';
  }

  @override
  String downloadFailedPermission(String title) {
    return 'No se ha podido descargar \"$title\": revisa la ubicación de descarga en Ajustes';
  }

  @override
  String downloadFailedGeneric(String title) {
    return 'No se ha podido descargar \"$title\"';
  }

  @override
  String downloadsSelectedCount(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get bookmarksTitle => 'Todos los marcadores';

  @override
  String get bookmarksTabBookmarks => 'Marcadores';

  @override
  String get bookmarksTabHighlights => 'Subrayados';

  @override
  String get highlightOpenInBook => 'Abrir en el libro';

  @override
  String get bookmarksTabWords => 'Palabras';

  @override
  String get wordsEmpty =>
      'Las palabras que consultes al leer se guardan aquí.';

  @override
  String wordsReviewDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Repasar $count palabras',
      one: 'Repasar 1 palabra',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewTitle => 'Repasar palabras';

  @override
  String wordsReviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count palabras',
      one: 'Queda 1 palabra',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewDone => 'Todo al día';

  @override
  String get wordsShowMeaning => 'Ver significado';

  @override
  String get wordsForgot => 'No la recuerdo';

  @override
  String get wordsGotIt => 'La sé';

  @override
  String get wordsSave => 'Guardar palabra';

  @override
  String get wordsRemoveFromSaved => 'Quitar de palabras guardadas';

  @override
  String wordsRemoved(String word) {
    return '\"$word\" eliminada';
  }

  @override
  String get highlightDeleteAction => 'Eliminar subrayado';

  @override
  String get highlightDeleted => 'Subrayado eliminado';

  @override
  String highlightsDeleteCount(int count) {
    return '¿Eliminar $count subrayado(s)?';
  }

  @override
  String highlightsDeletedCount(int count) {
    return '$count subrayado(s) eliminado(s)';
  }

  @override
  String get quoteShareTitle => 'Compartir cita';

  @override
  String get quoteShareAction => 'Compartir';

  @override
  String get quoteShareFailed => 'No se pudo crear la imagen de la cita';

  @override
  String get quoteShapePortrait => 'Vertical';

  @override
  String get quoteShapeSquare => 'Cuadrada';

  @override
  String get quoteShapeStory => 'Historia';

  @override
  String get quoteStyleBlur => 'Desenfocada';

  @override
  String get quoteStyleDim => 'Atenuada';

  @override
  String get quoteStyleNone => 'Portada sencilla';

  @override
  String get quoteTextLight => 'Texto claro';

  @override
  String get quoteTextDark => 'Texto oscuro';

  @override
  String get quoteFieldTitle => 'Título';

  @override
  String get quoteFieldDetail => 'Detalles';

  @override
  String get quoteFieldDetailHint => 'Autor, capítulo, página, quién lo dijo';

  @override
  String highlightsMeta(String chapter, String date) {
    return '$chapter · $date';
  }

  @override
  String get bookmarksCancelSelection => 'Cancelar selección';

  @override
  String get bookmarksSortedByNewest => 'Ordenado por más reciente';

  @override
  String get bookmarksSortedByPosition => 'Ordenado por posición';

  @override
  String get bookmarksSelect => 'Seleccionar';

  @override
  String get bookmarksNoBookmarks => 'Aún no hay marcadores';

  @override
  String get bookmarksSearchHint => 'Buscar marcadores';

  @override
  String get bookmarksNoMatches =>
      'No hay marcadores que coincidan con tu búsqueda';

  @override
  String batchDownloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descargando $count libros',
      one: 'Descargando 1 libro',
    );
    return '$_temp0';
  }

  @override
  String get batchDownloadNothingNew => 'Ya descargado';

  @override
  String bookmarksDeleteCount(int count) {
    return '¿Eliminar $count marcador(es)?';
  }

  @override
  String get bookmarksDeleteContent => 'Esta acción no se puede deshacer.';

  @override
  String bookmarksDeletedCount(int count) {
    return '$count marcador(es) eliminado(s)';
  }

  @override
  String get bookmarksJumpTitle => '¿Saltar al marcador?';

  @override
  String bookmarksJumpContent(String title, String position, String bookTitle) {
    return '\"$title\" en $position\nen $bookTitle';
  }

  @override
  String get bookmarksJump => 'Saltar';

  @override
  String get bookmarksNotConnected => 'Sin conexión al servidor';

  @override
  String get bookmarksCouldNotLoad => 'No se pudo cargar el libro';

  @override
  String bookmarksSelectedCount(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get statsTitle => 'Tus estadísticas';

  @override
  String get statsCouldNotLoad => 'No se pudieron cargar las estadísticas';

  @override
  String get statsTotalListeningTime => 'TIEMPO TOTAL DE ESCUCHA';

  @override
  String get statsHoursUnit => 'h';

  @override
  String get statsMinutesUnit => 'm';

  @override
  String get statsSecondsUnit => 's';

  @override
  String statsDaysOfAudio(String days) {
    return 'Eso son $days días de audio';
  }

  @override
  String statsHoursOfAudio(String hours) {
    return 'Eso son $hours horas de audio';
  }

  @override
  String get statsToday => 'Hoy';

  @override
  String get statsThisWeek => 'Esta semana';

  @override
  String get statsThisMonth => 'Este mes';

  @override
  String get statsActivity => 'Actividad';

  @override
  String get statsCurrentStreak => 'Racha actual';

  @override
  String get statsBestStreak => 'Mejor racha';

  @override
  String get statsFinished => 'Terminados';

  @override
  String get statsBooksFinished => 'Libros';

  @override
  String get statsEpisodesFinished => 'Episodios';

  @override
  String get statsBooksThisYear => 'Libros este año';

  @override
  String get statsEpisodesThisYear => 'Episodios este año';

  @override
  String get statsRemoveFromYearTitle => 'Quitar de este año';

  @override
  String statsRemoveFromYearWithDate(String date, String title) {
    return 'La fecha de finalización seguirá siendo $date en el servidor. Esto solo quita \"$title\" de tu lista de libros del año en Karbook.';
  }

  @override
  String statsRemoveFromYearNoDate(String title) {
    return 'La fecha de finalización se mantiene en el servidor. Esto solo quita \"$title\" de tu lista de libros del año en Karbook.';
  }

  @override
  String get statsRemovedFromYear => 'Quitado de este año';

  @override
  String get statsAddBackToYearTitle => 'Volver a añadir a este año';

  @override
  String statsAddBackToYearBody(String title) {
    return '¿Volver a añadir \"$title\" a tu lista de libros del año en Karbook?';
  }

  @override
  String get statsAddBack => 'Volver a añadir';

  @override
  String get statsAddedBackToYear => 'Añadido de nuevo a este año';

  @override
  String get statsHiddenFromYear => 'Ocultos de este año';

  @override
  String get statsNothingHidden => 'No hay nada oculto';

  @override
  String get settingsCustomizeStats => 'Personalizar estadísticas';

  @override
  String get statsGoalTitle => 'Objetivo de escucha';

  @override
  String get statsGoalOff => 'Desactivado';

  @override
  String get statsGoalDaily => 'Diario';

  @override
  String get statsGoalWeekly => 'Semanal';

  @override
  String get statsGoalMonthly => 'Mensual';

  @override
  String get statsGoalTarget => 'Meta';

  @override
  String get statsGoalEnterTitle => 'Fijar meta';

  @override
  String get statsGoalEnterTimeHint => 'Minutos o h:mm';

  @override
  String statsBooksShort(int count) {
    return '$count libros';
  }

  @override
  String get statsBookChallengeTitle => 'Reto de lectura';

  @override
  String get statsBookChallengeDesc => 'Libros que terminar este año';

  @override
  String get statsDailyGoal => 'Objetivo diario';

  @override
  String get statsWeeklyGoal => 'Objetivo semanal';

  @override
  String get statsMonthlyGoal => 'Objetivo mensual';

  @override
  String statsGoalProgress(String done, String target) {
    return '$done / $target';
  }

  @override
  String statsBookChallengeProgress(int done, int target) {
    return '$done de $target libros';
  }

  @override
  String get statsGoalReached => 'Objetivo cumplido';

  @override
  String get statsChartTitle => 'Gráfico de escucha';

  @override
  String get statsChartBar => 'Barras';

  @override
  String get statsChartLine => 'Líneas';

  @override
  String get statsChartHeatmap => 'Mapa de calor';

  @override
  String get statsChartDays7 => '7 días';

  @override
  String get statsChartDays30 => '30 días';

  @override
  String get statsLast30Days => 'Últimos 30 días';

  @override
  String get statsThisYearTitle => 'Este año';

  @override
  String get statsSectionsTitle => 'Secciones';

  @override
  String get statsSectionTimePeriods => 'Periodos';

  @override
  String get statsHeatmapLess => 'Menos';

  @override
  String get statsHeatmapMore => 'Más';

  @override
  String get statsDayOfWeek => 'Media por día de la semana';

  @override
  String get statsTimeSavedLabel => 'Ahorrado por velocidad';

  @override
  String statsTimeSavedSince(String date) {
    return 'desde $date';
  }

  @override
  String get statsTimeSavedReset => 'Reiniciar tiempo ahorrado';

  @override
  String get statsTimeSavedResetConfirm =>
      'El tiempo ahorrado volverá a contarse desde hoy.';

  @override
  String get statsTimeSavedResetDone => 'Tiempo ahorrado reiniciado';

  @override
  String statsOnPaceFor(int count) {
    return 'A este ritmo: $count libros';
  }

  @override
  String get statsDaysActive => 'Días activos';

  @override
  String get statsDailyAverage => 'Media diaria';

  @override
  String get statsLast7Days => 'Últimos 7 días';

  @override
  String get statsMostListened => 'Lo más escuchado';

  @override
  String get statsRecentSessions => 'Sesiones recientes';

  @override
  String get appShellHomeTab => 'Inicio';

  @override
  String get appShellLibraryTab => 'Biblioteca';

  @override
  String get appShellDockTab => 'Dock';

  @override
  String get lpFinishedOnAnotherDevice => 'Terminado en otro dispositivo';

  @override
  String get appShellAbsorbingTab => 'En curso';

  @override
  String get appShellStatsTab => 'Estadísticas';

  @override
  String get appShellSettingsTab => 'Ajustes';

  @override
  String get appShellDiscoverTab => 'Descubrir';

  @override
  String get appShellShowsTab => 'Programas';

  @override
  String get appShellPodcastsTab => 'Podcasts';

  @override
  String get libraryTabEpisodes => 'Episodios';

  @override
  String get filterAllEpisodes => 'Todos';

  @override
  String get filterUnplayed => 'Sin escuchar';

  @override
  String get episodeFeedEmpty => 'Ningún episodio coincide con este filtro';

  @override
  String get podcastFilterUpNext => 'A continuación';

  @override
  String get podcastFilterNew => 'Nuevos';

  @override
  String get settingsPodcastTab => 'Pestaña Podcasts';

  @override
  String get settingsPodcastTabDesc =>
      'Da a una biblioteca de podcasts su propia pestaña en la barra inferior';

  @override
  String get settingsPodcastTabLibrary => 'Biblioteca de la pestaña Podcasts';

  @override
  String get settingsStatsTab => 'Pestaña Estadísticas';

  @override
  String get settingsStatsTabDesc =>
      'Mantén Estadísticas en la barra inferior. Desactívala para ganar espacio en pantallas pequeñas';

  @override
  String get settingsOpenStats => 'Abrir estadísticas';

  @override
  String get liquidGlassNavLabel => 'Liquid Glass';

  @override
  String get liquidGlassNavSubtitle =>
      'Cristal de iOS en la barra de pestañas, las píldoras de la biblioteca y los avisos';

  @override
  String get materialExpressiveLabel => 'Material 3 Expressive';

  @override
  String get materialExpressiveSubtitle =>
      'Formas divertidas en la barra de pestañas, el botón de reproducción y los interruptores';

  @override
  String get settingsMergeImpliedByPodcastTab =>
      'Siempre activo mientras la pestaña Podcasts esté activada';

  @override
  String get settingsEpisodeNotifs => 'Ajustes de notificaciones';

  @override
  String get settingsEpisodeNotifsDesc =>
      'Nuevos episodios de podcasts, próximos lanzamientos de libros y notificaciones de BookOrbit, comprobados en segundo plano';

  @override
  String get notifIntervalOff => 'Desactivado';

  @override
  String notifIntervalMinutes(int n) {
    return 'Cada $n minutos';
  }

  @override
  String get notifIntervalHour => 'Cada hora';

  @override
  String notifIntervalHours(int n) {
    return 'Cada $n horas';
  }

  @override
  String get settingsBatteryUnrestricted =>
      'Permitir uso de batería sin restricciones';

  @override
  String get settingsBatteryUnrestrictedDesc =>
      'Evita que el sistema pause las comprobaciones en segundo plano en algunos móviles';

  @override
  String get appShellPressBackToExit => 'Pulsa atrás otra vez para salir';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get sectionAppearance => 'Apariencia';

  @override
  String get appIconLabel => 'Icono de la app';

  @override
  String get appIconClassic => 'Clásico';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconLight => 'Claro';

  @override
  String get appIconTeal => 'Turquesa';

  @override
  String get appIconBlue => 'Azul';

  @override
  String get appIconSky => 'Cielo';

  @override
  String get appIconPurple => 'Morado';

  @override
  String get appIconPink => 'Rosa';

  @override
  String get appIconRed => 'Rojo';

  @override
  String get appIconOrange => 'Naranja';

  @override
  String get appIconYellow => 'Amarillo';

  @override
  String get appIconGreen => 'Verde';

  @override
  String get appIconFailed => 'No se ha podido cambiar el icono';

  @override
  String get appIconAndroidNote =>
      'Tu lanzador puede tardar un poco en mostrar el nuevo icono, y quizá tengas que volver a añadir el acceso directo de Karbook a la pantalla de inicio.';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystemDefault => 'Predeterminado del sistema';

  @override
  String get languageHelpTranslateInvite =>
      '¿Quieres ayudar a traducir Karbook a tu idioma?';

  @override
  String get themeLabel => 'Tema';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeOled => 'OLED';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeAuto => 'Auto';

  @override
  String get colorSourceLabel => 'Origen del color';

  @override
  String get colorSourceCoverDescription =>
      'Los colores de la app siguen la portada del libro en reproducción';

  @override
  String get colorSourceWallpaperDescription =>
      'Los colores de la app siguen tu fondo de pantalla';

  @override
  String get colorSourceWallpaper => 'Fondo de pantalla';

  @override
  String get colorSourceNowPlaying => 'En reproducción';

  @override
  String get colorSourceDynamic => 'Dinámico';

  @override
  String get colorSourceManual => 'Manual';

  @override
  String get colorSourceManualDescription =>
      'Usa un color fijo que elijas abajo';

  @override
  String get colorSourceCustom => 'Personalizado';

  @override
  String get useColorEverywhereLabel => 'Usar este color en todas partes';

  @override
  String get useColorEverywhereSubtitle =>
      'Aplica tu color también a las fichas de libros y a la tarjeta del reproductor, en lugar del de cada portada';

  @override
  String get flatBackgroundLabel => 'Fondo liso';

  @override
  String get flatBackgroundSubtitle =>
      'Sin resplandor tras las páginas. Negro puro en modo oscuro para pantallas OLED.';

  @override
  String get appStyleLabel => 'Páginas de la app';

  @override
  String get appStyleGlow => 'Resplandor';

  @override
  String get appStyleTonal => 'Tonal';

  @override
  String get appStyleFlat => 'Liso';

  @override
  String get appStyleGlowDescription =>
      'Páginas grises con un suave resplandor de color arriba';

  @override
  String get appStyleTonalDescription =>
      'Páginas, barras y paneles toman el color';

  @override
  String get tonalStrengthLabel => 'Intensidad tonal';

  @override
  String get windowBackground => 'Fondo de la ventana';

  @override
  String get windowBackgroundSubtitle =>
      'Lo que se ve tras la barra lateral, la barra de título y la barra de reproducción';

  @override
  String get windowBackgroundSolid => 'Sólido';

  @override
  String get windowBackgroundMica => 'Mica';

  @override
  String get windowBackgroundFrosted => 'Esmerilado';

  @override
  String get popupLook => 'Ventanas emergentes y paneles';

  @override
  String get popupLookSubtitle =>
      'El esmerilado difumina lo que hay tras las ventanas emergentes, la barra lateral y la cabecera de la biblioteca';

  @override
  String get einkModeLabel => 'Modo tinta electrónica';

  @override
  String get einkModeSubtitle =>
      'Blanco y negro de alto contraste sin animaciones, para pantallas de tinta electrónica';

  @override
  String get einkModeIntroBody =>
      'Pensado para pantallas de tinta electrónica. La app pasa a un diseño plano en blanco y negro con alto contraste, se desactivan las animaciones, la tarjeta de reproducción pierde el fondo y la conexión en vivo con el servidor se apaga para ahorrar batería. La reproducción y el progreso se sincronizan como siempre. Tus ajustes de apariencia se guardan y vuelven al desactivarlo.';

  @override
  String get einkModeIntroConfirm => 'Activar';

  @override
  String get backgroundIntensityLabel => 'Intensidad del fondo';

  @override
  String get startScreenLabel => 'Pantalla de inicio';

  @override
  String get startScreenSubtitle => 'Qué pestaña se abre al iniciar la app';

  @override
  String get startScreenHome => 'Inicio';

  @override
  String get startScreenLibrary => 'Biblioteca';

  @override
  String get startScreenAbsorb => 'En curso';

  @override
  String get startScreenStats => 'Estadísticas';

  @override
  String get animationsLabel => 'Animaciones';

  @override
  String get animationsDefault => 'Predeterminadas';

  @override
  String get animationsFaster => 'Más rápidas';

  @override
  String get animationsOff => 'Desactivadas';

  @override
  String get animationsDefaultSubtitle =>
      'Las páginas se deslizan y las tarjetas crecen y giran';

  @override
  String get animationsFasterSubtitle =>
      'Los mismos movimientos en la mitad de tiempo, aprox.';

  @override
  String get animationsOffSubtitle => 'Todo se abre y cambia al instante';

  @override
  String get hapticFeedback => 'Respuesta háptica';

  @override
  String get hapticFeedbackOnSubtitle =>
      'Un leve toque de respuesta al pulsar o arrastrar';

  @override
  String get hapticFeedbackOffSubtitle => 'Sin vibración al pulsar o arrastrar';

  @override
  String get rectangleBookCovers => 'Portadas rectangulares';

  @override
  String get progressTextSize => 'Tamaño del texto de progreso';

  @override
  String get rectangleBookCoversOnSubtitle =>
      'Las portadas se muestran en proporción de libro 2:3';

  @override
  String get rectangleBookCoversOffSubtitle => 'Las portadas son cuadradas';

  @override
  String get coverSize => 'Tamaño de portada';

  @override
  String get coverSizeSubtitle =>
      'Cuántas portadas caben a lo ancho de la cuadrícula';

  @override
  String get coverSizeSmall => 'Pequeño';

  @override
  String get coverSizeMedium => 'Mediano';

  @override
  String get coverSizeLarge => 'Grande';

  @override
  String get sectionAbsorbingCards => 'Tarjetas de En curso';

  @override
  String get fullScreenPlayer => 'Reproductor a pantalla completa';

  @override
  String get fullScreenPlayerOnSubtitle =>
      'Sí: los libros se abren a pantalla completa al reproducirlos';

  @override
  String get fullScreenPlayerOffSubtitle =>
      'No: se reproducen en la vista de tarjeta';

  @override
  String get fullBookScrubber => 'Barra de todo el libro';

  @override
  String get fullBookScrubberOnSubtitle =>
      'Sí: control deslizante para moverte por todo el libro';

  @override
  String get fullBookScrubberOffSubtitle => 'No: solo barra de progreso';

  @override
  String get cardScrubbers => 'Barras de progreso';

  @override
  String get cardScrubbersBoth => 'Ambas';

  @override
  String get cardScrubbersChapter => 'Capítulo';

  @override
  String get cardScrubbersLocked => 'Bloqueadas';

  @override
  String get cardScrubbersBothSubtitle =>
      'Puedes avanzar en las barras de libro y capítulo';

  @override
  String get cardScrubbersChapterSubtitle =>
      'Solo puedes avanzar en la barra de capítulo';

  @override
  String get cardScrubbersLockedSubtitle =>
      'Se muestra el progreso sin poder avanzar';

  @override
  String get bookBarChapterMarks => 'Marcas de capítulo';

  @override
  String get bookBarChapterMarksSubtitle =>
      'Muestra dónde termina cada capítulo en la barra del libro';

  @override
  String get cardControlShapes => 'Formas en los controles';

  @override
  String get cardControlShapesSubtitle =>
      'Pone una forma tras los botones de salto y capítulo de la tarjeta';

  @override
  String get cardTitleUnderCover => 'Título bajo la portada';

  @override
  String get cardTitleUnderCoverSubtitle =>
      'Muestra el título y el autor en la tarjeta, bajo la portada';

  @override
  String get chapterButtonsOnBar => 'Botones de capítulo en la barra';

  @override
  String get chapterButtonsOnBarSubtitle =>
      'Pone capítulo anterior y siguiente en los extremos de la barra de capítulo';

  @override
  String get chapterButtonsOnBarHint => 'Haz sitio a los botones de salto';

  @override
  String get chapterButtonsOnBarHintSubtitle =>
      'Los botones de capítulo pueden ir en los extremos de la barra de capítulo';

  @override
  String get chapterButtonsOnBarHintAction => 'Moverlos';

  @override
  String get speedAdjustedTime => 'Tiempo según la velocidad';

  @override
  String get speedAdjustedTimeOnSubtitle =>
      'Sí: todos los tiempos reflejan la velocidad de reproducción';

  @override
  String get speedAdjustedTimeOffSubtitle =>
      'No: se muestra la duración real del audio';

  @override
  String get buttonLayout => 'Disposición de botones';

  @override
  String get buttonLayoutSubtitle =>
      'Cómo se colocan los botones de acción en la tarjeta';

  @override
  String get whenAbsorbed => 'Al terminar';

  @override
  String get whenAbsorbedInfoTitle => 'Al terminar';

  @override
  String get whenAbsorbedInfoContent =>
      'Controla qué pasa con una tarjeta de En curso al terminar un libro o episodio.\n\nLas tarjetas terminadas se quitan automáticamente de la pantalla En curso.';

  @override
  String get whenAbsorbedSubtitle =>
      'Qué pasa con la tarjeta al terminar un libro o episodio';

  @override
  String get whenAbsorbedShowOverlay => 'Mostrar superposición';

  @override
  String get whenAbsorbedAutoRelease => 'Quitar automáticamente';

  @override
  String get mergeLibraries => 'En curso unificado';

  @override
  String get mergeLibrariesInfoTitle => 'En curso unificado';

  @override
  String get mergeLibrariesInfoContent =>
      'Si está activado, En curso muestra y pone en cola juntos los libros y episodios de podcast de todas las bibliotecas. Si está desactivado, la página y la cola manual se limitan a la biblioteca o tipo de contenido actual.';

  @override
  String get mergeLibrariesOnSubtitle =>
      'Muestra y encola juntos los elementos de todas las bibliotecas';

  @override
  String get mergeLibrariesOffSubtitle =>
      'Limita la página y la cola manual a la biblioteca actual';

  @override
  String get queueMode => 'Modo de cola';

  @override
  String get queueModeInfoTitle => 'Modo de cola';

  @override
  String get queueModeInfoOff => 'Desactivado';

  @override
  String get queueModeInfoOffDesc =>
      'La reproducción se detiene al terminar el libro o episodio actual.';

  @override
  String get queueModeInfoManual => 'Cola manual';

  @override
  String get queueModeInfoManualDesc =>
      'Los elementos de En curso son tu cola manual. Al terminar uno, suena el siguiente sin terminar. Usa Añadir a En curso en un libro o episodio y reordénalo en el panel Cola.';

  @override
  String get queueModeOff => 'No';

  @override
  String get queueModeManual => 'Manual';

  @override
  String get queueModeAuto => 'Auto';

  @override
  String get queueModePlaylist => 'Lista';

  @override
  String get queueModeCollection => 'Colección';

  @override
  String get queueModeInfoPlaylist => 'Cola de lista de reproducción';

  @override
  String get queueModeInfoPlaylistDesc =>
      'Reproduce en orden los elementos de la lista elegida, saltando los ya terminados. Se detiene al final de la lista.';

  @override
  String get queuePlaylistPickerTitle => 'Elige una lista de reproducción';

  @override
  String get queuePlaylistNone => 'Ninguna lista seleccionada';

  @override
  String queuePlaylistActiveLabel(String name) {
    return 'Lista: $name';
  }

  @override
  String get queueModePlaylistHint =>
      'Inicia una cola abriendo una lista de reproducción en la página de inicio.';

  @override
  String get exit => 'Salir';

  @override
  String upNext(String label) {
    return 'A continuación: $label';
  }

  @override
  String get nothingUpNext => 'No hay nada a continuación';

  @override
  String get showUpNextLabel => 'Mostrar A continuación en la página En curso';

  @override
  String get openSeries => 'Abrir serie';

  @override
  String get openPlaylist => 'Abrir lista';

  @override
  String get openCollection => 'Abrir colección';

  @override
  String get playlistPlayAction => 'Reproducir lista';

  @override
  String get playlistAllFinished => 'Todo terminado';

  @override
  String get queueModeBooks => 'Libros';

  @override
  String get queueModePodcasts => 'Podcasts';

  @override
  String get autoDownloadQueue => 'Descargar la cola automáticamente';

  @override
  String get autoDownloadThisSeriesLabel =>
      'Descargar esta serie automáticamente';

  @override
  String get autoDownloadThisShowLabel =>
      'Descargar este podcast automáticamente';

  @override
  String get autoDownloadThisPlaylistLabel =>
      'Descargar esta lista automáticamente';

  @override
  String get autoDownloadThisCollectionLabel =>
      'Descargar esta colección automáticamente';

  @override
  String autoDownloadQueueOnSubtitle(int count) {
    return 'Mantener descargados los próximos $count elementos';
  }

  @override
  String get autoDownloadQueueOffSubtitle => 'No: solo descargas manuales';

  @override
  String get sectionPlayback => 'Reproducción';

  @override
  String get sectionMediaControls => 'Controles multimedia';

  @override
  String get defaultSpeed => 'Velocidad predeterminada';

  @override
  String get defaultSpeedSubtitle =>
      'Los libros nuevos empiezan a esta velocidad; cada libro recuerda la suya';

  @override
  String get skipBack => 'Retroceder';

  @override
  String get skipForward => 'Avanzar';

  @override
  String get iosLockScreenSkipHint =>
      'La pantalla de bloqueo solo dibuja los números para los que iOS tiene icono (5, 10, 15, 30, 45, 60, 75, 90). Con otros valores el botón muestra +, pero salta lo que hayas configurado.';

  @override
  String get longSkipButtons => 'Botones de salto largo';

  @override
  String get longSkipButtonsOnSubtitle =>
      'Sí: el reproductor muestra un segundo par de salto mayor';

  @override
  String get longSkipButtonsOffSubtitle =>
      'No: solo los botones de salto normales';

  @override
  String get longSkipBack => 'Retroceso largo';

  @override
  String get longSkipForward => 'Avance largo';

  @override
  String get coverShapeDefault => 'Predeterminada';

  @override
  String get coverShapeSquare => 'Cuadrada';

  @override
  String get coverShapeRectangle => 'Rectangular';

  @override
  String get coverShapeLabel => 'Forma de portada';

  @override
  String get showSubtitles => 'Mostrar subtítulos';

  @override
  String get showSubtitlesOnSubtitle =>
      'Los subtítulos aparecen bajo los títulos en la biblioteca y en inicio';

  @override
  String get showSubtitlesOffSubtitle =>
      'No: subtítulos solo en la ficha del libro';

  @override
  String get subtitleVisibilityLabel => 'Subtítulos';

  @override
  String get subtitleVisibilityDefault => 'Predeterminado';

  @override
  String get subtitleVisibilityShow => 'Mostrar';

  @override
  String get subtitleVisibilityHide => 'Ocultar';

  @override
  String currentLibrarySettingsTitle(String name) {
    return 'Biblioteca actual: $name';
  }

  @override
  String get currentLibrarySkipOverride => 'Saltos personalizados';

  @override
  String get currentLibrarySkipOverrideOnSubtitle =>
      'Sí: esta biblioteca usa sus propios saltos';

  @override
  String get currentLibrarySkipOverrideOffSubtitle =>
      'No: esta biblioteca usa los saltos globales';

  @override
  String get currentLibrarySpeedOverride => 'Velocidad predeterminada propia';

  @override
  String get currentLibrarySpeedOverrideOnSubtitle =>
      'Sí: los elementos nuevos de esta biblioteca empiezan a su propia velocidad';

  @override
  String get currentLibrarySpeedOverrideOffSubtitle =>
      'No: los elementos nuevos de esta biblioteca empiezan a la velocidad global';

  @override
  String get currentLibrarySpeed => 'Velocidad predeterminada';

  @override
  String get currentLibrarySkipBack => 'Retroceder';

  @override
  String get currentLibrarySkipForward => 'Avanzar';

  @override
  String get chapterProgressInNotification =>
      'Progreso del capítulo en notificación y Android Auto';

  @override
  String get chapterProgressOnSubtitle =>
      'Sí: la notificación y Android Auto muestran el progreso del capítulo';

  @override
  String get chapterProgressOffSubtitle =>
      'No: muestran el progreso de todo el libro';

  @override
  String get chapterProgressInNotificationIos =>
      'Progreso del capítulo en pantalla de bloqueo y CarPlay';

  @override
  String get chapterProgressOnSubtitleIos =>
      'Sí: la pantalla de bloqueo y CarPlay muestran el progreso del capítulo';

  @override
  String get chapterProgressInNowPlayingBar =>
      'Progreso del capítulo en la barra de reproducción';

  @override
  String get chapterProgressInNowPlayingBarOnSubtitle =>
      'Sí: el reproductor inferior muestra el progreso del capítulo';

  @override
  String get chapterProgressInNowPlayingBarOffSubtitle =>
      'No: el reproductor inferior muestra el progreso de todo el libro';

  @override
  String get nowPlayingText => 'Texto de reproducción';

  @override
  String get nowPlayingTextSubtitle =>
      'Elige qué muestran los controles multimedia en cada línea';

  @override
  String get nowPlayingTopLine => 'Línea superior';

  @override
  String get nowPlayingSecondLine => 'Segunda línea';

  @override
  String get nowPlayingNotShown => 'No se muestra';

  @override
  String get nowPlayingTopLineRequired =>
      'La línea superior necesita al menos un elemento';

  @override
  String get nowPlayingPieceChapter => 'Capítulo';

  @override
  String get nowPlayingPieceTitle => 'Título del libro';

  @override
  String get nowPlayingPieceNarrator => 'Narrador';

  @override
  String get nowPlayingPieceSeries => 'Serie';

  @override
  String get nowPlayingPiecePercent => 'Porcentaje del libro';

  @override
  String get nowPlayingPieceChapterNumber => 'Número de capítulo';

  @override
  String get nowPlayingPieceTimeLeft => 'Tiempo restante';

  @override
  String nowPlayingChapterNumber(int number, int total) {
    return 'Cap. $number/$total';
  }

  @override
  String nowPlayingTimeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get bookDockBadgePending => 'Pendiente';

  @override
  String get bookDockBadgeExtracting => 'Leyendo archivo';

  @override
  String get bookDockBadgeFetching => 'Buscando';

  @override
  String get bookDockBadgeError => 'Error';

  @override
  String get bookDockNeedsReview => 'Requiere revisión';

  @override
  String get bookDockNoMatch => 'Sin coincidencia';

  @override
  String get bookDockApplied => 'Aplicado';

  @override
  String get bookDockNotApplied => 'Datos encontrados sin usar';

  @override
  String get bookDockNoDestination => 'Sin destino';

  @override
  String get bookDockNoAuthor => 'Sin autor aún';

  @override
  String get bookDockLookUpAgain => 'Buscar de nuevo';

  @override
  String get bookDockLookingUp => 'Buscando datos de nuevo';

  @override
  String get bookDockLookUpFailed => 'No se han podido buscar los datos';

  @override
  String get bookDockProposedChanges => 'Cambios propuestos';

  @override
  String get bookDockNoChanges => 'Aún no se han encontrado datos en internet';

  @override
  String get bookDockStillReading =>
      'El servidor aún está leyendo este archivo';

  @override
  String get bookDockRoleBook => 'Libro';

  @override
  String get bookDockRoleCover => 'Portada';

  @override
  String get bookDockRoleMetadata => 'Metadatos';

  @override
  String get bookDockRoleExtra => 'Extra';

  @override
  String get bookDockFieldTitle => 'Título';

  @override
  String get bookDockFieldSubtitle => 'Subtítulo';

  @override
  String get bookDockFieldAuthors => 'Autores';

  @override
  String get bookDockFieldSeries => 'Serie';

  @override
  String get bookDockFieldPublisher => 'Editorial';

  @override
  String get bookDockFieldYear => 'Año';

  @override
  String get bookDockFieldLanguage => 'Idioma';

  @override
  String get bookDockFieldIsbn => 'ISBN';

  @override
  String bookDockMatch(int percent) {
    return '$percent% de coincidencia';
  }

  @override
  String bookDockFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String bookDockGoesTo(String library) {
    return 'Va a $library';
  }

  @override
  String bookDockChangedFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campos',
      one: '1 campo',
    );
    return '$_temp0';
  }

  @override
  String bookDockFilesInEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos en esta entrada',
      one: 'Archivo de esta entrada',
    );
    return '$_temp0';
  }

  @override
  String bookDockAdded(String date) {
    return 'Añadido el $date';
  }

  @override
  String get bookDockAddToLibrary => 'Añadir a la biblioteca';

  @override
  String bookDockBulkFiled(int count, String library) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos añadidos a $library',
      one: '1 archivo añadido a $library',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkFiledSome(int added, int total, String library) {
    return 'Añadidos $added de $total a $library';
  }

  @override
  String bookDockBulkUsedFound(int used, int total) {
    return 'Datos encontrados usados en $used de $total';
  }

  @override
  String bookDockBulkLookingUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buscando datos de $count archivos',
      one: 'Buscando datos de 1 archivo',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkRemoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se borrarán $count archivos del servidor.',
      one: 'Se borrará 1 archivo del servidor.',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos eliminados de Book Dock',
      one: '1 archivo eliminado de Book Dock',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkRemovedSome(int removed, int total) {
    return 'Eliminados $removed de $total de Book Dock';
  }

  @override
  String get bookDockUseFound => 'Usar datos encontrados';

  @override
  String get bookDockRemoveTitle => '¿Eliminar de Book Dock?';

  @override
  String get bookDockRemoveFailed => 'No se ha podido eliminar este archivo';

  @override
  String get bookDockPickLibrary => '¿A qué biblioteca lo añado?';

  @override
  String get bookDockNoLibraries =>
      'Tu cuenta no puede añadir libros a ninguna biblioteca';

  @override
  String get bookDockFileFailed =>
      'No se ha podido añadir este archivo a la biblioteca';

  @override
  String get bookDockDuplicateBody =>
      'Ya hay un archivo con este nombre en esa biblioteca. ¿Eliminarlo de Book Dock?';

  @override
  String get bookDockDetailsUpdated => 'Datos actualizados';

  @override
  String get bookDockUseFoundFailed => 'No hay datos encontrados que usar';

  @override
  String bookDockRemoveBody(String title) {
    return 'Se borrará $title del servidor.';
  }

  @override
  String bookDockRemoved(String title) {
    return '$title eliminado de Book Dock';
  }

  @override
  String bookDockFiled(String title, String library) {
    return '$title añadido a $library';
  }

  @override
  String bookDockFileFailedReason(String reason) {
    return 'No se ha podido añadir este archivo: $reason';
  }

  @override
  String bookDockDuplicateTitle(String library) {
    return 'Ya está en $library';
  }

  @override
  String get bomatchSearchAll => 'Buscar en todas las fuentes';

  @override
  String get bomatchSearching => 'Buscando...';

  @override
  String get bomatchSearchFailed =>
      'No se han podido buscar coincidencias. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get bomatchNoResults => 'No hay coincidencias';

  @override
  String get bomatchStrong => 'Coincidencias claras';

  @override
  String get bomatchPossible => 'Posibles coincidencias';

  @override
  String get bomatchSourceTimeout => 'sin respuesta';

  @override
  String get bomatchSourceBusy => 'ocupada';

  @override
  String get bomatchSourceFailed => 'con error';

  @override
  String get bomatchLinked => 'Vinculado';

  @override
  String get bomatchSameIsbn => 'Mismo ISBN';

  @override
  String get bomatchFewDetails => 'Pocos datos';

  @override
  String get bomatchBack => 'Todos los resultados';

  @override
  String get bomatchFillEmpty => 'Rellenar vacíos';

  @override
  String get bomatchTakeAll => 'Coger todo';

  @override
  String get bomatchOnlyDifferences => 'Solo diferencias';

  @override
  String get bomatchNow => 'Actual';

  @override
  String get bomatchEmpty => 'Vacío';

  @override
  String get bomatchKindNew => 'Nuevo';

  @override
  String get bomatchKindChange => 'Cambio';

  @override
  String get bomatchKindSmall => 'Cambio menor';

  @override
  String get bomatchKindSame => 'Igual';

  @override
  String get bomatchKindNone => 'No está en el resultado';

  @override
  String get bomatchKeep => 'Mantener';

  @override
  String get bomatchUse => 'Usar';

  @override
  String get bomatchMerge => 'Combinar';

  @override
  String get bomatchReplace => 'Reemplazar';

  @override
  String get bomatchUseThis => 'Usar este';

  @override
  String get bomatchChosen => 'Elegido';

  @override
  String bomatchOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros más',
      one: '1 libro más',
    );
    return '$_temp0';
  }

  @override
  String bomatchChanged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios',
      one: '1 cambio',
    );
    return '$_temp0';
  }

  @override
  String bomatchNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevos',
      one: '1 nuevo',
    );
    return '$_temp0';
  }

  @override
  String bomatchApply(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aplicar $count cambios',
      one: 'Aplicar 1 cambio',
      zero: 'Aplicar',
    );
    return '$_temp0';
  }

  @override
  String bomatchOtherSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fuentes más',
      one: '1 fuente más',
    );
    return '$_temp0';
  }

  @override
  String bomatchFrom(String source) {
    return 'De $source';
  }

  @override
  String get breqTitle => 'Peticiones de libros';

  @override
  String get breqTabRequest => 'Pedir un libro';

  @override
  String get breqTabMine => 'Mis peticiones';

  @override
  String get breqTabAll => 'Todas las peticiones';

  @override
  String get breqNoAccess =>
      'Tu cuenta no puede pedir libros en este servidor.';

  @override
  String get breqTitleHint => 'Título del libro';

  @override
  String get breqAuthorHint => 'Autor';

  @override
  String get breqKindAudiobook => 'Audiolibro';

  @override
  String get breqKindEbook => 'Ebook';

  @override
  String get breqKindComic => 'Cómic';

  @override
  String get breqSearch => 'Buscar';

  @override
  String get breqSearching => 'Buscando...';

  @override
  String get breqSearchFailed =>
      'No se ha podido buscar. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get breqSearchPrompt =>
      'Busca un libro que aún no esté en la biblioteca para pedirlo.';

  @override
  String get breqNoResults => 'No se han encontrado libros';

  @override
  String get breqInLibrary => 'En tu biblioteca';

  @override
  String get breqYouAsked => 'Ya lo has pedido';

  @override
  String get breqSomeoneAsked => 'Ya lo ha pedido otra persona';

  @override
  String get breqView => 'Ver';

  @override
  String get breqRequest => 'Pedir';

  @override
  String get breqRequested => 'Pedido';

  @override
  String get breqAddMeToo => 'Apuntarme';

  @override
  String get breqLibrary => 'Biblioteca';

  @override
  String get breqLibraryApprover => 'Que decida quien apruebe';

  @override
  String get breqLibraryChoose => 'Elige una biblioteca';

  @override
  String get breqNote => 'Nota para quien apruebe';

  @override
  String get breqNoteHint => 'Cualquier cosa útil sobre esta petición';

  @override
  String get breqAutoApproved => 'Tus peticiones se aprueban al momento.';

  @override
  String get breqSubmitted => 'Petición enviada';

  @override
  String get breqJoined => 'Te has sumado a la petición existente';

  @override
  String get breqFailed => 'No se ha podido enviar la petición';

  @override
  String get breqStatusPending => 'Pendiente';

  @override
  String get breqStatusApproved => 'Aprobada';

  @override
  String get breqStatusRejected => 'Rechazada';

  @override
  String get breqStatusCancelled => 'Cancelada';

  @override
  String get breqStatusSearching => 'Buscando';

  @override
  String get breqStatusGrabbed => 'Release encontrada';

  @override
  String get breqStatusDownloading => 'Descargando';

  @override
  String get breqStatusImporting => 'Importando';

  @override
  String get breqStatusNeedsReview => 'Requiere revisión';

  @override
  String get breqStatusAvailable => 'Disponible';

  @override
  String get breqStatusFailed => 'Fallida';

  @override
  String get breqWaitingApproval => 'Esperando aprobación';

  @override
  String get breqWaitingRelease => 'Esperando a que se elija una release';

  @override
  String get breqLookingForRelease => 'Buscando una release';

  @override
  String get breqStartingDownload => 'Iniciando la descarga';

  @override
  String get breqAddingToLibrary => 'Añadiendo a la biblioteca';

  @override
  String get breqWaitingCheck => 'Esperando una revisión manual';

  @override
  String get breqReady => 'Listo en tu biblioteca';

  @override
  String get breqSomethingWrong => 'Algo ha ido mal';

  @override
  String get breqShowHidden => 'Mostrar ocultas';

  @override
  String get yirShareWeek => 'Comparte tu semana';

  @override
  String get yirShareMonth => 'Comparte tu mes';

  @override
  String get yirShareYear => 'Comparte tu año';

  @override
  String get yirTotalTime => 'Tiempo total';

  @override
  String get yirDailyAverage => 'Media diaria';

  @override
  String get yirSessions => 'Sesiones';

  @override
  String get yirParts => 'Qué incluye';

  @override
  String get yirPartsHint => 'Arrastra para cambiar el orden';

  @override
  String get yirNumbers => 'Cifras';

  @override
  String get yirChart => 'Gráfico';

  @override
  String get yirHowManyBooks => 'Cuántos libros';

  @override
  String get yirBackground => 'Fondo';

  @override
  String get yirBackgroundColor => 'Color';

  @override
  String get yirBackgroundCover => 'Portada';

  @override
  String get yirBackgroundPlain => 'Liso';

  @override
  String get yirOwnTitle => 'Tu propio título';

  @override
  String get yirBookOrder => 'Orden de los libros';

  @override
  String get yirOrderTime => 'Más tiempo';

  @override
  String get yirOrderRating => 'Tu valoración';

  @override
  String get yirOrderMine => 'Mi orden';

  @override
  String get yirArrangeBooks => 'Ordenar libros';

  @override
  String get yirArrangeHint => 'Arrastra tus favoritos arriba';

  @override
  String get yirMoveToTop => 'Mover arriba';

  @override
  String get yirShareStats => 'Comparte tus estadísticas';

  @override
  String get yirWeek => 'Semana';

  @override
  String get yirMonth => 'Mes';

  @override
  String get yirYear => 'Año';

  @override
  String get yirPastWeek => 'Últimos 7 días';

  @override
  String get yirPastMonth => 'Últimos 30 días';

  @override
  String get yirPastYear => 'Últimos 12 meses';

  @override
  String get yirWeekInReview => 'Resumen de la semana';

  @override
  String get yirMonthInReview => 'Resumen del mes';

  @override
  String get yirLayoutDays => 'Días';

  @override
  String get yirTopDay => 'Día más activo';

  @override
  String get yirBooks => 'Libros';

  @override
  String get yirLoadFailedHere => 'No se han podido cargar tus estadísticas';

  @override
  String get yirNothingHere => 'Aún no hay nada en estas fechas';

  @override
  String yirBooksCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesListened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutos escuchados',
      one: 'minuto escuchado',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesRead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutos leídos',
      one: 'minuto leído',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesBoth(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutos de escucha y lectura',
      one: 'minuto de escucha y lectura',
    );
    return '$_temp0';
  }

  @override
  String get yirLayout => 'Diseño';

  @override
  String get yirLayoutHighlights => 'Destacados';

  @override
  String get yirLayoutCovers => 'Portadas';

  @override
  String get yirLayoutTopBooks => 'Mejores libros';

  @override
  String get yirLayoutMonths => 'Meses';

  @override
  String get yirShape => 'Forma';

  @override
  String get yirShapeSquare => 'Cuadrada';

  @override
  String get yirShapeTall => 'Alta';

  @override
  String get yirColor => 'Color';

  @override
  String get yirColorApp => 'Color de la app';

  @override
  String get yirLightBackground => 'Fondo claro';

  @override
  String get yirShow => 'Mostrar';

  @override
  String get yirShowSplit => 'Reparto de escucha y lectura';

  @override
  String get yirShowMark => 'Nombre de Karbook';

  @override
  String get yirCount => 'Contar';

  @override
  String get yirCountAll => 'Todo';

  @override
  String get yirCountListening => 'Escucha';

  @override
  String get yirCountReading => 'Lectura';

  @override
  String get yirCountPodcasts => 'Contar podcasts';

  @override
  String get yirShortBooks => 'Excluir libros cortos';

  @override
  String get yirShortBooksHelp =>
      'Se excluyen los libros con menos tiempo que este.';

  @override
  String get yirShortOff => 'Incluir todos';

  @override
  String get yirHoursListened => 'horas escuchadas';

  @override
  String get yirHoursRead => 'horas leídas';

  @override
  String get yirHoursBoth => 'horas de escucha y lectura';

  @override
  String get yirBooksFinished => 'Libros terminados';

  @override
  String get yirDaysActive => 'Días activos';

  @override
  String get yirLongestStreak => 'Racha más larga';

  @override
  String get yirTopMonth => 'Mejor mes';

  @override
  String get yirListened => 'Escuchado';

  @override
  String get yirTopAuthors => 'Autores principales';

  @override
  String get yirTopBook => 'Libro principal';

  @override
  String get yirBooksListened => 'Libros escuchados';

  @override
  String get yirTopNarrator => 'Narrador principal';

  @override
  String get yirLongestFinished => 'Terminado más largo';

  @override
  String get yirShare => 'Compartir';

  @override
  String get yirSavePicture => 'Guardar imagen';

  @override
  String get yirSaved => 'Guardado en Descargas';

  @override
  String get yirPictureFailed => 'No se ha podido crear la imagen';

  @override
  String get yirMissingWeeks =>
      'Algunas semanas no se han cargado, así que los tiempos pueden quedarse cortos.';

  @override
  String yirUnderMinutes(int n) {
    return 'Menos de $n min';
  }

  @override
  String yirUnderHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Menos de $n horas',
      one: 'Menos de 1 hora',
    );
    return '$_temp0';
  }

  @override
  String yirDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String yirBooksFinishedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n libros terminados',
      one: '1 libro terminado',
    );
    return '$_temp0';
  }

  @override
  String yirDurH(int h) {
    return '$h h';
  }

  @override
  String yirDurHM(int h, int m) {
    return '$h h $m min';
  }

  @override
  String yirDurM(int m) {
    return '$m min';
  }

  @override
  String get breqSort => 'Ordenar';

  @override
  String get breqSortStatus => 'Por estado';

  @override
  String get breqSortDate => 'Por fecha';

  @override
  String get breqHidden => 'Ocultas';

  @override
  String get breqMineEmpty => 'Aún no has pedido ningún libro.';

  @override
  String get breqAllEmpty => 'Aún no hay peticiones.';

  @override
  String get breqLoadFailed => 'No se han podido cargar las peticiones.';

  @override
  String get breqLoadMore => 'Cargar más';

  @override
  String get breqApprove => 'Aprobar';

  @override
  String get breqReject => 'Rechazar';

  @override
  String get breqCancel => 'Cancelar petición';

  @override
  String get breqHide => 'Ocultar de mi lista';

  @override
  String get breqUnhide => 'Mostrar en mi lista';

  @override
  String get breqLeave => 'Abandonar petición';

  @override
  String get breqDelete => 'Borrar petición';

  @override
  String get breqOpenBook => 'Abrir libro';

  @override
  String get breqInLibraryAction => 'Ya está en la biblioteca';

  @override
  String get breqInLibraryTitle => 'Ya está en la biblioteca';

  @override
  String get breqInLibraryBody =>
      'Elige el libro que cubre esta petición. La petición se cierra y se detiene cualquier descarga asociada.';

  @override
  String get breqInLibraryNothing => 'No se han encontrado libros';

  @override
  String get breqInLibraryConfirm => 'Cerrar petición';

  @override
  String get breqInLibraryToast => 'Petición cerrada';

  @override
  String get breqCancelConfirm =>
      '¿Cancelar esta petición? La descarga en curso también se detendrá.';

  @override
  String get breqDeleteConfirm =>
      '¿Borrar esta petición? No se puede deshacer.';

  @override
  String get breqRejectTitle => 'Rechazar petición';

  @override
  String get breqRejectReason => 'Motivo (opcional)';

  @override
  String get breqApproveTitle => 'Aprobar petición';

  @override
  String get breqApproveLibraryNeeded =>
      'Elige la biblioteca a la que irá este libro.';

  @override
  String get breqApprovedToast => 'Petición aprobada';

  @override
  String get breqRejectedToast => 'Petición rechazada';

  @override
  String get breqCancelledToast => 'Petición cancelada';

  @override
  String get breqHiddenToast => 'Oculta de tu lista';

  @override
  String get breqRestoredToast => 'De vuelta en tu lista';

  @override
  String get breqDeletedToast => 'Petición borrada';

  @override
  String get breqLeftToast => 'Has abandonado esta petición';

  @override
  String get breqActionFailed => 'No se ha podido actualizar la petición';

  @override
  String get breqFactRequestedBy => 'Pedido por';

  @override
  String get breqFactRequestedOn => 'Pedido el';

  @override
  String get breqFactLibrary => 'Biblioteca';

  @override
  String get breqFactDecidedBy => 'Decidido por';

  @override
  String get breqFactNote => 'Nota de quien lo pide';

  @override
  String get breqFactDecisionNote => 'Nota de la decisión';

  @override
  String get breqFactAlsoWanted => 'También lo quiere';

  @override
  String get breqLibraryCta => 'Pedir un libro';

  @override
  String get breqSettingsSubtitle =>
      'Pide libros que aún no estén en la biblioteca';

  @override
  String get navHoldBookRequests => 'Peticiones de libros';

  @override
  String breqLibraryDefault(String library) {
    return 'Predeterminada ($library)';
  }

  @override
  String breqFailedReason(String reason) {
    return 'No se ha podido enviar la petición: $reason';
  }

  @override
  String breqBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String breqDownloadingPercent(int percent) {
    return 'Descargando, $percent%';
  }

  @override
  String breqAddedTo(String library) {
    return 'Añadido a $library';
  }

  @override
  String breqRejectedWithNote(String note) {
    return 'Rechazada: $note';
  }

  @override
  String breqFailedWithReason(String reason) {
    return 'Fallida: $reason';
  }

  @override
  String breqRequestedBy(String name) {
    return 'Pedido por $name';
  }

  @override
  String breqActionFailedReason(String reason) {
    return 'No se ha podido actualizar la petición: $reason';
  }

  @override
  String breqFooterCta(String query) {
    return 'Pedir \"$query\"';
  }

  @override
  String breqCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peticiones',
      one: '1 petición',
      zero: 'Sin peticiones',
    );
    return '$_temp0';
  }

  @override
  String get breqFindRelease => 'Buscar una release';

  @override
  String get breqTryAnotherRelease => 'Probar otra release';

  @override
  String get breqApproveAndFind => 'Aprobar y buscar release';

  @override
  String get breqReviewButton => 'Revisar descarga';

  @override
  String get breqStopDownload => 'Detener descarga';

  @override
  String get breqStopDownloadConfirm =>
      '¿Detener esta descarga? La petición vuelve a aprobada para poder elegir otra release.';

  @override
  String get breqDiscardImport => 'Descartar descarga';

  @override
  String get breqDiscardConfirm =>
      '¿Descartar esta descarga? La petición se marca como fallida y se puede reintentar con otra release.';

  @override
  String get breqFileAnyway => 'Añadir a la biblioteca';

  @override
  String get breqFiledToast => 'Añadido a la biblioteca';

  @override
  String get breqDiscardedToast => 'Descarga descartada';

  @override
  String get breqStoppedToast => 'Descarga detenida';

  @override
  String get breqGrabTitle => '¿Descargar esta release?';

  @override
  String get breqGrab => 'Descargar';

  @override
  String get breqGrabbed => 'Descarga iniciada';

  @override
  String get breqGrabFailed => 'No se ha podido iniciar esa descarga';

  @override
  String get breqReleaseVipWarning =>
      'Este tracker solo permite descargarlo a cuentas VIP.';

  @override
  String get breqReleaseNoBookFile =>
      'Esta release no tiene ningún archivo de libro que BookOrbit pueda añadir a una biblioteca.';

  @override
  String get breqReleaseCheckFailed =>
      'No se ha podido comprobar el contenido de esta release. Inténtalo de nuevo o elige otra.';

  @override
  String get breqCheckingRelease => 'Comprobando los archivos...';

  @override
  String get breqSearchAgain => 'Buscar de nuevo';

  @override
  String get breqSearchTerms => 'Términos de búsqueda';

  @override
  String get breqIsbnHint => 'Déjalo vacío para buscar por título y autor';

  @override
  String get breqSearchingIndexers =>
      'Buscando en tus indexadores. Puede tardar hasta un minuto.';

  @override
  String get breqReleasesFailed => 'No se han podido buscar releases.';

  @override
  String get breqNoSourcesSetUp =>
      'No hay fuentes de búsqueda configuradas en BookOrbit.';

  @override
  String get breqNoSourcesOn =>
      'Todas las fuentes de búsqueda están desactivadas en BookOrbit.';

  @override
  String get breqNoSourceCarries =>
      'Ninguna de tus fuentes de búsqueda ofrece este tipo de libro.';

  @override
  String get breqNoReleases =>
      'No se han encontrado releases. Prueba otros términos de búsqueda.';

  @override
  String get breqFromCache => 'de una búsqueda reciente';

  @override
  String get breqIndexerUnauthorized => 'error de acceso';

  @override
  String get breqIndexerThrottled => 'ocupado';

  @override
  String get breqIndexerTimeout => 'sin respuesta';

  @override
  String get breqIndexerUnreachable => 'inaccesible';

  @override
  String get breqIndexerNoMedium => 'no ofrece este tipo';

  @override
  String get breqIndexerError => 'con error';

  @override
  String get breqSortBest => 'Mejor coincidencia';

  @override
  String get breqSortSeeders => 'Seeders';

  @override
  String get breqSortSize => 'Tamaño';

  @override
  String get breqSortNewest => 'Más recientes';

  @override
  String get breqFreeleech => 'Freeleech';

  @override
  String get breqVipOnly => 'Solo VIP';

  @override
  String get breqAlreadyGrabbed => 'Ya descargada';

  @override
  String get breqReasonIsbn => 'ISBN';

  @override
  String get breqReasonTitle => 'Título';

  @override
  String get breqReasonAuthor => 'Autor';

  @override
  String get breqReasonUnknownFormat => 'Formato desconocido';

  @override
  String get breqReasonExpectedSize => 'Tamaño';

  @override
  String get breqReasonSuspiciousSize => 'Tamaño inusual';

  @override
  String get breqReasonFreeleech => 'Freeleech';

  @override
  String get breqReasonSeveralBooks => 'Varios libros';

  @override
  String get breqReviewTitle => 'Descarga pendiente de revisión';

  @override
  String get breqReviewFailed =>
      'No se han podido cargar los datos de la descarga.';

  @override
  String get breqReviewDockGone =>
      'Los archivos descargados ya no están en Book Dock.';

  @override
  String get breqReviewNoLibrary =>
      'Esta petición no tiene biblioteca a la que añadir el libro.';

  @override
  String breqGrabFailedReason(String reason) {
    return 'No se ha podido iniciar esa descarga: $reason';
  }

  @override
  String breqReleaseCheckFailedReason(String reason) {
    return 'No se ha podido comprobar el contenido de esta release: $reason';
  }

  @override
  String breqReleasesFailedReason(String reason) {
    return 'No se han podido buscar releases: $reason';
  }

  @override
  String breqReviewFailedReason(String reason) {
    return 'No se han podido cargar los datos de la descarga: $reason';
  }

  @override
  String breqReleaseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count releases',
      one: '1 release',
      zero: 'Sin releases',
    );
    return '$_temp0';
  }

  @override
  String breqFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String breqReviewFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String breqSeeders(int seeders, int leechers) {
    return '$seeders seeders, $leechers leechers';
  }

  @override
  String breqScore(int score) {
    return 'Puntuación $score';
  }

  @override
  String breqReasonPreferredFormat(String format) {
    return '$format preferido';
  }

  @override
  String breqReasonFormat(String format) {
    return '$format';
  }

  @override
  String breqReasonSeeders(String count) {
    return '$count seeders';
  }

  @override
  String breqReviewScore(int score, int threshold) {
    return 'Puntuación de coincidencia $score. Las descargas con $threshold o más se añaden solas.';
  }

  @override
  String breqReviewRequested(String value) {
    return 'Pedido: $value';
  }

  @override
  String breqReviewImported(String value) {
    return 'Descargado: $value';
  }

  @override
  String get breqKindBoth => 'Ambos';

  @override
  String get breqEbookLibrary => 'Biblioteca de ebooks';

  @override
  String get breqAudiobookLibrary => 'Biblioteca de audiolibros';

  @override
  String get breqRequestBoth => 'Pedir ambos';

  @override
  String get breqAddMeToBoth => 'Apuntarme a ambos';

  @override
  String get breqRequestEbook => 'Pedir ebook';

  @override
  String get breqRequestAudiobook => 'Pedir audiolibro';

  @override
  String get breqAddMeEbook => 'Apuntarme a la petición del ebook';

  @override
  String get breqAddMeAudiobook => 'Apuntarme a la petición del audiolibro';

  @override
  String get breqPairSubmitted => 'Has pedido el ebook y el audiolibro';

  @override
  String get breqPairOneJoined =>
      'Has pedido ambos. Uno ya estaba en marcha, así que te has sumado a esa petición';

  @override
  String get breqJoinedBoth => 'Te has sumado a ambas peticiones';

  @override
  String get breqJoinsOwned =>
      'Pedido. Se unirá a la copia que ya hay en tu biblioteca';

  @override
  String get speedBookmarkInControls =>
      'Velocidad y marcador en controles multimedia';

  @override
  String get speedBookmarkOnSubtitle =>
      'Sí: la notificación muestra velocidad y marcador; el salto de capítulo sigue en Android Auto';

  @override
  String get speedBookmarkOffSubtitle =>
      'No: la notificación muestra el salto de capítulo; velocidad y marcador siguen en Android Auto';

  @override
  String get lockSeekBar => 'Bloquear barra de avance';

  @override
  String get lockSeekBarOnSubtitle =>
      'Sí: la barra de la notificación, la pantalla de bloqueo y el coche muestra el progreso pero no se puede arrastrar';

  @override
  String get lockSeekBarOffSubtitle =>
      'No: arrastra la barra de la notificación, la pantalla de bloqueo y el coche para moverte';

  @override
  String get autoRewindOnResume => 'Retroceder al reanudar';

  @override
  String autoRewindOnSubtitle(String min, String max) {
    return 'Sí: de ${min}s a ${max}s según la duración de la pausa';
  }

  @override
  String get autoRewindOffSubtitle => 'No';

  @override
  String get rewindRange => 'Rango de retroceso';

  @override
  String get rewindAfterPausedFor => 'Retroceder tras una pausa de';

  @override
  String get rewindAnyPause => 'Cualquier pausa';

  @override
  String get rewindAlwaysLabel => 'Siempre';

  @override
  String get rewindAlwaysDescription =>
      'Retrocede cada vez que reanudas, incluso tras interrupciones breves';

  @override
  String rewindAfterDescription(String seconds) {
    return 'Solo retrocede si la pausa dura $seconds segundos o más';
  }

  @override
  String get chapterBarrier => 'Límite de capítulo';

  @override
  String get chapterBarrierSubtitle =>
      'No retroceder más allá del inicio del capítulo actual';

  @override
  String get rewindInstant => 'Al instante';

  @override
  String rewindPause(String duration) {
    return 'Pausa de $duration';
  }

  @override
  String get rewindNoRewind => 'sin retroceso';

  @override
  String rewindSeconds(String seconds) {
    return 'retroceso de ${seconds}s';
  }

  @override
  String get sectionSleepTimer => 'Temporizador de apagado';

  @override
  String get sleep => 'Dormir';

  @override
  String get sleepTimer => 'Temporizador de apagado';

  @override
  String get shakeDuringSleepTimer => 'Agitar durante el temporizador';

  @override
  String get shakeOff => 'No';

  @override
  String get shakeAddTime => 'Añadir tiempo';

  @override
  String get shakeReset => 'Reiniciar';

  @override
  String get shakeAdds => 'Agitar añade';

  @override
  String get sleepAddAmount => 'Tiempo que se añade';

  @override
  String shakeAddsValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get shakeSensitivity => 'Sensibilidad al agitar';

  @override
  String get shakeSensitivityVeryLow => 'Muy baja';

  @override
  String get shakeSensitivityLow => 'Baja';

  @override
  String get shakeSensitivityMedium => 'Media';

  @override
  String get shakeSensitivityHigh => 'Alta';

  @override
  String get shakeSensitivityVeryHigh => 'Muy alta';

  @override
  String get buttonDuringSleepTimer =>
      'Botón de auriculares al final del temporizador';

  @override
  String get buttonDuringSleepTimerHint =>
      'En los últimos momentos, una pulsación reinicia el temporizador en vez de pausar. La doble pulsación sigue saltando.';

  @override
  String get resetTimerOnPause => 'Reiniciar temporizador al pausar';

  @override
  String get resetTimerOnPauseOnSubtitle =>
      'El temporizador vuelve a la duración completa al reanudar';

  @override
  String get resetTimerOnPauseOffSubtitle =>
      'El temporizador sigue donde se quedó';

  @override
  String get fadeVolumeBeforeSleep => 'Bajar volumen antes de apagar';

  @override
  String get fadeVolumeOnSubtitle =>
      'Baja el volumen poco a poco en los últimos 30 segundos';

  @override
  String get fadeVolumeOffSubtitle =>
      'La reproducción se detiene de golpe al acabar el temporizador';

  @override
  String get autoSleepTimer => 'Temporizador automático';

  @override
  String autoSleepTimerOnSubtitle(String start, String end, int duration) {
    return '$start - $end - $duration min';
  }

  @override
  String get autoSleepTimerOffSubtitle =>
      'Activa un temporizador de apagado automáticamente en una franja horaria';

  @override
  String get windowStart => 'Inicio de la franja';

  @override
  String get windowEnd => 'Fin de la franja';

  @override
  String get timerDuration => 'Duración del temporizador';

  @override
  String get timer => 'Temporizador';

  @override
  String get endOfChapter => 'Fin del capítulo';

  @override
  String startMinTimer(int minutes) {
    return 'Iniciar temporizador de $minutes min';
  }

  @override
  String sleepAfterChapters(int count, String label) {
    return 'Apagar tras $count $label';
  }

  @override
  String get addMoreTime => 'Añadir más tiempo';

  @override
  String get cancelTimer => 'Cancelar temporizador';

  @override
  String chaptersLeftCount(int count) {
    return 'Quedan $count cap.';
  }

  @override
  String chaptersShortCount(int count) {
    return '$count cap.';
  }

  @override
  String get sectionDownloadsAndStorage => 'Descargas y almacenamiento';

  @override
  String get downloadOverWifiOnly => 'Red para descargas';

  @override
  String get downloadOverWifiOnSubtitle => 'Solo Wi-Fi';

  @override
  String get downloadOverWifiOffSubtitle => 'Cualquier conexión';

  @override
  String get autoDownloadOnWifi => 'Descargar los libros que empieces';

  @override
  String get autoDownloadOnWifiInfoTitle => 'Descargar los libros que empieces';

  @override
  String get autoDownloadOnWifiInfoContent =>
      'Al empezar a escuchar un libro en streaming, se descarga entero en segundo plano para tenerlo sin conexión sin iniciar tú la descarga. Estas descargas siguen el ajuste Red para descargas de arriba, así que elige Cualquier conexión si quieres que usen también los datos móviles.';

  @override
  String get autoDownloadOnWifiOnSubtitle =>
      'Los libros en streaming se descargan solos en segundo plano';

  @override
  String get autoDownloadOnWifiOffSubtitle => 'No';

  @override
  String get concurrentDownloads => 'Descargas simultáneas';

  @override
  String get autoDownload => 'Descarga automática';

  @override
  String get autoDownloadSubtitle =>
      'Actívala por serie, podcast, lista o colección desde su ficha';

  @override
  String get autoDownloadEnabledFor => 'Activada para';

  @override
  String get autoDownloadEnabledForNone => 'Nada todavía';

  @override
  String get autoDownloadSourceUnnamed => 'Sin cargar aún';

  @override
  String get keepNext => 'Mantener siguientes';

  @override
  String get keepNextInfoTitle => 'Mantener siguientes';

  @override
  String get keepNextInfoContent =>
      'Número de elementos que se mantienen descargados, incluido el que estás escuchando. Por ejemplo, \"Mantener siguientes 3\" conserva el libro actual y los 2 siguientes de esa serie, podcast, lista o colección. Se aplica a todas las descargas automáticas que actives.';

  @override
  String get deleteAbsorbedDownloads => 'Borrar descargas terminadas';

  @override
  String get deleteAbsorbedDownloadsInfoTitle => 'Borrar descargas terminadas';

  @override
  String get deleteAbsorbedDownloadsInfoContent =>
      'Si está activado, los libros o episodios descargados se borran automáticamente de este dispositivo al terminarlos en Karbook. Terminar un elemento en la web o en otro dispositivo no borrará aquí su descarga, salvo que actives También al terminar en otro sitio.';

  @override
  String get deleteAbsorbedOnSubtitle =>
      'Los elementos terminados se eliminan para ahorrar espacio';

  @override
  String get deleteAbsorbedOffSubtitle =>
      'No: se conservan las descargas terminadas';

  @override
  String get downloadLocation => 'Ubicación de descarga';

  @override
  String get storageUsed => 'Almacenamiento usado';

  @override
  String storageUsedByDownloads(String size) {
    return '$size ocupados por descargas';
  }

  @override
  String storageFreeOfTotal(String free, String total) {
    return '$free libres de $total';
  }

  @override
  String get manageDownloads => 'Gestionar descargas';

  @override
  String get streamingCache => 'Caché de streaming';

  @override
  String get streamingCacheInfoTitle => 'Caché de streaming';

  @override
  String get streamingCacheInfoContent =>
      'Guarda en disco el audio en streaming para no volver a descargarlo si retrocedes o repites partes. La caché se gestiona sola: al llegar al límite se borran los archivos más antiguos. Es independiente de los libros descargados por completo.';

  @override
  String get streamingCacheOff => 'Desactivada';

  @override
  String get streamingCacheOffSubtitle => 'No: el audio se reproduce sin caché';

  @override
  String streamingCacheOnSubtitle(int size) {
    return '$size MB: el audio reciente se guarda en caché';
  }

  @override
  String get clearCache => 'Vaciar caché';

  @override
  String get streamingCacheCleared => 'Caché de streaming vaciada';

  @override
  String get sectionLibrary => 'Biblioteca';

  @override
  String get hideEbookOnlyTitles => 'Ocultar títulos solo en eBook';

  @override
  String get hideEbookOnlyOnSubtitle =>
      'Los libros sin archivos de audio se ocultan';

  @override
  String get hideEbookOnlyOffSubtitle => 'No: se muestran todos los elementos';

  @override
  String get audibleRatings => 'Valoraciones de Audible';

  @override
  String get audibleRatingsOnSubtitle =>
      'Sí: la ficha del libro muestra la valoración de Audible';

  @override
  String get audibleRatingsOffSubtitle =>
      'No: sin consultas a Audible ni estrellas';

  @override
  String get homeCardsOpenDetails => 'Abrir ficha desde Inicio';

  @override
  String get homeCardsOpenDetailsOnSubtitle =>
      'Al tocar una tarjeta de Continuar escuchando o Seguir leyendo se abre su ficha';

  @override
  String get homeCardsOpenDetailsOffSubtitle =>
      'Al tocar una tarjeta de Continuar escuchando o Seguir leyendo sigues donde lo dejaste';

  @override
  String get showGoodreadsButton => 'Mostrar botón de Goodreads';

  @override
  String get showGoodreadsOnSubtitle =>
      'La ficha del libro muestra un enlace a Goodreads';

  @override
  String get showGoodreadsOffSubtitle => 'No: botón de Goodreads oculto';

  @override
  String get sectionPermissions => 'Permisos';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get notificationsSubtitle =>
      'Para el progreso de descargas y los controles de reproducción';

  @override
  String get notificationsAlreadyEnabled =>
      'Las notificaciones ya están activadas';

  @override
  String get unrestrictedBattery => 'Batería sin restricciones';

  @override
  String get unrestrictedBatterySubtitle =>
      'Evita que Android cierre la reproducción en segundo plano';

  @override
  String get batteryAlreadyUnrestricted =>
      'La batería ya no tiene restricciones';

  @override
  String get sectionIssuesAndSupport => 'Problemas y soporte';

  @override
  String get bugsAndFeatureRequests => 'Errores y sugerencias';

  @override
  String get bugsAndFeatureRequestsSubtitle => 'Abre una incidencia en GitHub';

  @override
  String get joinDiscord => 'Unirse a Discord';

  @override
  String get joinDiscordSubtitle => 'Comunidad, ayuda y novedades';

  @override
  String get contact => 'Contacto';

  @override
  String get contactSubtitle => 'Enviar información del dispositivo por correo';

  @override
  String get enableLogging => 'Activar registros';

  @override
  String get enableLoggingOnSubtitle =>
      'Sí: se están guardando registros (reinicia para aplicar)';

  @override
  String get enableLoggingOffSubtitle => 'No: no se guardan registros';

  @override
  String get loggingEnabledSnackbar =>
      'Registros activados: reinicia la app para empezar a guardarlos';

  @override
  String get loggingDisabledSnackbar =>
      'Registros desactivados: reinicia la app para dejar de guardarlos';

  @override
  String get sendLogs => 'Exportar registros';

  @override
  String get sendLogsSubtitle =>
      'Descarga o comparte el archivo .txt de registros';

  @override
  String failedToShare(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get clearLogs => 'Borrar registros';

  @override
  String get logsCleared => 'Registros borrados';

  @override
  String get clearLogsQuestion => '¿Borrar registros?';

  @override
  String get clearLogsContent =>
      'No se puede deshacer. Envíalos antes si crees que los necesitarás.';

  @override
  String get sectionAdvanced => 'Avanzado';

  @override
  String get localServer => 'Servidor local';

  @override
  String get localServerInfoTitle => 'Servidor local';

  @override
  String get localServerInfoContent =>
      'Si tienes tu servidor Audiobookshelf en casa, puedes indicar aquí una URL local/LAN. Karbook cambiará automáticamente a la conexión local, más rápida, cuando detecte que estás en tu red, y volverá a la URL remota cuando estés fuera.';

  @override
  String get localServerOnConnectedSubtitle =>
      'Conectado por el servidor local';

  @override
  String get localServerOnRemoteSubtitle =>
      'Activado: usando el servidor remoto';

  @override
  String get localServerOffSubtitle =>
      'Cambiar automáticamente a un servidor LAN en tu Wi-Fi de casa';

  @override
  String get localServerUrlLabel => 'URL del servidor local';

  @override
  String get localServerUrlHint => 'http://192.168.1.100:13378';

  @override
  String get localServerUrlSetSnackbar =>
      'URL local guardada: se conectará automáticamente cuando estés en tu red';

  @override
  String get disableAudioFocus => 'Desactivar foco de audio';

  @override
  String get disableAudioFocusInfoTitle => 'Foco de audio';

  @override
  String get disableAudioFocusInfoContent =>
      'Por defecto, Android da el \"foco\" de audio a una sola app: cuando Karbook reproduce, el resto del audio (música, vídeos) se pausa. Si desactivas el foco de audio, Karbook sonará a la vez que otras apps. Las llamadas seguirán pausando la reproducción.';

  @override
  String get disableAudioFocusOnSubtitle =>
      'Sí: suena junto a otro audio (se pausa con las llamadas)';

  @override
  String get disableAudioFocusOffSubtitle =>
      'No: el resto del audio se pausa cuando suena Karbook';

  @override
  String get restartRequired => 'Es necesario reiniciar';

  @override
  String get restartRequiredContent =>
      'El cambio del foco de audio requiere un reinicio completo. ¿Cerrar la app ahora?';

  @override
  String get closeApp => 'Cerrar app';

  @override
  String get trustAllCertificates => 'Confiar en todos los certificados';

  @override
  String get trustAllCertificatesInfoTitle => 'Certificados autofirmados';

  @override
  String get mp3IndexSeeking => 'Búsqueda indexada en MP3';

  @override
  String get mp3IndexSeekingInfoTitle => 'Búsqueda indexada en MP3';

  @override
  String get mp3IndexSeekingInfoContent =>
      'Actívalo solo si tienes MP3 que no saltan a la posición correcta. La imprecisión suele deberse a MP3 con bitrate variable (VBR). La búsqueda indexada crea un mapa de tiempo exacto según se lee el archivo, así que saltar cerca del final de un MP3 grande puede tardar un poco, sobre todo en streaming, porque hay que leer el archivo hasta ese punto. Se aplica la próxima vez que empiece un libro o episodio de podcast.';

  @override
  String get mp3IndexSeekingOnSubtitle => 'Sí: saltos exactos en MP3 VBR';

  @override
  String get mp3IndexSeekingOffSubtitle => 'No: saltos normales';

  @override
  String get trustAllCertificatesInfoContent =>
      'Actívalo si tu servidor Audiobookshelf usa un certificado autofirmado o una CA raíz propia. Al activarlo, Karbook no verificará los certificados TLS en ninguna conexión. Actívalo solo si confías en tu red.';

  @override
  String get trustAllCertificatesOnSubtitle =>
      'Sí: se aceptan todos los certificados';

  @override
  String get trustAllCertificatesOffSubtitle =>
      'No: solo se aceptan certificados de confianza';

  @override
  String get supportTheDev => 'Apoya al desarrollador';

  @override
  String get buyMeACoffee => 'Invítame a un café';

  @override
  String appVersionFormat(String version) {
    return 'Karbook v$version';
  }

  @override
  String betaLabel(int number) {
    return 'Beta $number';
  }

  @override
  String appVersionWithServerFormat(String version, String serverVersion) {
    return 'Karbook v$version  -  Servidor $serverVersion';
  }

  @override
  String get backupAndRestore => 'Copia de seguridad y restauración';

  @override
  String get backupAndRestoreSubtitle =>
      'Guarda o restaura todos tus ajustes en un archivo';

  @override
  String get backUp => 'Hacer copia';

  @override
  String get restore => 'Restaurar';

  @override
  String get allBookmarks => 'Todos los marcadores';

  @override
  String get allBookmarksSubtitle => 'Ver los marcadores de todos los libros';

  @override
  String get switchAccount => 'Cambiar de cuenta';

  @override
  String get addAccount => 'Añadir cuenta';

  @override
  String get logOut => 'Cerrar sesión';

  @override
  String get includeLoginInfoTitle => '¿Incluir datos de acceso?';

  @override
  String get includeLoginInfoContent =>
      '¿Quieres incluir en la copia las credenciales de todas tus cuentas guardadas?\n\nAsí es fácil restaurar en un dispositivo nuevo, pero el archivo contendrá tus tokens de autenticación.';

  @override
  String get noSettingsOnly => 'No, solo ajustes';

  @override
  String get yesIncludeAccounts => 'Sí, incluir cuentas';

  @override
  String get backupSavedWithAccounts => 'Copia guardada (con cuentas)';

  @override
  String get backupSavedSettingsOnly => 'Copia guardada (solo ajustes)';

  @override
  String backupFailed(String error) {
    return 'Error al hacer la copia: $error';
  }

  @override
  String get restoreBackupTitle => '¿Restaurar copia de seguridad?';

  @override
  String get restoreBackupContent =>
      'Todos tus ajustes actuales se sustituirán por los de la copia.';

  @override
  String fromAbsorbVersion(String version) {
    return 'De Karbook v$version';
  }

  @override
  String restoreAccountsChip(int count) {
    return '$count cuenta(s)';
  }

  @override
  String restoreBookmarksChip(int count) {
    return 'Marcadores de $count libro(s)';
  }

  @override
  String get restoreCustomHeadersChip => 'Cabeceras personalizadas';

  @override
  String get invalidBackupFile => 'Archivo de copia de seguridad no válido';

  @override
  String get settingsRestoredSuccessfully =>
      'Ajustes restaurados correctamente';

  @override
  String restoreFailed(String error) {
    return 'Error al restaurar: $error';
  }

  @override
  String get logOutTitle => '¿Cerrar sesión?';

  @override
  String get logOutContent =>
      'Se cerrará tu sesión. Tus descargas seguirán en este dispositivo.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get changePasswordTitle => 'Cambiar contraseña';

  @override
  String get changePasswordSubtitle =>
      'Actualiza tu contraseña de Audiobookshelf de forma segura';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get confirmNewPassword => 'Confirma la nueva contraseña';

  @override
  String get passwordChangeEffect =>
      'Al cambiar la contraseña se cierran tus otras sesiones de Audiobookshelf. Este dispositivo sigue conectado.';

  @override
  String get passwordFieldsRequired => 'Rellena todos los campos de contraseña';

  @override
  String get passwordsDoNotMatch => 'Las nuevas contraseñas no coinciden';

  @override
  String get passwordChanged =>
      'Contraseña cambiada. Se han desconectado los demás dispositivos.';

  @override
  String get passwordInvalid => 'La contraseña actual no es correcta';

  @override
  String get passwordChangeUnsupported =>
      'Esta versión del servidor no permite cambiar la contraseña de forma segura en Karbook';

  @override
  String get passwordChangeFailed => 'No se ha podido cambiar la contraseña';

  @override
  String get otherUserPasswordResetWarning =>
      'Al cambiar esta contraseña, se cerrará la sesión del usuario en todos sus dispositivos.';

  @override
  String get manageSessionsTitle => 'Dispositivos conectados';

  @override
  String get manageSessionsSubtitle =>
      'Revisa y elimina sesiones de Audiobookshelf';

  @override
  String get sessionsCurrent => 'Este dispositivo';

  @override
  String get sessionsUnknownDevice => 'Dispositivo desconocido';

  @override
  String sessionsLastActive(String date) {
    return 'Última actividad: $date';
  }

  @override
  String get sessionsNone => 'No hay sesiones activas';

  @override
  String get sessionsLoadMore => 'Cargar más';

  @override
  String get sessionsUnsupported =>
      'La gestión de sesiones requiere Audiobookshelf 2.36 o posterior.';

  @override
  String get sessionsLoadFailed =>
      'No se han podido cargar los dispositivos conectados';

  @override
  String get sessionsLegacyNotice =>
      'Este inicio de sesión no tiene sesión de renovación, así que Karbook no puede identificar este dispositivo en la lista.';

  @override
  String get sessionsRemove => 'Cerrar sesión del dispositivo';

  @override
  String get sessionsRemoveTitle => '¿Cerrar sesión en este dispositivo?';

  @override
  String get sessionsRemoveContent =>
      'Se elimina su sesión de renovación. El acceso actual puede seguir funcionando hasta que caduque ese token de corta duración.';

  @override
  String get sessionsRemoved => 'Sesión cerrada en el dispositivo';

  @override
  String get sessionsRemoveFailed =>
      'No se ha podido cerrar la sesión en ese dispositivo';

  @override
  String get sessionsSignOutAll => 'Cerrar sesión en todos';

  @override
  String get sessionsSignOutAllTitle => '¿Cerrar sesión en todas partes?';

  @override
  String get sessionsSignOutAllContent =>
      'Se eliminan todas las sesiones de renovación, incluida la de este dispositivo. Los tokens de acceso actuales pueden funcionar hasta que caduquen.';

  @override
  String podcastScheduleServerTime(String timeZone) {
    return 'La programación usa la hora del servidor ($timeZone)';
  }

  @override
  String get podcastScheduleServerTimeUnknown =>
      'La programación usa la hora del servidor';

  @override
  String get editServerAddressTitle => 'Editar dirección del servidor';

  @override
  String editServerAddressSubtitle(String username) {
    return 'Actualiza la dirección para $username. Úsalo si ha cambiado la dirección de tu servidor: es el mismo servidor con otra URL. Se conservan tus estadísticas y descargas.';
  }

  @override
  String get editServerAddressField => 'Dirección del servidor';

  @override
  String get editServerAddressUpdated => 'Dirección del servidor actualizada';

  @override
  String get editServerAddressFailed =>
      'No se ha podido actualizar la dirección del servidor';

  @override
  String get editServerAddressAction => 'Editar dirección del servidor';

  @override
  String get editServerConnectionTitle => 'Editar conexión al servidor';

  @override
  String editServerConnectionSubtitle(String username) {
    return 'Actualiza la dirección del servidor y las cabeceras personalizadas de $username. Se conservan tus estadísticas y descargas.';
  }

  @override
  String get editServerConnectionAction => 'Editar conexión al servidor';

  @override
  String get editServerConnectionUpdated => 'Conexión al servidor actualizada';

  @override
  String get editServerConnectionFailed =>
      'No se ha podido actualizar la conexión al servidor';

  @override
  String get editCustomHeadersDescription =>
      'Para túneles de Cloudflare o proxies inversos. Estas cabeceras solo se aplican a esta cuenta guardada.';

  @override
  String get removeAccountAction => 'Eliminar cuenta';

  @override
  String get removeAccountTitle => '¿Eliminar cuenta?';

  @override
  String removeAccountContent(String username, String server) {
    return '¿Eliminar $username en $server de las cuentas guardadas?\n\nPuedes volver a añadirla iniciando sesión de nuevo.';
  }

  @override
  String get switchAccountTitle => '¿Cambiar de cuenta?';

  @override
  String switchAccountContent(String username, String server) {
    return '¿Cambiar a $username en $server?\n\nSe detendrá la reproducción actual y la app se recargará con los datos de la otra cuenta.';
  }

  @override
  String get switchButton => 'Cambiar';

  @override
  String get downloadLocationSheetTitle => 'Ubicación de descarga';

  @override
  String get downloadLocationSheetSubtitle =>
      'Elige dónde se guardan los audiolibros';

  @override
  String get currentLocation => 'Ubicación actual';

  @override
  String get existingDownloadsWarning =>
      'Las descargas existentes se quedan donde están. Solo las nuevas usan la nueva ruta.';

  @override
  String get chooseFolder => 'Elegir carpeta';

  @override
  String get openFolder => 'Abrir carpeta';

  @override
  String get chooseDownloadFolder => 'Elegir carpeta de descargas';

  @override
  String get storagePermissionDenied =>
      'Permiso de almacenamiento denegado permanentemente: actívalo en los ajustes de la app';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get storagePermissionRequired =>
      'Se necesita permiso de almacenamiento para usar ubicaciones de descarga personalizadas';

  @override
  String get cannotWriteToFolder =>
      'No se puede escribir en esa carpeta: elige otra ubicación o concede acceso a archivos en los ajustes del sistema';

  @override
  String downloadLocationSetTo(String label) {
    return 'Ubicación de descarga: $label';
  }

  @override
  String get resetToDefault => 'Restablecer valores predeterminados';

  @override
  String get resetToDefaultStorage =>
      'Restablecer almacenamiento predeterminado';

  @override
  String legacyDownloadsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count descargas están en una carpeta personalizada antigua que ya no se puede abrir. Vuelve a descargarlas o descarta este aviso.',
      one:
          '1 descarga está en una carpeta personalizada antigua que ya no se puede abrir. Vuelve a descargarla o descarta este aviso.',
    );
    return '$_temp0';
  }

  @override
  String get redownload => 'Volver a descargar';

  @override
  String get redownloadStarted => 'Descargando de nuevo';

  @override
  String get dismiss => 'Descartar';

  @override
  String get tipsAndHiddenFeatures => 'Trucos y funciones ocultas';

  @override
  String get tipsSubtitle => 'Saca todo el partido a Karbook';

  @override
  String get adminTitle => 'Administración del servidor';

  @override
  String get adminTasksTitle => 'Actividad del servidor';

  @override
  String adminTasksRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas en curso',
      one: '1 tarea en curso',
    );
    return '$_temp0';
  }

  @override
  String get adminTasksRecent => 'Actividad reciente del servidor';

  @override
  String get adminTasksEmpty => 'No hay tareas en curso en el servidor';

  @override
  String adminTaskScanSummary(int added, int updated, int missing) {
    return '$added añadidos - $updated actualizados - $missing no encontrados';
  }

  @override
  String get adminServer => 'Servidor';

  @override
  String get adminVersion => 'Versión';

  @override
  String get adminUsers => 'Usuarios';

  @override
  String get adminOnline => 'En línea';

  @override
  String get adminBackup => 'Copia de seguridad';

  @override
  String get adminPurgeCache => 'Purgar caché';

  @override
  String get adminManage => 'Gestionar';

  @override
  String adminUsersSubtitle(int userCount, int onlineCount) {
    return '$userCount cuentas - $onlineCount en línea';
  }

  @override
  String get adminPodcasts => 'Podcasts';

  @override
  String get adminPodcastsSubtitle => 'Buscar, añadir y gestionar programas';

  @override
  String get adminScan => 'Escanear';

  @override
  String get adminScanning => 'Escaneando...';

  @override
  String get adminMatchAll => 'Identificar todo';

  @override
  String get adminMatching => 'Identificando...';

  @override
  String get adminMatchAllTitle => '¿Identificar todos los elementos?';

  @override
  String adminMatchAllContent(String name) {
    return '¿Buscar metadatos para todos los elementos de $name? Puede tardar un rato.';
  }

  @override
  String adminScanStarted(String name) {
    return 'Escaneo iniciado en $name';
  }

  @override
  String get adminBackupCreated => 'Copia de seguridad creada';

  @override
  String get adminBackupFailed => 'Error al crear la copia de seguridad';

  @override
  String get adminCachePurged => 'Caché purgada';

  @override
  String get adminRmab => 'ReadMeABook';

  @override
  String get adminRmabSubtitle => 'Abrir en la app';

  @override
  String get adminRmabAdd => 'Añadir integración con ReadMeABook';

  @override
  String get adminRmabUrlTitle => 'URL de ReadMeABook';

  @override
  String get adminRmabUrlHelp =>
      'Pega tu URL con el token de acceso. Genéralo en RMAB, Admin, Users.';

  @override
  String get adminRmabUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get adminRmabInvalidUrl => 'Introduce una URL http(s) válida';

  @override
  String get adminRmabSaved => 'ReadMeABook guardado';

  @override
  String get adminRmabRemoved => 'ReadMeABook eliminado';

  @override
  String get adminRmabReload => 'Recargar';

  @override
  String get adminRmabLoadFailed =>
      'No se ha podido cargar ReadMeABook. Revisa la URL.';

  @override
  String get adminRmabConnected => 'Conectado';

  @override
  String get adminRmabAskAdmin =>
      'Pide una URL de acceso al administrador del servidor';

  @override
  String get adminRmabUrlHelpUser =>
      'Pide una URL de acceso al administrador del servidor. Se genera en RMAB > Admin > Users.';

  @override
  String get adminRmabSettingsInfo =>
      'ReadMeABook es un servicio autoalojado para solicitar y descargar audiolibros. El administrador del servidor tiene que instalarlo y configurarlo.';

  @override
  String get rmabConfigTitle => 'Conectar ReadMeABook';

  @override
  String get rmabConfigExplainerAdmin =>
      'ReadMeABook es un servicio autoalojado para solicitar audiolibros. Genera un token de API en RMAB, en Admin Dashboard > Settings > API, y pega abajo la URL del servidor y el token. Karbook no aloja ni descarga contenido, solo envía solicitudes a tu servidor.';

  @override
  String get rmabConfigExplainerUser =>
      'ReadMeABook es un servicio autoalojado para solicitar audiolibros. Pide al administrador del servidor la URL de RMAB y un token de API. Karbook no aloja ni descarga contenido, solo envía solicitudes a tu servidor.';

  @override
  String get rmabConfigLearnMore => 'Más información sobre ReadMeABook';

  @override
  String get rmabConfigBaseUrlLabel => 'URL del servidor RMAB';

  @override
  String get rmabConfigBaseUrlHint => 'https://rmab.example.com';

  @override
  String get rmabConfigTokenLabel => 'Token de API';

  @override
  String get rmabConfigTokenHint => 'rmab_...';

  @override
  String get rmabConfigLegacyUrlLabel => 'URL de acceso a la web (opcional)';

  @override
  String get rmabConfigLegacyUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get rmabConfigLegacyUrlHelp =>
      'Pega tu URL de acceso automático para que \'Abrir en el navegador\' entre con la sesión iniciada. Déjalo en blanco para usar el inicio de sesión normal.';

  @override
  String get rmabConfigHeadersHelp =>
      'Cabeceras adicionales que se envían con cada petición a ReadMeABook, para proxies inversos como Cloudflare Access.';

  @override
  String get rmabConfigConnect => 'Conectar';

  @override
  String get rmabConfigDisconnect => 'Desconectar';

  @override
  String get rmabConfigOpenWebView => 'Abrir en el navegador';

  @override
  String rmabConfigConnectedAs(String name) {
    return 'Conectado como $name';
  }

  @override
  String get rmabConfigErrorInvalidUrl => 'Introduce una URL http(s) válida';

  @override
  String get rmabConfigErrorMissingToken => 'Introduce tu token de API';

  @override
  String get rmabConfigErrorUnauthorized => 'El servidor ha rechazado el token';

  @override
  String get rmabConfigErrorForbidden => 'Este token no permite esa acción';

  @override
  String get rmabConfigErrorNetwork =>
      'No se ha podido acceder a RMAB. Revisa la URL.';

  @override
  String get rmabConfigErrorGeneric => 'No se ha podido conectar';

  @override
  String get rmabConfigSavedSnackbar => 'ReadMeABook conectado';

  @override
  String get rmabConfigDisconnectedSnackbar => 'ReadMeABook desconectado';

  @override
  String get rmabRequestCta => 'Solicitar con ReadMeABook';

  @override
  String get rmabSearchHeader => 'Solicitar con ReadMeABook';

  @override
  String get rmabSearchHint => 'Busca por título o autor';

  @override
  String get rmabSearchEmpty =>
      'No hay coincidencias en tu servidor ReadMeABook';

  @override
  String get rmabSearchError => 'No se ha podido buscar en ReadMeABook';

  @override
  String get rmabSearchPrompt => 'Escribe un título o autor para buscar';

  @override
  String get rmabSearchFooterPrompt => '¿Buscas otra cosa?';

  @override
  String rmabSearchFooterCta(String query) {
    return 'Buscar \"$query\" en ReadMeABook';
  }

  @override
  String get rmabBookDetailExplainer =>
      'La solicitud se enviará a través de tu servidor ReadMeABook. El administrador la revisará y tramitará. Puedes seguirla en Mis solicitudes, en la sección ReadMeABook.';

  @override
  String get rmabBookAlreadyAvailable => 'Ya está en tu biblioteca';

  @override
  String get rmabBookAlreadyRequested => 'Ya solicitado';

  @override
  String get rmabRequestSubmitting => 'Enviando…';

  @override
  String get rmabRequestSent => 'Solicitud enviada';

  @override
  String get rmabRequestErrorAlreadyAvailable => 'Ya está en tu biblioteca';

  @override
  String get rmabRequestErrorBeingProcessed => 'Ya se está procesando';

  @override
  String get rmabRequestErrorDuplicate => 'Ya lo has solicitado';

  @override
  String get rmabRequestErrorValidation =>
      'No se ha podido enviar la solicitud';

  @override
  String get rmabRequestErrorUserNotFound =>
      'El usuario del token ya no existe. Vuelve a conectar ReadMeABook.';

  @override
  String get rmabRequestErrorIgnored =>
      'Este libro está en tu lista de ignorados';

  @override
  String get rmabRequestErrorGeneric => 'No se ha podido enviar la solicitud';

  @override
  String get rmabRequestErrorTokenRejected =>
      'El servidor ha rechazado el token. Vuelve a conectar ReadMeABook.';

  @override
  String get rmabMyRequestsTab => 'Mis solicitudes';

  @override
  String get rmabSetupTab => 'Configuración';

  @override
  String get rmabMyRequestsEmpty => 'Aún no has solicitado ningún libro';

  @override
  String get rmabMyRequestsError => 'No se han podido cargar las solicitudes';

  @override
  String get rmabMyRequestsRefresh => 'Actualizar';

  @override
  String get rmabRequestDetailTitle => 'Detalles de la solicitud';

  @override
  String get rmabRequestDetailStatus => 'Estado';

  @override
  String get rmabRequestDetailRequestedOn => 'Solicitado el';

  @override
  String get rmabRequestDetailCompletedOn => 'Completado el';

  @override
  String get rmabRequestDetailProgress => 'Progreso';

  @override
  String get rmabStatusActive => 'En curso';

  @override
  String get rmabStatusWaiting => 'En espera';

  @override
  String get rmabStatusAvailable => 'Disponible';

  @override
  String get rmabStatusDownloaded => 'Descargado';

  @override
  String get rmabStatusFailed => 'Fallido';

  @override
  String get rmabStatusCancelled => 'Cancelado';

  @override
  String get rmabStatusDenied => 'Denegado';

  @override
  String get rmabStatusUnknown => 'Desconocido';

  @override
  String narratedBy(String narrator) {
    return 'Narrado por $narrator';
  }

  @override
  String get onAudible => 'en Audible';

  @override
  String percentComplete(String percent) {
    return '$percent% completado';
  }

  @override
  String get absorbing => 'Reproduciendo...';

  @override
  String get absorbAgain => 'Reproducir de nuevo';

  @override
  String get absorb => 'Reproducir';

  @override
  String get ebookOnlyNoAudio => 'Solo eBook, sin audio';

  @override
  String get absorbAudioNotDownloaded => 'Audio no descargado';

  @override
  String get absorbAudioNotDownloadedEbookOnly =>
      'Audio no descargado, solo ebook';

  @override
  String get fullyAbsorbed => 'Terminado';

  @override
  String get fullyAbsorbAction => 'Marcar como terminado';

  @override
  String get fullyAbsorbAllAction => 'Marcar todo como terminado';

  @override
  String get removeFromAbsorbing => 'Quitar de En curso';

  @override
  String get addToAbsorbing => 'Añadir a En curso';

  @override
  String get absorbNext => 'Reproducir a continuación';

  @override
  String get absorbNextAdded => 'Siguiente en En curso';

  @override
  String get absorbLast => 'Reproducir al final';

  @override
  String get absorbNextHint => 'Justo después de lo que suena ahora';

  @override
  String get absorbLastHint => 'Al final de la lista';

  @override
  String get removedFromAbsorbing => 'Quitado de En curso';

  @override
  String get addedToAbsorbing => 'Añadido a En curso';

  @override
  String get removeFromContinueListening => 'Quitar de Continuar escuchando';

  @override
  String get removedFromContinueListening => 'Quitado de Continuar escuchando';

  @override
  String get removeFromContinueReading => 'Quitar de Seguir leyendo';

  @override
  String get removedFromContinueReading => 'Quitado de Seguir leyendo';

  @override
  String get sessionAdd => 'Añadir sesión';

  @override
  String sessionListenedFor(String duration) {
    return 'Escuchado: $duration';
  }

  @override
  String sessionReadFor(String duration) {
    return 'Leído: $duration';
  }

  @override
  String get sessionStartLabel => 'Hora de inicio';

  @override
  String get sessionAdded => 'Sesión añadida';

  @override
  String get sessionAddFailed => 'No se ha podido añadir la sesión';

  @override
  String get removeSeriesFromContinueSeries => 'Quitar de Continuar serie';

  @override
  String get removedSeriesFromContinueSeries => 'Quitado de Continuar serie';

  @override
  String get couldNotUpdate => 'No se ha podido actualizar, inténtalo de nuevo';

  @override
  String get addToPlaylist => 'Añadir a lista';

  @override
  String get addToCollection => 'Añadir a colección';

  @override
  String get downloadEbook => 'Descargar eBook';

  @override
  String get downloadEbookAgain => 'Volver a descargar eBook';

  @override
  String get resetProgress => 'Restablecer progreso';

  @override
  String get lookupLocalMetadata => 'Buscar metadatos locales';

  @override
  String get reLookupLocalMetadata => 'Volver a buscar metadatos locales';

  @override
  String get clearLocalMetadata => 'Borrar metadatos locales';

  @override
  String get searchOnGoodreads => 'Buscar en Goodreads';

  @override
  String get editServerDetails => 'Editar datos en el servidor';

  @override
  String get encodeTab => 'Codificar';

  @override
  String get codec => 'Códec';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get channels => 'Canales';

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Estéreo';

  @override
  String get startM4bEncode => 'Codificar a M4B';

  @override
  String get encodeStarted => 'Codificación M4B iniciada';

  @override
  String get encodeFailed => 'No se ha podido iniciar la codificación';

  @override
  String get encodeFinished => 'Codificación M4B terminada';

  @override
  String get currentlyLabel => 'Actualmente:';

  @override
  String encodeOutputPathNote(String path) {
    return 'El M4B terminado se guardará en la carpeta del audiolibro: $path/';
  }

  @override
  String encodeBackupNote(String itemId) {
    return 'Se guardará una copia de seguridad de los audios originales en: /metadata/cache/items/$itemId/. Acuérdate de purgar la caché de elementos periódicamente.';
  }

  @override
  String get encodeTimeNote => 'La codificación puede tardar hasta 30 minutos.';

  @override
  String get encodeRescanNote =>
      'Si tienes el observador desactivado, tendrás que volver a escanear este audiolibro después.';

  @override
  String get aboutSection => 'Acerca de';

  @override
  String chaptersCount(int count) {
    return 'Capítulos ($count)';
  }

  @override
  String audioTracksCount(int count) {
    return 'Pistas de audio ($count)';
  }

  @override
  String libraryFilesCount(int count) {
    return 'Archivos de la biblioteca ($count)';
  }

  @override
  String get chapters => 'Capítulos';

  @override
  String get noChaptersBook => 'Este libro no tiene capítulos';

  @override
  String get noChaptersPodcast => 'Este podcast no tiene capítulos';

  @override
  String get failedToLoad => 'Error al cargar';

  @override
  String startedDate(String date) {
    return 'Empezado: $date';
  }

  @override
  String finishedDate(String date) {
    return 'Terminado: $date';
  }

  @override
  String andCountMore(int count) {
    return 'y $count más';
  }

  @override
  String get markAsFullyAbsorbedQuestion => '¿Marcar como terminado?';

  @override
  String get markAsFullyAbsorbedContent =>
      'Tu progreso pasará al 100% y se detendrá la reproducción si este libro está sonando.';

  @override
  String get markedAsFinishedNiceWork =>
      'Marcado como terminado. ¡Buen trabajo!';

  @override
  String get failedToUpdateCheckConnection =>
      'No se ha podido actualizar, revisa tu conexión';

  @override
  String get markedFinishedWillSync =>
      'Marcado como terminado; se sincronizará cuando vuelvas a tener conexión';

  @override
  String get markAsNotFinishedQuestion => '¿Marcar como no terminado?';

  @override
  String get markAsNotFinishedContent =>
      'Se quitará el estado de terminado y tu posición volverá al principio.';

  @override
  String get unmark => 'Desmarcar';

  @override
  String get markedAsNotFinishedBackAtIt =>
      'Marcado como no terminado. ¡Vuelta a la carga!';

  @override
  String get resetProgressQuestion => '¿Restablecer progreso?';

  @override
  String get resetProgressListeningAndReading =>
      'Tu progreso de escucha y de lectura volverá al 0%.';

  @override
  String get resetProgressListening => 'Tu progreso de escucha volverá al 0%.';

  @override
  String get resetProgressReading => 'Tu progreso de lectura volverá al 0%.';

  @override
  String get resetProgressMarksUnread =>
      'El libro también se marcará como no leído.';

  @override
  String get resetProgressCantUndo => 'Esto no se puede deshacer.';

  @override
  String get progressResetFreshStart =>
      'Progreso restablecido. ¡A empezar de cero!';

  @override
  String get clearLocalMetadataQuestion => '¿Borrar metadatos locales?';

  @override
  String get clearLocalMetadataContent =>
      'Se borrarán los metadatos guardados en el dispositivo y se usarán los del servidor.';

  @override
  String get localMetadataCleared => 'Metadatos locales borrados';

  @override
  String get saveEbook => 'Guardar eBook';

  @override
  String get noEbookFileFound => 'No se ha encontrado ningún archivo de ebook';

  @override
  String get bookmark => 'Marcador';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String bookmarksWithCount(int count) {
    return 'Marcadores ($count)';
  }

  @override
  String get playbackSpeed => 'Velocidad de reproducción';

  @override
  String get noBookmarksYet => 'Aún no hay marcadores';

  @override
  String get longPressBookmarkHint =>
      'Mantén pulsado el botón de marcador para guardar rápido';

  @override
  String get addBookmark => 'Añadir marcador';

  @override
  String get editBookmark => 'Editar marcador';

  @override
  String get titleLabel => 'Título';

  @override
  String get noteOptionalLabel => 'Nota (opcional)';

  @override
  String get editLayout => 'Editar diseño';

  @override
  String get inMenu => 'En el menú';

  @override
  String get bookmarkAdded => 'Marcador añadido';

  @override
  String get startPlayingSomethingFirst => 'Primero reproduce algo';

  @override
  String get playbackHistory => 'Historial de reproducción';

  @override
  String get historyLocalTab => 'Historial';

  @override
  String get historyServerTab => 'Sesiones';

  @override
  String get historyNoServerSessions =>
      'Aún no hay sesiones de este elemento en el servidor';

  @override
  String get historyServerLoadFailed =>
      'No se han podido cargar las sesiones del servidor';

  @override
  String get clearHistoryTooltip => 'Borrar historial';

  @override
  String get tapEventToJump => 'Toca un evento para saltar a esa posición';

  @override
  String get noHistoryYet => 'Aún no hay historial';

  @override
  String jumpedToPosition(String position) {
    return 'Has saltado a $position';
  }

  @override
  String get jumpUndoMessage => 'Has cambiado de posición';

  @override
  String get jumpUndoAction => 'Deshacer';

  @override
  String booksInSeriesCount(int count) {
    return '$count libros en esta serie';
  }

  @override
  String bookNumber(String number) {
    return 'Libro $number';
  }

  @override
  String downloadRemainingCount(int count) {
    return 'Descargar los restantes ($count)';
  }

  @override
  String get downloadAll => 'Descargar todo';

  @override
  String get markAllNotFinished => 'Marcar todo como no terminado';

  @override
  String get markAllFinished => 'Marcar todo como terminado';

  @override
  String get markAllNotFinishedQuestion => '¿Marcar todo como no terminado?';

  @override
  String get fullyAbsorbSeries => '¿Marcar la serie como terminada?';

  @override
  String get turnAutoDownloadOff => 'Desactivar descarga automática';

  @override
  String get turnAutoDownloadOn => 'Activar descarga automática';

  @override
  String get autoDownloadThisSeries => '¿Descargar esta serie automáticamente?';

  @override
  String get autoDownloadSeriesContent =>
      'Descarga automáticamente los siguientes libros mientras escuchas.';

  @override
  String get standalone => 'Independiente';

  @override
  String get episodes => 'Episodios';

  @override
  String get noEpisodesFound => 'No se han encontrado episodios';

  @override
  String get markFinished => 'Marcar como terminado';

  @override
  String get markUnfinished => 'Marcar como no terminado';

  @override
  String get allEpisodes => 'Todos los episodios';

  @override
  String get aboutThisEpisode => 'Sobre este episodio';

  @override
  String get reversePlayOrder => 'Invertir orden de reproducción';

  @override
  String selectedCount(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String get autoDownloadThisPodcast =>
      '¿Descargar este podcast automáticamente?';

  @override
  String get autoDownloadPodcastContent =>
      'Descarga automáticamente los siguientes episodios mientras escuchas.';

  @override
  String get download => 'Descargar';

  @override
  String get deleteDownload => 'Borrar descarga';

  @override
  String get casting => 'Transmitiendo';

  @override
  String get castingTo => 'Transmitiendo a';

  @override
  String get editDetails => 'Editar detalles';

  @override
  String get quickMatch => 'Identificación rápida';

  @override
  String get quickMatchNoUpdates => 'No hace falta actualizar nada';

  @override
  String get custom => 'Personalizado';

  @override
  String get authorOptionalLabel => 'Autor (opcional)';

  @override
  String get noResultsFound =>
      'No hay resultados.\nPrueba a cambiar la búsqueda o el proveedor.';

  @override
  String get searchForMetadataAbove => 'Busca metadatos arriba';

  @override
  String get applyThisMatch => '¿Aplicar esta coincidencia?';

  @override
  String get metadataUpdated => 'Metadatos actualizados';

  @override
  String get failedToUpdateMetadata =>
      'No se han podido actualizar los metadatos';

  @override
  String get subtitleLabel => 'Subtítulo';

  @override
  String get authorLabel => 'Autor';

  @override
  String get narratorLabel => 'Narrador';

  @override
  String get seriesLabel => 'Serie';

  @override
  String get addSeries => 'Añadir serie';

  @override
  String get removeSeries => 'Quitar serie';

  @override
  String get descriptionLabel => 'Descripción';

  @override
  String get publisherLabel => 'Editorial';

  @override
  String get yearLabel => 'Año';

  @override
  String get genresLabel => 'Géneros';

  @override
  String get tagsLabel => 'Etiquetas';

  @override
  String get commaSeparated => 'Separados por comas';

  @override
  String get asinLabel => 'ASIN';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get coverImage => 'Imagen de portada';

  @override
  String get coverRemove => 'Quitar portada';

  @override
  String get coverRemoveConfirm =>
      '¿Quitar la portada de este libro? Se mostrará la tarjeta de título generada.';

  @override
  String get coverRemoved => 'Portada eliminada';

  @override
  String get coverRemoveFailed => 'No se ha podido quitar la portada';

  @override
  String get coverUrlLabel => 'URL de la portada';

  @override
  String get coverUrlHint => 'https://...';

  @override
  String get localMetadata => 'Metadatos locales';

  @override
  String get overrideLocalDisplay => 'Cambiar lo que se muestra aquí';

  @override
  String get metadataSavedLocally => 'Metadatos guardados en el dispositivo';

  @override
  String get notes => 'Notas';

  @override
  String get newNote => 'Nueva nota';

  @override
  String get editNote => 'Editar nota';

  @override
  String get noNotesYet => 'Aún no hay notas';

  @override
  String get markdownIsSupported => 'Admite Markdown';

  @override
  String get markdownMd => 'Markdown (.md)';

  @override
  String get keepsFormattingIntact => 'Conserva el formato';

  @override
  String get plainTextTxt => 'Texto sin formato (.txt)';

  @override
  String get simpleTextNoFormatting => 'Texto simple, sin formato';

  @override
  String get untitledNote => 'Nota sin título';

  @override
  String get titleHint => 'Título';

  @override
  String get noteBodyHint => 'Escribe tu nota... (admite markdown)';

  @override
  String get nothingToPreview => 'Nada que previsualizar';

  @override
  String get audioEnhancements => 'Mejoras de audio';

  @override
  String get presets => 'PREAJUSTES';

  @override
  String get equalizer => 'ECUALIZADOR';

  @override
  String get effects => 'EFECTOS';

  @override
  String get bassBoost => 'Refuerzo de graves';

  @override
  String get surround => 'Envolvente';

  @override
  String get loudness => 'Sonoridad';

  @override
  String get pitch => 'Tono';

  @override
  String get monoAudio => 'Audio mono';

  @override
  String get skipSilence => 'Saltar silencios';

  @override
  String get resetAll => 'Restablecer todo';

  @override
  String get collectionNotFound => 'Colección no encontrada';

  @override
  String get deleteCollection => 'Borrar colección';

  @override
  String get deleteCollectionContent =>
      '¿Seguro que quieres borrar esta colección?';

  @override
  String get deleteCollectionFailed => 'No se ha podido borrar la colección';

  @override
  String get deletePermissionRequired =>
      'Se necesita permiso de borrado. Pide al administrador root que te lo conceda.';

  @override
  String get deleteFilesCheckbox => 'Borrar también los archivos del servidor';

  @override
  String get deleteFilesCheckedHint =>
      'Los archivos se borran del servidor para siempre.';

  @override
  String get deleteFilesUncheckedHint =>
      'Los archivos se quedan en el servidor, así que el próximo escaneo puede volver a añadirlo.';

  @override
  String get deleteFromServerAction => 'Borrar del servidor';

  @override
  String get deleteFromServerTitle => 'Borrar del servidor';

  @override
  String deleteFromServerContent(String title) {
    return '¿Borrar \"$title\" de Audiobookshelf?';
  }

  @override
  String deletedFromServer(String title) {
    return '\"$title\" borrado';
  }

  @override
  String get deleteFromServerFailed =>
      'No se ha podido borrar. Revisa los registros del servidor.';

  @override
  String get playlistNotFound => 'Lista de reproducción no encontrada';

  @override
  String get deletePlaylist => 'Borrar lista';

  @override
  String get deletePlaylistContent =>
      '¿Seguro que quieres borrar esta lista de reproducción?';

  @override
  String get newPlaylist => 'Nueva lista';

  @override
  String get playlistNameHint => 'Nombre de la lista';

  @override
  String addedToName(String name) {
    return 'Añadido a \"$name\"';
  }

  @override
  String get failedToAdd => 'Error al añadir';

  @override
  String get newCollection => 'Nueva colección';

  @override
  String get collectionNameHint => 'Nombre de la colección';

  @override
  String get listsNewCollectionSubtitle => 'Agrupa libros en una lista propia';

  @override
  String get listsNewCollectionNeedsBookSubtitle =>
      'Empiézala con al menos un libro';

  @override
  String get listsNewPlaylistSubtitle =>
      'Ordena libros para escucharlos seguidos';

  @override
  String get listsAddBooksNow => 'Añadir libros ahora';

  @override
  String get listsPickBooksNext =>
      'Ahora elegirás los libros. En este servidor, una colección necesita al menos uno.';

  @override
  String get listsCreate => 'Crear';

  @override
  String get listsCollectionNeedsBook =>
      'Una colección necesita al menos un libro, así que no se ha creado nada.';

  @override
  String get listsCreateFailed => 'No se ha podido crear';

  @override
  String get castToDevice => 'Transmitir a dispositivo';

  @override
  String get settingsGroupCasting => 'Transmisión';

  @override
  String get castThroughPhoneLabel => 'Transmitir a través de este móvil';

  @override
  String get castThroughPhoneSubtitle =>
      'Para un servidor al que tu dispositivo Cast no llega por sí solo. El móvil tiene que seguir en la misma Wi-Fi mientras transmites';

  @override
  String get castNarratedUnavailable =>
      'No se puede transmitir un libro narrado a partir de su ebook';

  @override
  String get searchingForCastDevices => 'Buscando dispositivos Cast...';

  @override
  String get castDevice => 'Dispositivo Cast';

  @override
  String get stopCasting => 'Dejar de transmitir';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get audioOutput => 'Salida de audio';

  @override
  String get noOutputDevicesFound =>
      'No se han encontrado dispositivos de salida';

  @override
  String get welcomeToAbsorb => 'Te damos la bienvenida a Karbook';

  @override
  String get welcomeTagline => 'Cliente para BookOrbit y Audiobookshelf.';

  @override
  String get welcomeAbsorbingTitle => 'En curso';

  @override
  String get welcomeAbsorbingIntro =>
      'Todo lo que tienes a medias, a un toque.';

  @override
  String get welcomeAbsorbingTabBullet =>
      'Pestaña En curso: lo que estás escuchando';

  @override
  String get welcomeAbsorbButtonBullet =>
      'Botón Reproducir: empieza a reproducir';

  @override
  String get welcomeFullyAbsorbBullet => 'Marcar como terminado';

  @override
  String get welcomeGettingAroundTitle => 'Cómo moverte';

  @override
  String get welcomeGettingAroundBody =>
      'Toca cualquier portada para ver sus detalles. Las tarjetas de Continuar escuchando son distintas: toca para reproducir al momento y mantén pulsado para ver los detalles.';

  @override
  String get welcomeMakeItYoursTitle => 'Hazlo tuyo';

  @override
  String get welcomeMakeItYoursBody =>
      'Trastea en Ajustes para dejar Karbook a tu gusto. Merece la pena mirar la sección de consejos y funciones ocultas.';

  @override
  String get getStarted => 'Empezar';

  @override
  String get showMore => 'Ver más';

  @override
  String get showLess => 'Ver menos';

  @override
  String get readMore => 'Leer más';

  @override
  String get removeDownloadQuestion => '¿Eliminar descarga?';

  @override
  String get removeDownloadContent => 'Se eliminará de tu dispositivo.';

  @override
  String get removeWhichDownload =>
      'El audiolibro y el ebook están en este dispositivo. Elige qué eliminar.';

  @override
  String get downloadRemoved => 'Descarga eliminada';

  @override
  String get finished => 'Terminado';

  @override
  String get saved => 'Descargado';

  @override
  String get selectLibrary => 'Seleccionar biblioteca';

  @override
  String get switchLibraryTooltip => 'Cambiar de biblioteca';

  @override
  String get refreshTooltip => 'Actualizar';

  @override
  String get openNowPlayingTooltip => 'Abrir En reproducción';

  @override
  String get previousChapterTooltip => 'Capítulo anterior';

  @override
  String get nextChapterTooltip => 'Capítulo siguiente';

  @override
  String get noBooksFound => 'No se han encontrado libros';

  @override
  String get userFallback => 'Usuario';

  @override
  String get rootAdmin => 'Administrador root';

  @override
  String get admin => 'Admin';

  @override
  String get serverAdmin => 'Administración del servidor';

  @override
  String get serverAdminSubtitle =>
      'Gestiona usuarios, bibliotecas y ajustes del servidor';

  @override
  String serverUpdateAvailable(String version) {
    return 'Actualización $version del servidor disponible';
  }

  @override
  String get justNow => 'Ahora mismo';

  @override
  String minutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'hace $count h';
  }

  @override
  String daysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String get audible => 'Audible';

  @override
  String get iTunes => 'iTunes';

  @override
  String get openLibrary => 'Open Library';

  @override
  String get root => 'Root';

  @override
  String get coverPlayPause => 'Reproducir/pausar en la portada';

  @override
  String get coverPlayPauseOnSubtitle =>
      'Activado: toca la portada para reproducir o pausar';

  @override
  String get coverPlayPauseOffSubtitle =>
      'Desactivado: botón de reproducir/pausar en los controles';

  @override
  String get cardBackground => 'Fondo de tarjeta';

  @override
  String get bookCardsBackground => 'Tarjetas de libros';

  @override
  String get bookCardsBackgroundSubtitle =>
      'Detrás del reproductor y los detalles del libro';

  @override
  String get cardBackgroundBlurred => 'Desenfocado';

  @override
  String get cardBackgroundGradient => 'Degradado';

  @override
  String get cardBackgroundSolid => 'Sólido';

  @override
  String get cardBackgroundTonal => 'Tonal';

  @override
  String get watchVersionMismatchTitle => 'El reloj y el móvil no coinciden';

  @override
  String get keyboardShortcuts => 'Atajos de teclado';

  @override
  String get startWithWindowsLabel => 'Iniciar con Windows';

  @override
  String get startWithWindowsSubtitle =>
      'Abre la app al iniciar sesión en este ordenador';

  @override
  String get startWithWindowsFailed =>
      'No se ha podido cambiar esto en Windows';

  @override
  String get shortcutPlayPause => 'Reproducir o pausar';

  @override
  String get shortcutSkip => 'Retroceder o avanzar';

  @override
  String get shortcutChapter => 'Capítulo anterior o siguiente';

  @override
  String get shortcutTabs => 'Cambiar de pestaña';

  @override
  String get shortcutSearch => 'Buscar';

  @override
  String get shortcutBack => 'Volver';

  @override
  String get shortcutKeysPlayPause => 'Espacio';

  @override
  String shortcutKeysSkip(String mod) {
    return '$mod + Izquierda o Derecha';
  }

  @override
  String shortcutKeysChapter(String mod) {
    return '$mod + Mayús + Izquierda o Derecha';
  }

  @override
  String shortcutKeysTabs(String mod) {
    return '$mod + 1 a 5';
  }

  @override
  String shortcutKeysSearch(String mod) {
    return '$mod + F';
  }

  @override
  String shortcutKeysSettings(String mod) {
    return '$mod + coma';
  }

  @override
  String get shortcutKeysBack => 'Alt + Izquierda, o el botón atrás del ratón';

  @override
  String get watchVersionOlderBody =>
      'Karbook en tu reloj es más antiguo que en este móvil. Activa la actualización automática en los ajustes de la app del reloj o instala la nueva app para el reloj.';

  @override
  String get watchVersionNewerBody =>
      'Karbook en tu reloj es más reciente que en este móvil. Actualiza Karbook en este móvil para que coincidan.';

  @override
  String get cardBackgroundHydroDip => 'Hydro dip';

  @override
  String get cardBackgroundSoak => 'Empapado';

  @override
  String get cardBackgroundSoakIn => 'Calado';

  @override
  String get cardSwipeStyle => 'Estilo de deslizamiento';

  @override
  String get cardSwipeStyleClassic => 'Clásico';

  @override
  String get cardSwipeStyleCarousel => 'Carrusel';

  @override
  String get cardSwipeStyleStack => 'Pila';

  @override
  String get queueModeMergedSubtitle =>
      'La reproducción se detiene, sigue la cola manual o salta al siguiente';

  @override
  String get queueModeSeriesLabel => 'Serie';

  @override
  String get queueModeShowLabel => 'Programa';

  @override
  String get queueModeInfoSeries => 'Serie';

  @override
  String get queueModeInfoSeriesDesc =>
      'Reproduce automáticamente el siguiente libro de una serie o el siguiente episodio de un podcast.';

  @override
  String get resetButtonGridQuestion => '¿Restablecer botones?';

  @override
  String get resetButtonGridContent =>
      'Se restaurarán el diseño, el orden y los ajustes predeterminados de los botones.';

  @override
  String get reset => 'Restablecer';

  @override
  String get buttonGridReset => 'Botones restablecidos';

  @override
  String get resetButtonGrid => 'Restablecer botones';

  @override
  String get chapterBarrierOnRewind => 'Barrera de capítulo al retroceder';

  @override
  String get chapterBarrierInfoTitle => 'Barrera de capítulo';

  @override
  String get chapterBarrierInfoContent =>
      'Al retroceder, la reproducción se para en el inicio del capítulo actual en lugar de pasar al anterior.\n\nPulsa dos veces el botón de retroceso en menos de 2 segundos para saltarte la barrera.';

  @override
  String get chapterBarrierOnRewindOnSubtitle =>
      'Activado: al retroceder, se detiene en el inicio del capítulo';

  @override
  String get chapterBarrierOnRewindOffSubtitle =>
      'Desactivado: al retroceder, puede pasar al capítulo anterior';

  @override
  String autoRewindOnSubtitleFormat(String min, String max) {
    return 'Activado: de ${min}s a ${max}s según la duración de la pausa';
  }

  @override
  String get rewindOnSessionStart => 'Retroceder al iniciar sesión de escucha';

  @override
  String get rewindOnSessionStartInfoContent =>
      'El retroceso automático normal actúa al reanudar tras una pausa en una sesión activa. Este ajuste añade un retroceso al empezar una sesión totalmente nueva: por ejemplo, tras cerrar la app, detener la reproducción o abrir la app de cero.\n\nSi está activado, la reproducción retrocede el máximo configurado al inicio de cada sesión nueva para que vuelvas a oír dónde lo dejaste.';

  @override
  String rewindOnSessionStartOnSubtitle(String seconds) {
    return 'Activado: retrocede ${seconds}s al empezar una sesión nueva';
  }

  @override
  String rewindActivationDelayValue(String seconds) {
    return '${seconds}s+';
  }

  @override
  String rewindRangeValue(String min, String max) {
    return '${min}s – ${max}s';
  }

  @override
  String rewindSecondsPause(String seconds) {
    return 'pausa de ${seconds}s';
  }

  @override
  String rewindMinPause(String minutes) {
    return 'pausa de $minutes min';
  }

  @override
  String rewindHrPause(String hours) {
    return 'pausa de $hours h';
  }

  @override
  String get rewindOneHrPause => 'pausa de 1 h';

  @override
  String speedValue(String speed) {
    return '${speed}x';
  }

  @override
  String secondsValue(String seconds) {
    return '${seconds}s';
  }

  @override
  String minutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get chimeBeforeSleep => 'Aviso sonoro antes de dormir';

  @override
  String get chimeBeforeSleepOnSubtitle =>
      'Suena una campana suave cuando el temporizador va a terminar';

  @override
  String get chimeBeforeSleepOffSubtitle => 'Sin aviso sonoro antes de dormir';

  @override
  String get windDownDuration => 'Duración de la transición';

  @override
  String windDownDurationSubtitle(int seconds) {
    return 'El fundido y la campana empiezan ${seconds}s antes';
  }

  @override
  String fadeVolumeOnSubtitleDynamic(int seconds) {
    return 'Baja el volumen poco a poco en los últimos ${seconds}s';
  }

  @override
  String autoSleepTimerEnabledSubtitle(
    String start,
    String end,
    String duration,
  ) {
    return '$start – $end · $duration';
  }

  @override
  String get endOfChapterShort => 'Fin del capítulo';

  @override
  String get endOfChapterOnSubtitle => 'Parar al final del capítulo actual';

  @override
  String get endOfChapterOffSubtitle => 'Usar un temporizador por tiempo';

  @override
  String get showExplicitBadge => 'Mostrar etiqueta de explícito';

  @override
  String get showExplicitBadgeOnSubtitle =>
      'Los elementos explícitos muestran una \"E\"';

  @override
  String get showExplicitBadgeOffSubtitle =>
      'Desactivado: etiqueta de explícito oculta';

  @override
  String get showEbookBadge => 'Mostrar etiqueta de ebook';

  @override
  String get showEbookBadgeOnSubtitle =>
      'Los libros con ebook muestran un icono en la portada';

  @override
  String get showEbookBadgeOffSubtitle =>
      'Desactivado: etiqueta de ebook oculta';

  @override
  String get libraryFallback => 'Biblioteca';

  @override
  String get preReleaseUpdatesInfoTitle => 'Versiones preliminares';

  @override
  String get preReleaseUpdatesInfoContent =>
      'Si lo activas, el buscador de actualizaciones también te avisará de versiones alfa y preliminares en GitHub. Pueden ser menos estables, pero incluyen las últimas funciones y correcciones.';

  @override
  String get includePreReleases => 'Incluir versiones preliminares';

  @override
  String get includePreReleasesOnSubtitle =>
      'Activado: busca versiones alfa y preliminares';

  @override
  String get includePreReleasesOffSubtitle =>
      'Desactivado: solo versiones estables';

  @override
  String get setTooltip => 'Fijar';

  @override
  String get saveAbsorbBackup => 'Guardar copia de seguridad de Karbook';

  @override
  String get checkForUpdate => 'Buscar actualizaciones';

  @override
  String get onLatestVersion => 'Tienes la última versión';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String get preReleaseAvailable => 'Versión preliminar disponible';

  @override
  String updateDialogContent(String kind, String latest, String current) {
    return 'Hay una nueva $kind de Karbook: $latest\n\nTienes la $current.';
  }

  @override
  String get updateKindPreRelease => 'versión preliminar';

  @override
  String get updateKindVersion => 'versión';

  @override
  String get downloadButton => 'Descargar';

  @override
  String get updateDownloading => 'Descargando actualización...';

  @override
  String get updateInstallPermissionDenied =>
      'Permiso de instalación denegado. Activa \"Instalar apps desconocidas\" para Karbook en los ajustes del sistema.';

  @override
  String get updateOpeningInBrowser =>
      'Ha fallado la actualización en la app, abriendo el navegador';

  @override
  String get sendToEreader => 'Enviar al e-reader';

  @override
  String sendingToEreader(String device) {
    return 'Enviando a $device...';
  }

  @override
  String sendToEreaderSuccess(String device) {
    return 'Enviado a $device';
  }

  @override
  String get sendToEreaderFailed => 'No se ha podido enviar el ebook';

  @override
  String get pickEreaderDevice => 'Elige un dispositivo';

  @override
  String get adminEmail => 'Correo';

  @override
  String get adminEmailSubtitle => 'SMTP y dispositivos e-reader';

  @override
  String get smtpSection => 'SMTP';

  @override
  String get smtpSetupGuide => 'Guía de configuración';

  @override
  String get smtpHost => 'Host';

  @override
  String get smtpPort => 'Puerto';

  @override
  String get smtpSecure => 'Seguro';

  @override
  String get smtpRejectUnauthorized => 'Rechazar TLS no autorizado';

  @override
  String get smtpUser => 'Nombre de usuario';

  @override
  String get smtpPass => 'Contraseña';

  @override
  String get smtpFromAddress => 'Dirección del remitente';

  @override
  String get smtpTestAddress => 'Dirección de prueba';

  @override
  String get smtpSendTest => 'Enviar prueba';

  @override
  String get smtpSaveSettings => 'Guardar';

  @override
  String get smtpSaved => 'Ajustes de correo guardados';

  @override
  String get smtpSaveFailed => 'No se han podido guardar los ajustes de correo';

  @override
  String get smtpTestSent => 'Correo de prueba enviado';

  @override
  String get smtpTestFailed => 'Ha fallado el correo de prueba';

  @override
  String get ereaderDevicesTitle => 'Dispositivos e-reader';

  @override
  String get ereaderDevicesEmpty => 'Aún no hay dispositivos. Añade uno abajo.';

  @override
  String get addEreaderDevice => 'Añadir dispositivo';

  @override
  String get editEreaderDevice => 'Editar dispositivo';

  @override
  String get deleteEreaderDevice => 'Borrar';

  @override
  String get ereaderDeviceName => 'Nombre';

  @override
  String get ereaderDeviceEmail => 'Correo';

  @override
  String get ereaderAvailability => 'Quién puede usar este dispositivo';

  @override
  String get ereaderAvailAdminOrUp => 'Solo administradores';

  @override
  String get ereaderAvailUserOrUp => 'Todos los usuarios';

  @override
  String get ereaderAvailGuestOrUp => 'Todo el mundo';

  @override
  String get ereaderAvailSpecificUsers => 'Usuarios concretos';

  @override
  String ereaderSpecificUsersN(int count) {
    return 'Usuarios concretos ($count)';
  }

  @override
  String get ereaderDevicesSaved => 'Dispositivos guardados';

  @override
  String get ereaderDevicesSaveFailed =>
      'No se han podido guardar los dispositivos';

  @override
  String libraryCountOne(int count) {
    return '$count biblioteca';
  }

  @override
  String libraryCountOther(int count) {
    return '$count bibliotecas';
  }

  @override
  String serverVersionLabel(String version) {
    return 'Servidor $version';
  }

  @override
  String appVersionServerSuffix(String version) {
    return '  ·  Servidor $version';
  }

  @override
  String backupDateFormat(int month, int day, int year) {
    return '$day/$month/$year';
  }

  @override
  String get backupDetailsSeparator => ' · ';

  @override
  String get bookmarksSortedByPositionReversed =>
      'Ordenado por posición (inverso)';

  @override
  String bookmarksJumpShortContent(String title, String position) {
    return '\"$title\" en $position';
  }

  @override
  String get deleteBookmarkQuestion => '¿Borrar marcador?';

  @override
  String get cardIconsOnlyChip => 'Solo iconos';

  @override
  String get cardMoreInGridChip => '\"Más\" en la cuadrícula';

  @override
  String get cardLayoutHidden => 'Oculto';

  @override
  String get roundNameWake => 'Pantalla activa';

  @override
  String get roundNameFind => 'Buscar';

  @override
  String get roundNameTranscript => 'Transcripción';

  @override
  String cardLayoutLimit(int count) {
    return 'Hasta $count botones en la tarjeta';
  }

  @override
  String cardLayoutLimitBar(int count) {
    return 'Hasta $count botones en la barra, contando Más';
  }

  @override
  String get speed => 'Velocidad';

  @override
  String get details => 'Detalles';

  @override
  String get episodeDetailsLabel => 'Detalles del episodio';

  @override
  String get bookDetailsLabel => 'Detalles del libro';

  @override
  String get equalizerShort => 'EQ';

  @override
  String get equalizerLabel => 'Ecualizador';

  @override
  String get cast => 'Transmitir';

  @override
  String castingToDevice(String device) {
    return 'Transmitiendo a $device';
  }

  @override
  String castToDeviceNamed(String device) {
    return 'Transmitir a $device';
  }

  @override
  String get historyShort => 'Historial';

  @override
  String atPosition(String position) {
    return 'en $position';
  }

  @override
  String chaptersChip(int count) {
    return '$count capítulos';
  }

  @override
  String chapterNumber(int number) {
    return 'Capítulo $number';
  }

  @override
  String kbpsValue(int value) {
    return '$value kbps';
  }

  @override
  String get fileInfoTitle => 'Información de archivos';

  @override
  String fileInfoFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String get fileInfoNone => 'Este libro no tiene datos de archivos.';

  @override
  String get fileInfoAudio => 'Audio';

  @override
  String get fileInfoEbook => 'Ebook';

  @override
  String get fileInfoOther => 'Otros archivos';

  @override
  String get fileInfoBookOrbitNote =>
      'BookOrbit no informa del códec ni del bitrate.';

  @override
  String fileInfoChannels(int count) {
    return '$count canales';
  }

  @override
  String get fileInfoCover => 'Portada';

  @override
  String get fileInfoMetadata => 'Metadatos';

  @override
  String get fileInfoSupplement => 'Extra';

  @override
  String get fileInfoPathCopied => 'Ruta copiada';

  @override
  String get resetMayNotHaveSynced =>
      'Puede que el restablecimiento no se haya sincronizado, revisa tu servidor';

  @override
  String failedToDownloadEbook(int code) {
    return 'Error al descargar el ebook ($code)';
  }

  @override
  String get serverReturnedErrorPage =>
      'El servidor ha devuelto una página de error en vez del ebook';

  @override
  String ebookSaved(String filename) {
    return 'Guardado: $filename';
  }

  @override
  String errorSavingEbook(String error) {
    return 'Error al guardar el ebook: $error';
  }

  @override
  String failedToSaveError(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get adminBackupsLabel => 'Copias de seguridad';

  @override
  String get adminListeningNow => 'Escuchando ahora';

  @override
  String get adminLibraries => 'Bibliotecas';

  @override
  String get adminLibraryShows => 'programas';

  @override
  String get adminLibraryBooks => 'libros';

  @override
  String get adminLibraryFolders => 'carpetas';

  @override
  String get adminLibrarySize => 'tamaño';

  @override
  String get adminLibraryDuration => 'duración';

  @override
  String adminLibraryIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos ausentes o no válidos',
      one: '1 elemento ausente o no válido',
    );
    return '$_temp0';
  }

  @override
  String get adminLibraryReview => 'Revisar';

  @override
  String get adminMissingTitle => 'Elementos ausentes';

  @override
  String adminMissingSubtitle(String library) {
    return 'Entradas de $library cuyos archivos faltan o no se pueden leer';
  }

  @override
  String get adminMissingNone => 'No hay elementos ausentes ni no válidos';

  @override
  String get adminMissingBadge => 'Ausente';

  @override
  String get adminInvalidBadge => 'No válido';

  @override
  String get adminMissingDeleteTitle => 'Eliminar entrada';

  @override
  String adminMissingDeleteOneContent(String title) {
    return '¿Eliminar \"$title\" de Audiobookshelf?';
  }

  @override
  String adminMissingDeleteManyContent(int count) {
    return '¿Eliminar $count entradas de Audiobookshelf?';
  }

  @override
  String adminMissingDeleteCount(int count) {
    return 'Borrar $count';
  }

  @override
  String adminMissingRemovedOne(String title) {
    return '$title eliminado';
  }

  @override
  String adminMissingRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas eliminadas',
      one: '1 entrada eliminada',
    );
    return '$_temp0';
  }

  @override
  String get adminMissingDeleteFailed => 'No se ha podido borrar la entrada';

  @override
  String get adminMatchAction => 'Identificar';

  @override
  String adminMatchingStarted(String name) {
    return 'Identificación iniciada en $name';
  }

  @override
  String get adminMatchFailed => 'Error';

  @override
  String adminScanFailed(String name) {
    return 'Error al escanear $name';
  }

  @override
  String get adminPurgeCacheFailed => 'Error';

  @override
  String get adminUsersRootBadge => 'root';

  @override
  String get adminUsersAdminBadge => 'admin';

  @override
  String get adminUsersDisabledBadge => 'desactivado';

  @override
  String get adminUsersEditUserTooltip => 'Editar usuario';

  @override
  String get adminUsersOnlineNow => 'En línea';

  @override
  String adminUsersLastSeen(String time) {
    return 'Última conexión: $time';
  }

  @override
  String get adminUsersNever => 'Nunca';

  @override
  String get adminUsersTotal => 'Total';

  @override
  String get adminUsersNoReadingActivity => 'Sin actividad de lectura';

  @override
  String get adminUsersLoadingDots => 'Cargando...';

  @override
  String get adminUsersLoadMoreSessions => 'Cargar más sesiones';

  @override
  String get adminUsersNoRecentSessions => 'No hay sesiones recientes';

  @override
  String get adminUsersLibraryProgress => 'Progreso en la biblioteca';

  @override
  String adminUsersLoadMoreRemaining(int count) {
    return 'Cargar más (quedan $count)';
  }

  @override
  String adminUsersMonthsAgo(int count) {
    return 'hace $count mes(es)';
  }

  @override
  String get adminUsersNewUser => 'Nuevo usuario';

  @override
  String get adminUsersEditUser => 'Editar usuario';

  @override
  String get adminUsersUsername => 'Nombre de usuario';

  @override
  String get adminUsersEnterUsername => 'Introduce el nombre de usuario';

  @override
  String get adminUsersPassword => 'Contraseña';

  @override
  String get adminUsersNewPassword => 'Nueva contraseña';

  @override
  String get adminUsersEnterPassword => 'Introduce la contraseña';

  @override
  String get adminUsersLeaveBlankToKeep =>
      'Déjalo en blanco para mantener la actual';

  @override
  String get adminUsersAccountType => 'Tipo de cuenta';

  @override
  String get adminUsersTypeGuest => 'Invitado';

  @override
  String get adminUsersTypeUser => 'Usuario';

  @override
  String get adminUsersTypeAdmin => 'Admin';

  @override
  String get adminUsersStatus => 'Estado';

  @override
  String get adminUsersAccountActive => 'Cuenta activa';

  @override
  String get adminUsersAccountActiveSub =>
      'Las cuentas desactivadas no pueden iniciar sesión';

  @override
  String get adminUsersLocked => 'Bloqueada';

  @override
  String get adminUsersLockedSub => 'Impide cambiar la contraseña';

  @override
  String get adminUsersPermissions => 'Permisos';

  @override
  String get adminUsersPermDownload => 'Descargar';

  @override
  String get adminUsersPermUpdate => 'Actualizar';

  @override
  String get adminUsersPermUpdateSub =>
      'Editar metadatos y elementos de la biblioteca';

  @override
  String get adminUsersPermDelete => 'Borrar';

  @override
  String get adminUsersPermUpload => 'Subir';

  @override
  String get adminUsersPermExplicit => 'Contenido explícito';

  @override
  String get adminUsersLibraryAccess => 'Acceso a bibliotecas';

  @override
  String get adminUsersAccessAllLibraries => 'Acceso a todas las bibliotecas';

  @override
  String get adminUsersCreateUser => 'Crear usuario';

  @override
  String get adminUsersSaveChanges => 'Guardar cambios';

  @override
  String get adminUsersUsernameRequired =>
      'El nombre de usuario es obligatorio';

  @override
  String get adminUsersPickLibrary =>
      'Elige al menos una biblioteca o activa el acceso a todas';

  @override
  String get adminUsersPasswordRequired => 'La contraseña es obligatoria';

  @override
  String get adminUsersUserCreated => 'Usuario creado';

  @override
  String get adminUsersUserUpdated => 'Usuario actualizado';

  @override
  String get adminUsersFailedCreate => 'No se ha podido crear el usuario';

  @override
  String get adminUsersFailedUpdate => 'No se ha podido actualizar el usuario';

  @override
  String get adminUsersThisUser => 'este usuario';

  @override
  String get adminUsersDeleteUserTitle => '¿Borrar usuario?';

  @override
  String adminUsersDeleteUserContent(String name) {
    return '¿Borrar $name definitivamente?';
  }

  @override
  String adminUsersUserDeleted(String name) {
    return '$name borrado';
  }

  @override
  String get adminUsersFailedDelete => 'No se ha podido borrar el usuario';

  @override
  String get adminUsersUnlinkOpenId => 'Desvincular OpenID';

  @override
  String get adminUsersUnlinkOpenIdTitle => '¿Desvincular OpenID?';

  @override
  String adminUsersUnlinkOpenIdContent(String name) {
    return '¿Quitar la conexión OpenID de $name? Tendrá que iniciar sesión con OpenID de nuevo para volver a vincularla.';
  }

  @override
  String get adminUsersOpenIdUnlinked => 'OpenID desvinculado';

  @override
  String get adminUsersFailedUnlinkOpenId =>
      'No se ha podido desvincular OpenID';

  @override
  String adminUsersByAuthor(String author) {
    return 'de $author';
  }

  @override
  String get adminUsersListened => 'Escuchado';

  @override
  String get adminUsersStartedAtPosition => 'Posición inicial';

  @override
  String get adminUsersEndedAtPosition => 'Posición final';

  @override
  String get adminUsersTotalDuration => 'Duración total';

  @override
  String get adminUsersStarted => 'Inicio';

  @override
  String get adminUsersUpdated => 'Actualizado';

  @override
  String get adminUsersClient => 'Cliente';

  @override
  String get adminUsersDevice => 'Dispositivo';

  @override
  String get adminUsersOs => 'SO';

  @override
  String get adminUsersPlayMethod => 'Método de reproducción';

  @override
  String get adminUsersPlayDirect => 'Reproducción directa';

  @override
  String get adminUsersPlayDirectStream => 'Streaming directo';

  @override
  String get adminUsersPlayTranscode => 'Transcodificación';

  @override
  String get adminUsersPlayLocal => 'Local';

  @override
  String get adminPodcastsCheckNewEpisodesTitle => 'Buscar episodios nuevos';

  @override
  String get adminPodcastsCheckNewEpisodesContent =>
      'Se revisarán los feeds RSS de todos los podcasts y se descargarán los episodios nuevos (si la descarga automática está activada).';

  @override
  String get adminPodcastsCheckNewEpisodesSubtitle =>
      'Revisar el feed RSS y descargar episodios nuevos';

  @override
  String get adminPodcastsCheck => 'Buscar';

  @override
  String get adminPodcastsCheckingForNew => 'Buscando episodios nuevos…';

  @override
  String get adminPodcastsCheckingForNewDots => 'Buscando episodios nuevos...';

  @override
  String get adminPodcastsFailedCheckEpisodes =>
      'No se han podido comprobar los episodios';

  @override
  String get adminPodcastsCheckFeedsTooltip =>
      'Buscar episodios nuevos en los feeds';

  @override
  String get adminPodcastsNoPodcastsYet => 'Aún no hay podcasts';

  @override
  String get adminPodcastsTapPlusHint =>
      'Toca + para buscar y añadir programas';

  @override
  String adminPodcastsEpisodesCount(int count) {
    return '$count episodios';
  }

  @override
  String get adminPodcastsAddPodcast => 'Añadir podcast';

  @override
  String get adminPodcastsCouldNotFindFeed =>
      'No se ha encontrado el feed del podcast';

  @override
  String get adminPodcastsSearchHint => 'Buscar podcasts…';

  @override
  String get adminPodcastsSearchItunesHint => 'Buscar en iTunes...';

  @override
  String adminPodcastsSearchItunesFor(String query) {
    return 'Buscar \"$query\" en iTunes';
  }

  @override
  String get adminPodcastsNoPodcastsFound => 'No se han encontrado podcasts';

  @override
  String get adminPodcastsRelToday => 'Hoy';

  @override
  String adminPodcastsWeeksAgo(int count) {
    return 'hace $count sem';
  }

  @override
  String adminPodcastsMonthsAgo(int count) {
    return 'hace $count mes(es)';
  }

  @override
  String adminPodcastsYearsAgo(int count) {
    return 'hace $count año(s)';
  }

  @override
  String adminPodcastsUpdated(String when) {
    return 'Actualizado $when';
  }

  @override
  String get adminPodcastsGenreAll => 'Todos';

  @override
  String get adminPodcastsGenreTrending => 'Tendencias';

  @override
  String get adminPodcastsGenreArts => 'Arte';

  @override
  String get adminPodcastsGenreComedy => 'Comedia';

  @override
  String get adminPodcastsGenreEducation => 'Educación';

  @override
  String get adminPodcastsGenreTvFilm => 'TV y cine';

  @override
  String get adminPodcastsGenreMusic => 'Música';

  @override
  String get adminPodcastsGenreNews => 'Noticias';

  @override
  String get adminPodcastsGenreReligion => 'Religión';

  @override
  String get adminPodcastsGenreScience => 'Ciencia';

  @override
  String get adminPodcastsGenreSports => 'Deportes';

  @override
  String get adminPodcastsGenreTechnology => 'Tecnología';

  @override
  String get adminPodcastsGenreBusiness => 'Negocios';

  @override
  String get adminPodcastsGenreFiction => 'Ficción';

  @override
  String get adminPodcastsGenreSocietyCulture => 'Sociedad y cultura';

  @override
  String get adminPodcastsGenreHealthFitness => 'Salud y deporte';

  @override
  String get adminPodcastsGenreTrueCrime => 'True crime';

  @override
  String get adminPodcastsGenreHistory => 'Historia';

  @override
  String get adminPodcastsGenreKidsFamily => 'Niños y familia';

  @override
  String get adminPodcastsPodcastFallback => 'Podcast';

  @override
  String get adminPodcastsEpisodeFallback => 'Episodio';

  @override
  String get adminPodcastsNoFeedFound => 'No se ha encontrado la URL del feed';

  @override
  String get adminPodcastsNoFeedAvailable => 'No hay URL de feed disponible';

  @override
  String adminPodcastsAddedToLibrary(String title) {
    return '$title añadido a la biblioteca';
  }

  @override
  String adminPodcastsFailedToAdd(String title) {
    return 'No se ha podido añadir $title';
  }

  @override
  String adminPodcastsEpisodesInFeed(int count) {
    return '$count episodios en el feed';
  }

  @override
  String adminPodcastsMoreEpisodes(int count) {
    return '+ $count episodios más';
  }

  @override
  String get adminPodcastsAdding => 'Añadiendo…';

  @override
  String get adminPodcastsAddToLibrary => 'Añadir a la biblioteca';

  @override
  String get adminPodcastsRemoveShowTitle => '¿Eliminar programa?';

  @override
  String adminPodcastsRemoveShowContent(String title) {
    return '¿Eliminar \"$title\" y todos sus episodios del servidor? Esta acción no se puede deshacer.';
  }

  @override
  String adminPodcastsRemovedShow(String title) {
    return '\"$title\" eliminado';
  }

  @override
  String get adminPodcastsFailedRemoveShow =>
      'No se ha podido eliminar el programa';

  @override
  String get adminPodcastsRemoveShowTooltip => 'Eliminar programa';

  @override
  String get adminPodcastsSelectMultipleTooltip => 'Seleccionar varios';

  @override
  String adminPodcastsDownloadedCount(int count) {
    return '$count descargados';
  }

  @override
  String get adminPodcastsTabDownloaded => 'Descargados';

  @override
  String get adminPodcastsTabFeed => 'Feed';

  @override
  String get adminPodcastsTabSettings => 'Ajustes';

  @override
  String adminPodcastsDownloadingEpisode(String title) {
    return 'Descargando \"$title\"';
  }

  @override
  String get adminPodcastsFailedDownload => 'Error al descargar';

  @override
  String get adminPodcastsDeleteEpisodeTitle => '¿Borrar episodio?';

  @override
  String adminPodcastsDeleteEpisodeContent(String title) {
    return '¿Borrar \"$title\"?';
  }

  @override
  String get adminPodcastsDeleted => 'Borrado';

  @override
  String get adminPodcastsFailed => 'Error';

  @override
  String get adminPodcastsDeleteEpisodesTitle => '¿Borrar episodios?';

  @override
  String adminPodcastsDeleteEpisodesContent(int count) {
    return '¿Borrar $count episodio(s) del servidor?';
  }

  @override
  String adminPodcastsDeletedEpisodes(int count) {
    return '$count episodio(s) borrado(s)';
  }

  @override
  String get adminPodcastsBrowseFeedToDownload =>
      'Explora el feed para descargar';

  @override
  String get adminPodcastsDownloadingDots => 'Descargando...';

  @override
  String adminPodcastsDeleteEpisodesCount(int count) {
    return 'Borrar $count episodio(s)';
  }

  @override
  String adminPodcastsDownloadingCount(int count) {
    return 'Descargando $count episodio(s)';
  }

  @override
  String adminPodcastsDownloadEpisodesCount(int count) {
    return 'Descargar $count episodio(s)';
  }

  @override
  String get adminPodcastsLookForEpisodesAfter =>
      'Buscar episodios posteriores a';

  @override
  String get adminPodcastsSelectDate => 'Seleccionar fecha';

  @override
  String get adminPodcastsMaxEpisodes => 'Máximo de episodios a descargar';

  @override
  String adminPodcastsNoNewEpisodesAfter(String date) {
    return 'No hay episodios nuevos después del $date';
  }

  @override
  String adminPodcastsFoundNewEpisodes(int count) {
    return '$count episodio(s) nuevo(s), descargando';
  }

  @override
  String get adminPodcastsFailedToCheckNew =>
      'No se han podido buscar episodios nuevos';

  @override
  String get adminPodcastsCheckAndDownload => 'Buscar y descargar';

  @override
  String get adminPodcastsMatchPodcast => 'Identificar podcast';

  @override
  String get adminPodcastsMatchPodcastSubtitle =>
      'Buscar en iTunes para actualizar portada y metadatos';

  @override
  String get adminPodcastsAutoDownloadNewEpisodes =>
      'Descargar episodios nuevos automáticamente';

  @override
  String get adminPodcastsAutoDownloadOnSubtitle =>
      'El servidor descarga los episodios nuevos automáticamente';

  @override
  String get adminPodcastsAutoDownloadOffSubtitle =>
      'Los episodios nuevos no se descargan automáticamente';

  @override
  String get adminPodcastsFailedAutoDownloadUpdate =>
      'No se ha podido cambiar la descarga automática';

  @override
  String get adminPodcastsMaxEpisodesToKeep =>
      'Máximo de episodios a conservar';

  @override
  String get adminPodcastsMaxEpisodesToKeepHelp =>
      'Con 0 se conservan todos. Tras descargar automáticamente un episodio nuevo, Audiobookshelf elimina el más antiguo si el programa supera este límite.';

  @override
  String get adminPodcastsNoEpisodeLimit => 'Sin límite';

  @override
  String get adminPodcastsEpisodeLimitInvalid =>
      'Introduce 0 o un número entero';

  @override
  String get adminPodcastsCheckSchedule => 'Programación de búsqueda';

  @override
  String get adminPodcastsFrequency => 'Frecuencia';

  @override
  String get adminPodcastsFreqHourly => 'Cada hora';

  @override
  String get adminPodcastsFreqDaily => 'Diaria';

  @override
  String get adminPodcastsFreqWeekly => 'Semanal';

  @override
  String get adminPodcastsDay => 'Día';

  @override
  String get adminPodcastsTime => 'Hora';

  @override
  String get adminPodcastsDaySun => 'Dom';

  @override
  String get adminPodcastsDayMon => 'Lun';

  @override
  String get adminPodcastsDayTue => 'Mar';

  @override
  String get adminPodcastsDayWed => 'Mié';

  @override
  String get adminPodcastsDayThu => 'Jue';

  @override
  String get adminPodcastsDayFri => 'Vie';

  @override
  String get adminPodcastsDaySat => 'Sáb';

  @override
  String get adminPodcastsFeedUrl => 'URL del feed';

  @override
  String get adminPodcastsBack => 'Atrás';

  @override
  String get adminPodcastsRootOnly => 'Solo root';

  @override
  String get adminPodcastsDeleting => 'Borrando...';

  @override
  String get adminPodcastsDeleteEpisode => 'Borrar episodio';

  @override
  String adminPodcastsSeasonChip(String season) {
    return 'Temporada $season';
  }

  @override
  String adminPodcastsEpChip(String number) {
    return 'Ep. $number';
  }

  @override
  String get adminPodcastsApplyingMatch => 'Aplicando coincidencia...';

  @override
  String get adminPodcastsNoResults => 'Sin resultados';

  @override
  String get adminPodcastsPodcastMatched =>
      'Podcast identificado y actualizado';

  @override
  String get adminPodcastsFailedMatch =>
      'No se ha podido identificar el podcast';

  @override
  String get adminPodcastsSelectAll => 'Seleccionar todo';

  @override
  String get adminPodcastsSelectAllNew => 'Solo nuevos';

  @override
  String get adminPodcastsSortNewestFirst => 'Más recientes primero';

  @override
  String get adminPodcastsSortOldestFirst => 'Más antiguos primero';

  @override
  String get adminPodcastsEditInfo => 'Editar información';

  @override
  String get adminPodcastsEditInfoSubtitle =>
      'Cambiar título, descripción, portada y más';

  @override
  String get adminPodcastsEditTitle => 'Editar podcast';

  @override
  String get adminPodcastsReleaseDate => 'Fecha de publicación';

  @override
  String get adminPodcastsExplicit => 'Explícito';

  @override
  String get adminPodcastsExplicitSubtitle =>
      'Marcar este podcast como explícito';

  @override
  String get episodeListEpisodeFallback => 'Episodio';

  @override
  String get episodeListUnknownPodcast => 'Podcast desconocido';

  @override
  String episodeListMarkedFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios marcados como terminados',
      one: '1 episodio marcado como terminado',
    );
    return '$_temp0';
  }

  @override
  String episodeListMarkedUnfinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios marcados como no terminados',
      one: '1 episodio marcado como no terminado',
    );
    return '$_temp0';
  }

  @override
  String get episodeListUnsubscribeFromNewEpisodes =>
      'Cancelar suscripción a episodios nuevos';

  @override
  String get episodeListSubscribeToNewEpisodes =>
      'Suscribirse a episodios nuevos';

  @override
  String get episodeListSubscribeTitle => '¿Suscribirte a este podcast?';

  @override
  String get episodeListSubscribeContent =>
      'Los episodios nuevos se descargarán y se añadirán a tu cola de En curso cuando aparezcan en el servidor.';

  @override
  String get episodeListSubscribe => 'Suscribirse';

  @override
  String get episodeListShowFinishedEpisodes => 'Mostrar episodios terminados';

  @override
  String get episodeListHideFinishedEpisodes => 'Ocultar episodios terminados';

  @override
  String get episodeListHideFinished => 'Ocultar terminados';

  @override
  String get episodeListShowSettings => 'Ajustes del programa';

  @override
  String get episodeListPlaysNewerToOlder =>
      'Reproduce del más nuevo al más antiguo';

  @override
  String get episodeListPlaysOlderToNewer =>
      'Reproduce del más antiguo al más nuevo';

  @override
  String episodeListEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String episodeListUnfinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin terminar',
      one: '1 sin terminar',
    );
    return '$_temp0';
  }

  @override
  String get episodeListAutoDownloadChip => 'Descarga automática';

  @override
  String get episodeListSubscribedChip => 'Suscrito';

  @override
  String get episodeListExplicitChip => 'Explícito';

  @override
  String get episodeListSortNewest => 'Más recientes';

  @override
  String get episodeListSortOldest => 'Más antiguos';

  @override
  String get episodeListSortBy => 'Ordenar episodios';

  @override
  String get episodeListSortPubDate => 'Fecha de publicación';

  @override
  String get episodeListSortTitle => 'Título';

  @override
  String get episodeListSortSeason => 'Temporada';

  @override
  String get episodeListSortEpisode => 'Número de episodio';

  @override
  String get episodeListSortFileName => 'Nombre de archivo';

  @override
  String get episodeListSortReverseHint =>
      'Toca otra vez para invertir el orden';

  @override
  String episodeListAddedToAbsorbing(String title) {
    return '\"$title\" añadido a En curso';
  }

  @override
  String get episodeDetailEpisodeFallback => 'Episodio';

  @override
  String get episodeDetailMarkedNotFinished => 'Marcado como no terminado';

  @override
  String get episodeDetailMarkedFinishedNice =>
      'Marcado como terminado. ¡Genial!';

  @override
  String get episodeDetailMarkAbsorbedContent =>
      'Tu progreso en este episodio pasará al 100%.';

  @override
  String get episodeDetailResetProgressContent =>
      'Se borrará todo el progreso de este episodio y volverá al principio. Esto no se puede deshacer.';

  @override
  String get episodeDetailToday => 'Hoy';

  @override
  String get episodeDetailYesterday => 'Ayer';

  @override
  String episodeDetailDaysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String episodeDetailWeeksAgo(int count) {
    return 'hace $count sem';
  }

  @override
  String episodeDetailDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String episodeDetailDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get episodeDetailResume => 'Reanudar';

  @override
  String get episodeDetailPlayEpisode => 'Reproducir episodio';

  @override
  String episodeDetailEpisodeNumber(String number) {
    return 'Episodio $number';
  }

  @override
  String episodeDetailSeasonNumber(String number) {
    return 'Temporada $number';
  }

  @override
  String get editMetadataUpdatedFromMatch =>
      'Metadatos actualizados desde la coincidencia';

  @override
  String editMetadataConfirmMatch(String title) {
    return 'Se actualizarán los metadatos de este libro en el servidor con:\n\n\"$title\"\n\nSe sobrescribirán todos los campos y la portada en el servidor.';
  }

  @override
  String editMetadataConfirmMatchWithAuthor(String title, String author) {
    return 'Se actualizarán los metadatos de este libro en el servidor con:\n\n\"$title\" de $author\n\nSe sobrescribirán todos los campos y la portada en el servidor.';
  }

  @override
  String get seriesBooksFindMissingTitle => 'Buscar libros que faltan';

  @override
  String get seriesBooksFindMissingContent =>
      'Busca en Audible libros de esta serie que quizá falten en tu biblioteca.\n\nPrimero se comparan por ASIN (si tu servidor los tiene) y, si no, por título. Los resultados pueden no ser del todo exactos.';

  @override
  String get seriesBooksCouldNotFindOnAudible =>
      'No se ha encontrado esta serie en Audible';

  @override
  String seriesBooksMarkAllNotFinishedContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se quitará el estado de terminado a los $count libros de esta serie.',
      one: 'Se quitará el estado de terminado al único libro de esta serie.',
    );
    return '$_temp0';
  }

  @override
  String seriesBooksFullyAbsorbContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se marcarán como terminados los $count libros de esta serie.',
      one: 'Se marcará como terminado el único libro de esta serie.',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksUnmarkAll => 'Desmarcar todo';

  @override
  String get seriesBooksShowAllBooks => 'Mostrar todos los libros';

  @override
  String get seriesBooksGroupBySubSeries => 'Agrupar por subserie';

  @override
  String get seriesBooksLoadingSubSeries => 'Cargando subseries...';

  @override
  String seriesBooksBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksDone => 'Hecho';

  @override
  String get seriesBooksExplicitBadge => 'E';

  @override
  String get expandedCardStreaming => 'Streaming';

  @override
  String get expandedCardDeviceFallback => 'Dispositivo';

  @override
  String bookmarksScreenPositionInBook(String position, String bookTitle) {
    return '$position en $bookTitle';
  }

  @override
  String get bookmarksScreenClose => 'Cerrar';

  @override
  String get bookmarksScreenSortNewest => 'Recientes';

  @override
  String get bookmarksScreenSortPosition => 'Posición';

  @override
  String statsScreenStreakDays(int count) {
    return '$count d';
  }

  @override
  String statsScreenSessionCountOne(int count) {
    return '$count sesión';
  }

  @override
  String statsScreenSessionCountOther(int count) {
    return '$count sesiones';
  }

  @override
  String get statsScreenDayMon => 'Lun';

  @override
  String get statsScreenDayTue => 'Mar';

  @override
  String get statsScreenDayWed => 'Mié';

  @override
  String get statsScreenDayThu => 'Jue';

  @override
  String get statsScreenDayFri => 'Vie';

  @override
  String get statsScreenDaySat => 'Sáb';

  @override
  String get statsScreenDaySun => 'Dom';

  @override
  String statsScreenDurationHm(int h, int m) {
    return '$h h $m min';
  }

  @override
  String statsScreenDurationM(int m) {
    return '$m min';
  }

  @override
  String get statsScreenDurationLessThanMin => '<1 min';

  @override
  String get statsScreenDurationZero => '0 min';

  @override
  String statsScreenDurationShortH(int h) {
    return '${h}h';
  }

  @override
  String statsScreenDurationShortM(int m) {
    return '${m}m';
  }

  @override
  String get statsScreenCouldNotLoadItem =>
      'No se ha podido cargar el elemento';

  @override
  String get statsScreenCouldNotFindEpisode =>
      'No se ha encontrado el episodio';

  @override
  String statsScreenByAuthor(String author) {
    return 'de $author';
  }

  @override
  String get statsScreenListened => 'Escuchado';

  @override
  String get sessionEditTitle => 'Editar sesión';

  @override
  String get sessionDayLabel => 'Día';

  @override
  String get sessionEndPosition => 'Posición final';

  @override
  String get sessionEndPositionHint =>
      'Cambiarlo también puede actualizar tu progreso actual.';

  @override
  String get statsViewSessions => 'Ver sesiones';

  @override
  String statsSessionsForDate(String date) {
    return 'Sesiones del $date';
  }

  @override
  String get statsNoSessionsForDate => 'No hay sesiones de escucha este día';

  @override
  String get statsSearchSessions => 'Buscar sesiones';

  @override
  String get statsNoSessionSearchResults =>
      'No hay sesiones que coincidan con tu búsqueda';

  @override
  String get statsSessionsLoadFailed =>
      'No se han podido cargar las sesiones de este día';

  @override
  String get sessionDeleteConfirmTitle => '¿Borrar sesión?';

  @override
  String get sessionDeleteConfirmBody =>
      'Se borrará la sesión y su tiempo se restará de tus totales de escucha. No se puede deshacer.';

  @override
  String get sessionSaved => 'Sesión actualizada';

  @override
  String get sessionDeleted => 'Sesión borrada';

  @override
  String get sessionSaveFailed => 'No se han podido guardar los cambios';

  @override
  String get sessionDeleteFailed => 'No se ha podido borrar esta sesión';

  @override
  String get statsScreenStartedAtPosition => 'Posición inicial';

  @override
  String get statsScreenEndedAtPosition => 'Posición final';

  @override
  String get statsScreenTotalDuration => 'Duración total';

  @override
  String get statsScreenStarted => 'Inicio';

  @override
  String get statsScreenUpdated => 'Actualizado';

  @override
  String get statsScreenClient => 'Cliente';

  @override
  String get statsScreenDevice => 'Dispositivo';

  @override
  String get statsScreenOs => 'SO';

  @override
  String get statsScreenPlayMethod => 'Método de reproducción';

  @override
  String get statsScreenLoading => 'Cargando...';

  @override
  String get statsScreenJumpToStart => 'Ir al inicio';

  @override
  String get statsScreenJumpToEnd => 'Ir al final';

  @override
  String get statsScreenPlayMethodDirect => 'Reproducción directa';

  @override
  String get statsScreenPlayMethodDirectStream => 'Streaming directo';

  @override
  String get statsScreenPlayMethodTranscode => 'Transcodificación';

  @override
  String get statsScreenPlayMethodLocal => 'Local';

  @override
  String get statsScreenAmLabel => 'a. m.';

  @override
  String get statsScreenPmLabel => 'p. m.';

  @override
  String statsScreenDateAtTime(
    String month,
    int day,
    int year,
    int hour,
    String minute,
    String ampm,
  ) {
    return '$day $month $year, $hour:$minute $ampm';
  }

  @override
  String get statsScreenMonthJan => 'ene';

  @override
  String get statsScreenMonthFeb => 'feb';

  @override
  String get statsScreenMonthMar => 'mar';

  @override
  String get statsScreenMonthApr => 'abr';

  @override
  String get statsScreenMonthMay => 'may';

  @override
  String get statsScreenMonthJun => 'jun';

  @override
  String get statsScreenMonthJul => 'jul';

  @override
  String get statsScreenMonthAug => 'ago';

  @override
  String get statsScreenMonthSep => 'sept';

  @override
  String get statsScreenMonthOct => 'oct';

  @override
  String get statsScreenMonthNov => 'nov';

  @override
  String get statsScreenMonthDec => 'dic';

  @override
  String get upcomingReleasesTitle => 'Próximos lanzamientos';

  @override
  String get upcomingReleasesRescanTitle => '¿Volver a escanear?';

  @override
  String upcomingReleasesRescanContent(int days) {
    return 'Estos resultados tienen $days días. Las fechas de lanzamiento pueden haber cambiado, ¿quieres volver a escanear?';
  }

  @override
  String get upcomingReleasesNotNow => 'Ahora no';

  @override
  String get upcomingReleasesRescan => 'Reescanear';

  @override
  String get upcomingReleasesRescanReleaseDate => 'Volver a buscar la fecha';

  @override
  String get upcomingReleasesRescanning => 'Reescaneando...';

  @override
  String upcomingReleasesUpdatedWithDate(String date) {
    return 'Actualizado: $date';
  }

  @override
  String get upcomingReleasesNoReleaseDateFound =>
      'No se ha encontrado fecha de lanzamiento';

  @override
  String get upcomingReleasesRescanFailed => 'Ha fallado el reescaneo';

  @override
  String get upcomingReleasesRemoveFromList => 'Quitar de la lista';

  @override
  String get upcomingReleasesRemovedFromList => 'Quitado de la lista';

  @override
  String get upcomingReleasesDateChip => 'Fecha';

  @override
  String upcomingReleasesCheckingSeries(String name, int processed, int total) {
    return 'Comprobando $name... ($processed/$total)';
  }

  @override
  String get upcomingReleasesLoadingSeries => 'Cargando series...';

  @override
  String get upcomingReleasesScannedToday => '(escaneado hoy)';

  @override
  String get upcomingReleasesScannedYesterday => '(escaneado ayer)';

  @override
  String upcomingReleasesScannedDaysAgo(int days) {
    return '(escaneado hace $days días)';
  }

  @override
  String upcomingReleasesUpcomingCount(int count) {
    return '$count próximos';
  }

  @override
  String upcomingReleasesRecentCount(int count) {
    return '$count recientes';
  }

  @override
  String get upcomingReleasesNoneFound =>
      'No hay lanzamientos próximos ni recientes';

  @override
  String upcomingReleasesAcrossSeries(String summary, int count) {
    return '$summary en $count series';
  }

  @override
  String upcomingReleasesCheckedSeries(int count) {
    return '$count series comprobadas en Audible';
  }

  @override
  String upcomingReleasesDateFormat(String month, int day, int year) {
    return '$day $month $year';
  }

  @override
  String upcomingReleasesSequenceLabel(String sequence) {
    return '#$sequence';
  }

  @override
  String get upcomingReleasesBadgeUpcoming => 'PRÓXIMO';

  @override
  String get upcomingReleasesBadgeAdded => 'AÑADIDO';

  @override
  String get upcomingReleasesBadgeMissing => 'FALTA';

  @override
  String get upcomingReleasesScanSettingsTitle => 'Ajustes de escaneo';

  @override
  String get upcomingReleasesFinishedAfterTitle =>
      'Dar una serie por terminada tras';

  @override
  String get upcomingReleasesFinishedAfterDesc =>
      'Las series cuyo último libro sea más antiguo se omiten al escanear y solo se revisan cada uno o dos meses.';

  @override
  String upcomingReleasesFinishedAfterYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesFinishedAfterNever => 'Nunca';

  @override
  String get upcomingReleasesSkippedTitle => 'Series omitidas';

  @override
  String get upcomingReleasesSkippedNone => 'Aún no se ha omitido nada';

  @override
  String upcomingReleasesSkippedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count omitidas',
      one: '1 omitida',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesSkippedLastBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Último libro hace $count años',
      one: 'Último libro hace 1 año',
      zero: 'Último libro hace menos de un año',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesSkippedUnmatched =>
      'No se ha encontrado esta serie en Audible';

  @override
  String get upcomingReleasesSkippedScanNow => 'Escanear ahora';

  @override
  String get upcomingReleasesSkippedAlwaysScan => 'Escanear siempre';

  @override
  String get upcomingReleasesSkippedNeverScan => 'No escanear nunca';

  @override
  String upcomingReleasesSkippedScanFound(String name) {
    return 'Hay novedades en $name';
  }

  @override
  String upcomingReleasesSkippedScanNone(String name) {
    return 'Nada nuevo en $name';
  }

  @override
  String get upcomingReleasesSkippedOtherLibrary =>
      'Esta lista es de otra biblioteca. Vuelve a escanear para actualizarla.';

  @override
  String get upcomingReleasesChipUpcoming => 'Próximos';

  @override
  String upcomingReleasesChipMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count',
      one: 'Falta 1',
      zero: 'Faltan',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesNoMissing => 'No falta ningún libro';

  @override
  String get upcomingReleasesScanSeries => 'Escanear series';

  @override
  String get upcomingReleasesScanUpcomingOption => 'Próximos lanzamientos';

  @override
  String get upcomingReleasesScanUpcomingOptionDesc =>
      'Escaneo rápido de libros nuevos y próximos';

  @override
  String get upcomingReleasesScanDeepOption => 'Escaneo profundo';

  @override
  String get upcomingReleasesScanDeepOptionDesc =>
      'También busca libros que faltan en todas las series; tarda más';

  @override
  String get upcomingReleasesFirstScanNote =>
      'El primer escaneo revisa todas las series en Audible y puede tardar unos minutos. Los siguientes van mucho más rápido cuando tus series ya están clasificadas.';

  @override
  String get upcomingReleasesLastScanReport => 'Informe del último escaneo';

  @override
  String upcomingReleasesReportChecked(int count) {
    return 'Comprobadas en Audible: $count';
  }

  @override
  String upcomingReleasesReportSkipped(int count) {
    return 'Omitidas: $count';
  }

  @override
  String upcomingReleasesReportUnmatched(int count) {
    return 'Sin coincidencia en Audible: $count';
  }

  @override
  String upcomingReleasesReportFailed(int count) {
    return 'Con error al comprobar: $count';
  }

  @override
  String upcomingReleasesReportFound(int upcoming, int recent) {
    return 'Próximos: $upcoming, recientes: $recent';
  }

  @override
  String upcomingReleasesReportFoundDeep(
    int upcoming,
    int recent,
    int missing,
  ) {
    return 'Próximos: $upcoming, recientes: $recent, faltan: $missing';
  }

  @override
  String upcomingReleasesReportMore(int count) {
    return '+$count más';
  }

  @override
  String get upcomingReleasesBadgeNew => 'NUEVO';

  @override
  String get upcomingReleasesOpenSeries => 'Abrir la serie en Audible';

  @override
  String get upcomingReleasesOpenLibrarySeries =>
      'Abrir la serie en la biblioteca';

  @override
  String get upcomingReleasesAsinCopied => 'ASIN de la serie copiado';

  @override
  String get upcomingReleasesSetSeriesAsin => 'Indicar ASIN de la serie';

  @override
  String get upcomingReleasesSetAsinInstructions =>
      'Busca la serie en audible.com y copia el enlace de la página: el ASIN es el código de 10 caracteres que empieza por B0 (como B08S2YN3YS). También puedes pegar el enlace completo.';

  @override
  String get upcomingReleasesSetAsinHint => 'B0… o enlace de audible.com';

  @override
  String get upcomingReleasesSetAsinSave => 'Guardar';

  @override
  String get upcomingReleasesSetAsinInvalid =>
      'No hay ningún ASIN en ese texto';

  @override
  String get upcomingReleasesSetAsinSaved => 'Serie vinculada, escaneando';

  @override
  String upcomingReleasesRemoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quitar $count libros',
      one: 'Quitar libro',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemoveThisScan => 'Quitar de este escaneo';

  @override
  String get upcomingReleasesRemoveThisScanDesc =>
      'Puede volver en un escaneo futuro';

  @override
  String get upcomingReleasesRemoveForever =>
      'Quitar de este y de futuros escaneos';

  @override
  String get upcomingReleasesRemoveForeverDesc =>
      'Va a la lista de quitados; puedes restaurarlo cuando quieras';

  @override
  String get upcomingReleasesRemovedForeverToast =>
      'Quitado; no aparecerá en futuros escaneos';

  @override
  String get upcomingReleasesRemovedBooksTitle => 'Libros quitados';

  @override
  String upcomingReleasesRemovedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemovedNone => 'No hay libros quitados';

  @override
  String get upcomingReleasesRestore => 'Restaurar';

  @override
  String get upcomingReleasesRestoredToast => 'Restaurado';

  @override
  String get upcomingReleasesRestoredNextScan =>
      'Restaurado; aparecerá tras el próximo escaneo';

  @override
  String upcomingReleasesSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionados',
      one: '1 seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesBulkRequest => 'Solicitar';

  @override
  String get upcomingReleasesBulkRemove => 'Quitar';

  @override
  String upcomingReleasesBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quitados',
      one: '1 quitado',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes enviadas',
      one: '1 solicitud enviada',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestSkipped(int count) {
    return '$count omitidos';
  }

  @override
  String upcomingReleasesBulkScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series reescaneadas',
      one: '1 serie reescaneada',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkScanFound(int count) {
    return '$count con libros nuevos';
  }

  @override
  String get seriesExcludeFromScan => 'Excluir del escaneo de series';

  @override
  String get seriesIncludeInScan => 'Incluir en el escaneo de series';

  @override
  String get homeScreenEpisodeFallback => 'Episodio';

  @override
  String get libraryScreenUnknownTitle => 'Título desconocido';

  @override
  String get playlistDetailDefaultName => 'Lista de reproducción';

  @override
  String playlistDetailItemCount(int count) {
    return '$count elementos';
  }

  @override
  String get playlistDetailUnfinished => 'Sin terminar';

  @override
  String get playlistDetailRemoveFromPlaylist => 'Quitar de la lista';

  @override
  String get playlistDetailDone => 'Hecho';

  @override
  String playlistDetailItemsMarkedFinished(int count) {
    return '$count elementos marcados como terminados';
  }

  @override
  String playlistDetailItemsMarkedUnfinished(int count) {
    return '$count elementos marcados como no terminados';
  }

  @override
  String playlistDetailItemsRemoved(int count) {
    return '$count elementos quitados';
  }

  @override
  String playlistDetailAddedToAbsorbing(String title) {
    return '\"$title\" añadido a En curso';
  }

  @override
  String get collectionDetailDefaultName => 'Colección';

  @override
  String smartScopeBookCount(int count) {
    return 'Alcance inteligente · $count libros';
  }

  @override
  String get smartScopeNew => 'Nuevo alcance inteligente';

  @override
  String get smartScopeNewSubtitle =>
      'Guarda filtros como una lista que se actualiza sola';

  @override
  String get smartScopeEditTitle => 'Editar alcance inteligente';

  @override
  String get smartScopeIcon => 'Icono';

  @override
  String get smartScopePublic => 'Visible para todos los usuarios';

  @override
  String get smartScopeKobo => 'Sincronizar con Kobo';

  @override
  String get smartScopeRules => 'Reglas';

  @override
  String get smartScopeMatchAll => 'Cumplir todas';

  @override
  String get smartScopeMatchAny => 'Cumplir alguna';

  @override
  String get smartScopeAddRule => 'Añadir regla';

  @override
  String get smartScopeAddGroup => 'Añadir grupo';

  @override
  String get smartScopeGroup => 'Grupo';

  @override
  String get smartScopeStartFrom => 'Empezar desde';

  @override
  String get smartScopeFromScratch => 'Crear desde cero';

  @override
  String get smartScopeTplHasSeries => 'Tiene serie';

  @override
  String get smartScopeTplRecent => 'Añadidos recientemente';

  @override
  String get smartScopeTplPdf => 'Solo PDF';

  @override
  String get smartScopeTplNoGenres => 'Sin géneros';

  @override
  String get smartScopeTplEpub => 'Solo EPUB';

  @override
  String get smartScopeCounting => 'Contando...';

  @override
  String get smartScopeSort => 'Orden predeterminado';

  @override
  String get smartScopeAddSort => 'Añadir nivel de orden';

  @override
  String get smartScopeSortNone =>
      'Sin orden definido: los libros se ordenan por título.';

  @override
  String get smartScopeAscending => 'Ascendente';

  @override
  String get smartScopeDescending => 'Descendente';

  @override
  String get smartScopeDelete => 'Borrar alcance inteligente';

  @override
  String get smartScopeSaveFailed =>
      'No se ha podido guardar el alcance inteligente';

  @override
  String get smartScopeDeleteFailed =>
      'No se ha podido borrar el alcance inteligente';

  @override
  String get smartScopeLoadFailed =>
      'No se ha podido cargar el alcance inteligente';

  @override
  String get smartScopeUnsupportedRule =>
      'Esta regla solo se puede cambiar en la web de BookOrbit. Se conserva tal cual.';

  @override
  String get smartScopeAnd => 'y';

  @override
  String get smartScopeDays => 'días';

  @override
  String get smartScopeWeeks => 'semanas';

  @override
  String get smartScopeMonths => 'meses';

  @override
  String get smartScopePickDate => 'Elegir fecha';

  @override
  String get smartScopeAddValue => 'Añadir un valor';

  @override
  String get smartScopeValue => 'Valor';

  @override
  String get smartScopeCustomFields => 'Campos personalizados';

  @override
  String get smartScopeAnyProvider => 'Cualquier proveedor';

  @override
  String get smartScopeScoreOutstanding => 'Excelente';

  @override
  String get smartScopeScoreGood => 'Buena';

  @override
  String get smartScopeScoreFair => 'Aceptable';

  @override
  String get smartScopeScorePoor => 'Mala';

  @override
  String get smartScopeMb => 'MB';

  @override
  String get smartScopeMaxValues => 'Hasta 20 valores';

  @override
  String get scopeFieldTitle => 'Título';

  @override
  String get scopeFieldAuthor => 'Autor';

  @override
  String get scopeFieldSeries => 'Serie';

  @override
  String get scopeFieldSeriesIndex => 'Número en la serie';

  @override
  String get scopeFieldGenre => 'Género';

  @override
  String get scopeFieldTag => 'Etiqueta';

  @override
  String get scopeFieldReadStatus => 'Estado de lectura';

  @override
  String get scopeFieldReadProgress => 'Progreso de lectura';

  @override
  String get scopeFieldRating => 'Tu valoración';

  @override
  String get scopeFieldFormat => 'Formato';

  @override
  String get scopeFieldLibrary => 'Biblioteca';

  @override
  String get scopeFieldCollection => 'Colección';

  @override
  String get scopeFieldPublisher => 'Editorial';

  @override
  String get scopeFieldLanguage => 'Idioma';

  @override
  String get scopeFieldPublishedDate => 'Fecha de publicación';

  @override
  String get scopeFieldPublishedYear => 'Año de publicación';

  @override
  String get scopeFieldAddedAt => 'Fecha en que se añadió';

  @override
  String get scopeFieldStartedAt => 'Fecha de inicio';

  @override
  String get scopeFieldFinishedAt => 'Fecha de finalización';

  @override
  String get scopeFieldPageCount => 'Número de páginas';

  @override
  String get scopeFieldFileSize => 'Tamaño del archivo';

  @override
  String get scopeFieldCommunityRating => 'Valoración de la comunidad';

  @override
  String get scopeFieldCommunityRatingCount =>
      'Número de reseñas de la comunidad';

  @override
  String get scopeFieldMetadataScore => 'Puntuación de metadatos';

  @override
  String get scopeFieldIsbn => 'ISBN';

  @override
  String get scopeFieldDescription => 'Descripción';

  @override
  String get scopeFieldCover => 'Portada';

  @override
  String get scopeFieldAudioCover => 'Portada del audiolibro';

  @override
  String get scopeFieldFileAvailability => 'Disponibilidad del archivo';

  @override
  String get scopeFieldLockStatus => 'Estado de bloqueo';

  @override
  String get scopeFieldSeriesStatus => 'Estado de la serie';

  @override
  String get scopeSortUpdatedAt => 'Fecha de actualización';

  @override
  String get scopeSortLastReadAt => 'Última lectura';

  @override
  String get scopeSortRandom => 'Aleatorio';

  @override
  String get scopeOpContains => 'contiene';

  @override
  String get scopeOpNotContains => 'no contiene';

  @override
  String get scopeOpStartsWith => 'empieza por';

  @override
  String get scopeOpEndsWith => 'termina en';

  @override
  String get scopeOpEq => 'es';

  @override
  String get scopeOpNotEq => 'no es';

  @override
  String get scopeOpIsEmpty => 'está vacío';

  @override
  String get scopeOpIsNotEmpty => 'no está vacío';

  @override
  String get scopeOpGt => 'mayor que';

  @override
  String get scopeOpGte => 'como mínimo';

  @override
  String get scopeOpLt => 'menor que';

  @override
  String get scopeOpLte => 'como máximo';

  @override
  String get scopeOpBetween => 'entre';

  @override
  String get scopeOpIncludesAny => 'incluye alguno de';

  @override
  String get scopeOpIncludesAll => 'incluye todos';

  @override
  String get scopeOpExcludesAll => 'excluye todos';

  @override
  String get scopeOpBefore => 'antes de';

  @override
  String get scopeOpAfter => 'después de';

  @override
  String get scopeOpWithinLast => 'en los últimos';

  @override
  String get scopeOpIsMissing => 'falta';

  @override
  String get scopeOpIsPresent => 'está presente';

  @override
  String get scopeOpIsUnread => 'sin leer';

  @override
  String get scopeOpIsInProgress => 'está en curso';

  @override
  String get scopeOpIsFinished => 'está terminado';

  @override
  String get scopeOpIsLocked => 'está bloqueado';

  @override
  String get scopeOpIsUnlocked => 'está desbloqueado';

  @override
  String get scopeOpIsUpNext => 'es el siguiente';

  @override
  String get scopeOpIsTrue => 'es sí';

  @override
  String get scopeOpIsFalse => 'es no';

  @override
  String smartScopeMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros coinciden',
      one: '1 libro coincide',
      zero: 'Ningún libro coincide',
    );
    return '$_temp0';
  }

  @override
  String smartScopeDeleteConfirm(String name) {
    return '¿Borrar \"$name\"? No se puede deshacer.';
  }

  @override
  String collectionDetailBookCount(int count) {
    return '$count libros';
  }

  @override
  String get collectionDetailDone => 'Hecho';

  @override
  String collectionDetailAddedToAbsorbing(String title) {
    return '\"$title\" añadido a En curso';
  }

  @override
  String get audibleSeriesNoBooksFound => 'No hay libros en Audible';

  @override
  String get audibleSeriesFailedToLoad =>
      'No se pudo cargar la serie desde Audible';

  @override
  String audibleSeriesSummary(int total, int missing) {
    return '$total en Audible · faltan $missing';
  }

  @override
  String audibleSeriesSummaryWithUpcoming(
    int total,
    int missing,
    int upcoming,
  ) {
    return '$total en Audible · faltan $missing · próximos: $upcoming';
  }

  @override
  String audibleSeriesFilterMissing(int count) {
    return 'Faltan ($count)';
  }

  @override
  String audibleSeriesFilterUpcoming(int count) {
    return 'Próximos ($count)';
  }

  @override
  String audibleSeriesFilterAll(int count) {
    return 'Todos ($count)';
  }

  @override
  String get audibleSeriesSearching => 'Buscando en Audible...';

  @override
  String get audibleSeriesCompleteSeries => '¡Tienes la serie completa!';

  @override
  String get audibleSeriesNoUpcoming => 'No hay próximos lanzamientos';

  @override
  String get audibleSeriesUpcomingBadge => 'PRÓXIMO';

  @override
  String get audibleSeriesAbridged => 'Abreviado';

  @override
  String get audibleSeriesRegionTitle => 'Región de Audible';

  @override
  String get audibleSeriesOpenOnAudible => 'Abrir en Audible';

  @override
  String get audibleSeriesAddToCalendar => 'Añadir al calendario';

  @override
  String get audibleSeriesAddToUpcoming => 'Añadir a próximos lanzamientos';

  @override
  String get audibleSeriesAddedToUpcoming => 'Añadido a próximos lanzamientos';

  @override
  String get audibleSeriesAlreadyInUpcoming =>
      'Ya está en próximos lanzamientos';

  @override
  String get audibleSeriesCouldNotOpenAudible => 'No se pudo abrir Audible';

  @override
  String get audibleSeriesCouldNotOpenCalendar =>
      'No se pudo abrir el calendario';

  @override
  String audibleSeriesCalendarDescription(String seriesName) {
    return 'Nuevo audiolibro de la serie $seriesName';
  }

  @override
  String get authorBooksGroupBySeries => 'Agrupar por serie';

  @override
  String get authorBooksList => 'Lista';

  @override
  String get authorBooksGrid => 'Cuadrícula';

  @override
  String authorBooksBookCount(int count) {
    return '$count libros';
  }

  @override
  String get metadataLookupCover => 'Portada';

  @override
  String get metadataLookupChooseFields => 'Elige los campos a aplicar';

  @override
  String metadataLookupApplyFields(int count) {
    return 'Aplicar $count campos';
  }

  @override
  String metadataLookupFieldsSavedLocally(int count) {
    return '$count campos guardados en local';
  }

  @override
  String get metadataLookupOverrideLocalDisplay =>
      'Cambiar lo que se muestra aquí';

  @override
  String get equalizerPresetFlat => 'Plano';

  @override
  String get equalizerPresetVoiceBoost => 'Refuerzo de voz';

  @override
  String get equalizerPresetBassBoost => 'Refuerzo de graves';

  @override
  String get equalizerPresetTrebleBoost => 'Refuerzo de agudos';

  @override
  String get equalizerPresetPodcast => 'Podcast';

  @override
  String get equalizerPresetAudiobook => 'Audiolibro';

  @override
  String get equalizerPresetReduceNoise => 'Reducir ruido';

  @override
  String get equalizerPresetLoudness => 'Sonoridad';

  @override
  String equalizerEditingSavedNamed(String title) {
    return 'Editando el EQ guardado de \"$title\"';
  }

  @override
  String get equalizerEditingSavedGeneric => 'Editando el EQ guardado';

  @override
  String get equalizerPerBookEq => 'EQ por libro';

  @override
  String get notesDeleteNoteQuestion => '¿Borrar nota?';

  @override
  String notesDeleteNoteContent(String title) {
    return '¿Borrar \"$title\"?';
  }

  @override
  String get notesExport => 'Exportar';

  @override
  String get notesNewNote => 'Nueva nota';

  @override
  String get librarySortFilterUpcomingReleases => 'Escanear series';

  @override
  String get librarySortFilterMatchAllAuthorsSubtitle =>
      'Obtiene foto y biografía de cada autor del proveedor de metadatos';

  @override
  String get librarySortFilterUpcomingReleasesSubtitle =>
      'Busca en Audible libros próximos y que faltan en tus series';

  @override
  String sleepTimerSheetChaptersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count capítulos',
      one: 'Queda 1 capítulo',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetAddMinutesChip(int minutes) {
    return '+$minutes min';
  }

  @override
  String sleepTimerSheetAddChaptersChip(int count) {
    return '+$count cap.';
  }

  @override
  String sleepTimerSheetMinShort(int minutes) {
    return '$minutes min';
  }

  @override
  String sleepTimerSheetSecondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String sleepTimerSheetMinSecShort(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String sleepTimerSheetChaptersValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos',
      one: '1 capítulo',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetChaptersChip(int count) {
    return '$count cap.';
  }

  @override
  String sleepTimerSheetStartChapterSleep(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apagar tras $count capítulos',
      one: 'Apagar tras 1 capítulo',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerSheetRewindOnSleep => 'Retroceder al apagar';

  @override
  String get sleepTimerSheetShake => 'Agitar';

  @override
  String sleepTimerSheetAddsMinutes(int minutes) {
    return 'Añade $minutes min';
  }

  @override
  String get sleepTimerSheetAddsOneChapter => 'Añade 1 capítulo';

  @override
  String get sleepTimerSheetResetsToFull => 'Reinicia la duración completa';

  @override
  String get sleepTimerSheetTabSpecificChapter => 'Capítulo';

  @override
  String get sleepTimerSheetSpecificNoChapters => 'No hay capítulos';

  @override
  String sleepTimerSheetSpecificChapterFallback(int number) {
    return 'Capítulo $number';
  }

  @override
  String get sleepTimerSheetSpecificPassedShort => 'pasado';

  @override
  String get sleepTimerSheetSpecificStart => 'Inicio del capítulo';

  @override
  String get sleepTimerSheetSpecificEnd => 'Fin del capítulo';

  @override
  String get sleepTimerSheetSpecificEndsAt => 'El temporizador terminará en';

  @override
  String sleepTimerSheetSpecificCountdown(String countdown) {
    return 'en $countdown';
  }

  @override
  String get sleepTimerSheetSpecificAlreadyPassed => 'Este punto ya ha pasado';

  @override
  String get sleepTimerSheetSpecificStartButton => 'Iniciar temporizador';

  @override
  String get sleepTimerSheetSpecificStartButtonPassed => 'Ya ha pasado';

  @override
  String get timeAm => 'a. m.';

  @override
  String get timePm => 'p. m.';

  @override
  String get collectionPickerCollectionFallback => 'Colección';

  @override
  String collectionPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get playlistPickerPlaylistFallback => 'Lista de reproducción';

  @override
  String playlistPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get cardChaptersPlayFromChapterTitle =>
      '¿Reproducir desde el capítulo?';

  @override
  String cardChaptersPlayFromChapterContent(String title) {
    return '¿Empezar a reproducir desde \"$title\"?';
  }

  @override
  String get cardChaptersPlay => 'Reproducir';

  @override
  String get absorbingSharedToday => 'Hoy';

  @override
  String get absorbingSharedYesterday => 'Ayer';

  @override
  String get absorbingSharedMonday => 'Lunes';

  @override
  String get absorbingSharedTuesday => 'Martes';

  @override
  String get absorbingSharedWednesday => 'Miércoles';

  @override
  String get absorbingSharedThursday => 'Jueves';

  @override
  String get absorbingSharedFriday => 'Viernes';

  @override
  String get absorbingSharedSaturday => 'Sábado';

  @override
  String get absorbingSharedSunday => 'Domingo';

  @override
  String get absorbingSharedAm => 'a. m.';

  @override
  String get absorbingSharedPm => 'p. m.';

  @override
  String sectionDetailAddedToAbsorbing(String title) {
    return '\"$title\" añadido a En curso';
  }

  @override
  String get sectionDetailDoneBadge => 'Hecho';

  @override
  String get homeCustomizeAddGenreTitle => 'Añadir sección de género';

  @override
  String get homeCustomizeAddGenreSubtitle =>
      'Elige un género para mostrar en el inicio';

  @override
  String get homeSectionDoneBadge => 'Hecho';

  @override
  String get tipsSheetQuickBookmarksTitle => 'Marcadores rápidos';

  @override
  String get tipsSheetQuickBookmarksDesc =>
      'Mantén pulsado el botón de marcador de cualquier tarjeta para crear al instante un marcador en tu posición actual sin abrir el panel de marcadores.';

  @override
  String get tipsSheetCoverPlayPauseTitle => 'Reproducir/pausar en la portada';

  @override
  String get tipsSheetCoverPlayPauseDesc =>
      'Activa Reproducir/pausar en la portada en Ajustes, en Reproducción, y toca la portada de cualquier tarjeta para reproducir o pausar. Los controles de abajo pierden su botón de reproducción para hacer sitio.';

  @override
  String get tipsSheetFullScreenPlayerTitle =>
      'Reproductor a pantalla completa';

  @override
  String get tipsSheetFullScreenPlayerDesc =>
      'Desliza hacia arriba en cualquier tarjeta de En curso para abrir el reproductor a pantalla completa. Desliza hacia abajo para cerrarlo.';

  @override
  String get tipsSheetQuickAddAbsorbingTitle => 'Añadir rápido a En curso';

  @override
  String get tipsSheetQuickAddAbsorbingDesc =>
      'Desliza a la derecha cualquier libro de una lista (serie, autor, resultados de búsqueda) para añadirlo al instante a tu cola de En curso.';

  @override
  String get tipsSheetShakeExtendSleepTitle =>
      'Agita para alargar el temporizador';

  @override
  String get tipsSheetShakeExtendSleepDesc =>
      'Si tienes el temporizador de apagado activo y agitas el móvil, se añadirán minutos. Configura cuántos en Ajustes, en Temporizador de apagado.';

  @override
  String get tipsSheetSeriesNavigationTitle => 'Navegar por series';

  @override
  String get tipsSheetSeriesNavigationDesc =>
      'Toca el nombre de la serie en los detalles de un libro para ver todos sus libros en orden de lectura.';

  @override
  String get tipsSheetSwipeBetweenBooksTitle => 'Desliza entre libros';

  @override
  String get tipsSheetSwipeBetweenBooksDesc =>
      'Desliza a izquierda y derecha en la pantalla En curso para cambiar entre tus libros en curso. Con el modo de cola manual, las tarjetas son también tu cola, así que la siguiente se reproduce sola al terminar la actual.';

  @override
  String get tipsSheetTapToSeekTitle => 'Toca para saltar';

  @override
  String get tipsSheetTapToSeekDesc =>
      'Toca cualquier punto de la barra de progreso del capítulo o del libro para ir directamente ahí. También puedes arrastrar las barras para ajustar con precisión.';

  @override
  String get tipsSheetSpeedAdjustedTimeTitle => 'Tiempo según la velocidad';

  @override
  String get tipsSheetSpeedAdjustedTimeDesc =>
      'Todos los tiempos (posición, restante, capítulos, marcadores) se ajustan a tu velocidad de reproducción. ¿Escuchas a 1,5x? Los tiempos muestran lo que tardarás en realidad.';

  @override
  String get tipsSheetPlaybackHistoryTitle => 'Historial de reproducción';

  @override
  String get tipsSheetPlaybackHistoryDesc =>
      'Toca el botón Historial en cualquier tarjeta para ver cada reproducción, pausa, salto y cambio de velocidad. Toca un evento para volver a esa posición.';

  @override
  String get tipsSheetAutoRewindTitle => 'Retroceso automático';

  @override
  String get tipsSheetAutoRewindDesc =>
      'Al reanudar tras una pausa, Karbook retrocede unos segundos para que no pierdas el hilo. Cuanto más tiempo hayas estado fuera, más retrocede. Configúralo en Ajustes.';

  @override
  String get tipsSheetSeriesQueueModeTitle => 'Modo de cola por serie';

  @override
  String get tipsSheetSeriesQueueModeDesc =>
      'Cuando terminas un libro de una serie, Karbook puede reproducir automáticamente el siguiente. Pon el modo de cola en \"Serie\" en Ajustes.';

  @override
  String get tipsSheetOfflineModeTitle => 'Modo sin conexión';

  @override
  String get tipsSheetOfflineModeDesc =>
      'Toca la nube verde arriba en Inicio, Biblioteca o En curso para pasar a sin conexión. Se detiene la sincronización, no se gastan datos y solo se ven tus descargas. La nube se pone naranja mientras estás sin conexión; tócala de nuevo para reconectar. Una nube roja significa que se ha cerrado tu sesión: las descargas siguen funcionando y lo que escuches se sincroniza al volver a iniciar sesión.';

  @override
  String get tipsSheetUpcomingReleasesTitle => 'Próximos lanzamientos';

  @override
  String get tipsSheetUpcomingReleasesDesc =>
      'En la pestaña Series, vuelve a tocarla para abrir el panel de orden y filtros y elige Próximos lanzamientos para ver los libros nuevos y futuros de tus series, ordenados por fecha.';

  @override
  String get tipsSheetPerBookEqTitle => 'Ecualizador por libro';

  @override
  String get tipsSheetPerBookEqDesc =>
      'Cada libro recuerda su ecualizador. Ajusta el EQ una vez para una epopeya de ciencia ficción y la próxima vez sonará igual.';

  @override
  String get tipsSheetPerBookSpeedTitle => 'Velocidad por libro';

  @override
  String get tipsSheetPerBookSpeedDesc =>
      'La velocidad se guarda por libro. Pon el ensayo a 1,5x y la ficción dramática a 1,0x sin cambiarla cada vez.';

  @override
  String get tipsSheetAutoSleepWindowTitle => 'Franja de apagado automático';

  @override
  String get tipsSheetAutoSleepWindowDesc =>
      'Activa el temporizador automático en Ajustes, en Temporizador de apagado, y elige las horas en las que sueles dormirte. Se inicia solo si escuchas en esa franja.';

  @override
  String get tipsSheetSleepFadeChimeTitle => 'Fundido y aviso sonoro';

  @override
  String get tipsSheetSleepFadeChimeDesc =>
      'Cuando termina el temporizador, el audio se desvanece poco a poco y suena un aviso opcional para que no se corte a media frase.';

  @override
  String get tipsSheetCarModeTitle => 'Modo coche';

  @override
  String get tipsSheetCarModeDesc =>
      'Toca el icono del coche para pasar a un modo de botones gigantes, pensado para usarlo con más seguridad al conducir.';

  @override
  String get tipsSheetAudibleSeriesTitle => 'Buscar libros que faltan';

  @override
  String get tipsSheetAudibleSeriesDesc =>
      'Abre una serie y toca Buscar libros que faltan para compararla con la lista completa de Audible y ver cuáles no tienes.';

  @override
  String get tipsSheetTranscribeBookmarkTitle => 'Transcribir marcadores';

  @override
  String get tipsSheetTranscribeBookmarkDesc =>
      'Convierte en texto el audio de cualquier marcador, todo en tu dispositivo. Actívalo en Ajustes, en Avanzado > Transcripción, descarga un modelo y toca Transcribir en un marcador: el texto aparece en su nota, listo para corregir o compartir.';

  @override
  String get tipsSheetFindBetweenFormatsTitle =>
      'Salta entre audiolibro y ebook';

  @override
  String get tipsSheetFindBetweenFormatsDesc =>
      'Toca Buscar en ebook en una tarjeta para abrir el ebook por donde vas escuchando. En el lector, selecciona texto y toca los auriculares para iniciar el audiolibro justo ahí. La mayoría de libros necesitan Transcripción activada en Ajustes, en Avanzado. Un EPUB con narración funciona sin ella.';

  @override
  String get tipsSheetShareQuoteTitle => 'Compartir citas';

  @override
  String get tipsSheetShareQuoteDesc =>
      'Comparte un subrayado del ebook o la nota de un marcador como imagen con la cita sobre la portada. Busca la opción de compartir en los subrayados y en el panel de marcadores.';

  @override
  String get tipsSheetClipExportTitle => 'Exportar clips de audio';

  @override
  String get tipsSheetClipExportDesc =>
      'Abre un marcador y toca Exportar clip para recortar y guardar un fragmento de audio del libro, con la portada incluida: genial para compartir una escena favorita.';

  @override
  String get tipsSheetAllHighlightsTitle => 'Todos los subrayados juntos';

  @override
  String get tipsSheetAllHighlightsDesc =>
      'La página Todos los marcadores tiene una pestaña Subrayados con todos los subrayados de todos tus ebooks. Toca uno para compartirlo o volver al libro.';

  @override
  String get tipsSheetVolumeKeyPagesTitle => 'Pasar página con el volumen';

  @override
  String get tipsSheetVolumeKeyPagesDesc =>
      'Pasa las páginas del ebook con los botones de volumen. Actívalo en los ajustes del lector: dirección normal o invertida, y puede seguir activo aunque suene audio.';

  @override
  String get tipsSheetSettingsSyncTitle => 'Sincronizar ajustes';

  @override
  String get tipsSheetSettingsSyncDesc =>
      'Mantén tus ajustes, velocidades por libro y orden de En curso iguales en todos tus dispositivos con tu propio servidor WebDAV. Configúralo en Ajustes, en Copia de seguridad y sincronización.';

  @override
  String get tipsSheetNavLongPressTitle => 'Mantén pulsadas las pestañas';

  @override
  String get tipsSheetNavLongPressDesc =>
      'Mantén pulsada cualquier pestaña inferior y elige qué hace, como reproducir o pausar, buscar o ver los detalles del libro actual. Cámbialo después en Ajustes, en Avanzado, en Atajos al mantener pestañas.';

  @override
  String get tipsSheetReadAlongTitle => 'Leer a la vez en la tarjeta';

  @override
  String get tipsSheetReadAlongDesc =>
      'Toca Leer a la vez en una tarjeta y la portada deja paso a las palabras según se leen. Un EPUB con narración funciona al momento; otros audiolibros necesitan Transcripción activada. Tamaño, color y dónde se abre están en Ajustes, en Avanzado.';

  @override
  String get tipsSheetJumpUndoTitle => 'Deshacer un salto';

  @override
  String get tipsSheetJumpUndoDesc =>
      '¿Has tocado sin querer la barra de progreso? Toca Deshacer en la tarjeta justo después y volverás donde estabas.';

  @override
  String get tipsSheetReaderSwipeTitle => 'Desliza el reproductor del lector';

  @override
  String get tipsSheetReaderSwipeDesc =>
      'Mientras suena un libro en el lector, desliza el minirreproductor a derecha o izquierda para saltar. Deslízalo hacia arriba para el resto de controles.';

  @override
  String get tipsSheetSentenceModeTitle => 'Modo frase';

  @override
  String get tipsSheetSentenceModeDesc =>
      'Lee una frase cada vez, sin nada más en la página. Actívalo en los ajustes del lector.';

  @override
  String get tipsSheetTapZonesTitle => 'Tus propias zonas táctiles';

  @override
  String get tipsSheetTapZonesDesc =>
      'Elige qué hace tocar cada parte de la página y arrastra las líneas para redimensionar los cuadros. Busca Zonas táctiles en los ajustes del lector.';

  @override
  String get tipsSheetAutoScrollTitle => 'Desplazamiento automático';

  @override
  String get tipsSheetAutoScrollDesc =>
      'Toca Desplazamiento automático en el lector y las páginas avanzan solas. Arrastra el centro de la pantalla para cambiar la velocidad y toca para parar. Mantén pulsado el botón para ponerle un temporizador.';

  @override
  String get tipsSheetQuickMenuTitle => 'Mantén pulsado un libro';

  @override
  String get tipsSheetQuickMenuDesc =>
      'Mantén pulsado un libro en Inicio o en la Biblioteca para ver acciones rápidas sin abrir sus detalles.';

  @override
  String get tipsSheetShareStatsTitle => 'Comparte tus estadísticas';

  @override
  String get tipsSheetShareStatsDesc =>
      'Toca el botón de compartir en Estadísticas para convertir tu semana, mes o año de escucha y lectura en imágenes. Tú eliges qué incluyen.';

  @override
  String get tipsSheetLibrarySpeedTitle => 'Una velocidad por biblioteca';

  @override
  String get tipsSheetLibrarySpeedDesc =>
      'Da a cada biblioteca su velocidad y tiempos de salto predeterminados, para que los podcasts empiecen a más velocidad que los audiolibros. Está en Ajustes, en Biblioteca.';

  @override
  String get tipsSheetEditLayoutTitle => 'Organiza los botones de la tarjeta';

  @override
  String get tipsSheetEditLayoutDesc =>
      'Abre Más en una tarjeta y toca el lápiz para elegir qué botones aparecen y en qué orden.';

  @override
  String get tipsSheetAppLookTitle => 'Color de la portada';

  @override
  String get tipsSheetAppLookDesc =>
      'En Ajustes, en Apariencia, deja que la app tome el color del libro que escuchas. El fondo Tonal lleva ese color a todas las páginas.';

  @override
  String get tipsSectionListening => 'Escuchar';

  @override
  String get tipsSectionReading => 'Leer';

  @override
  String get tipsSectionFinding => 'Encontrar libros';

  @override
  String get tipsSectionSaving => 'Marcadores y compartir';

  @override
  String get tipsSectionYours => 'Hazlo tuyo';

  @override
  String get bookCardUnknownTitle => 'Título desconocido';

  @override
  String get bookCardExplicitBadge => 'E';

  @override
  String get bookCardDone => 'Hecho';

  @override
  String get bookCardSaved => 'Guardado';

  @override
  String get episodeRowEpisode => 'Episodio';

  @override
  String get episodeRowToday => 'Hoy';

  @override
  String get episodeRowYesterday => 'Ayer';

  @override
  String episodeRowDaysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String episodeRowWeeksAgo(int count) {
    return 'hace $count sem';
  }

  @override
  String episodeRowDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String episodeRowDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String episodeRowSeasonShort(String number) {
    return 'T$number';
  }

  @override
  String episodeRowEpisodeShort(String number) {
    return 'E$number';
  }

  @override
  String get librarySearchResultsExplicitBadge => 'E';

  @override
  String get librarySearchResultsDone => 'Hecho';

  @override
  String get librarySearchResultsSaved => 'Guardado';

  @override
  String librarySearchResultsSequence(String number) {
    return '#$number';
  }

  @override
  String get librarySearchResultsUnknownSeries => 'Serie desconocida';

  @override
  String get librarySearchResultsUnknownEpisode => 'Episodio desconocido';

  @override
  String librarySearchResultsBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get libraryGridTilesExplicitBadge => 'E';

  @override
  String get libraryGridTilesDone => 'Hecho';

  @override
  String get libraryGridTilesSaved => 'Guardado';

  @override
  String libraryGridTilesSequence(String number) {
    return '#$number';
  }

  @override
  String get libraryGridTilesUnknownSeries => 'Serie desconocida';

  @override
  String get seriesCardUnknownSeries => 'Serie desconocida';

  @override
  String seriesCardBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get cardProgressFineScrubbing => 'Ajuste fino';

  @override
  String get cardProgressQuarterSpeed => 'Un cuarto de velocidad';

  @override
  String get cardProgressHalfSpeed => 'Media velocidad';

  @override
  String cardProgressChapterPrefix(String number) {
    return 'Capítulo $number';
  }

  @override
  String get cardEdgeProgressFineScrubbing => 'Ajuste fino';

  @override
  String get cardEdgeProgressQuarterSpeed => 'Un cuarto de velocidad';

  @override
  String get cardEdgeProgressHalfSpeed => 'Media velocidad';

  @override
  String get authSessionExpired =>
      'La sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String authCannotReachServer(String url) {
    return 'No se puede acceder al servidor en $url';
  }

  @override
  String get authInvalidUsernameOrPassword =>
      'Usuario o contraseña incorrectos';

  @override
  String get authTooManyTries =>
      'Demasiados intentos. Espera unos minutos y vuelve a probar.';

  @override
  String get authInvalidApiKey => 'Clave API no válida';

  @override
  String get authLoginFailedDetail =>
      'Error al iniciar sesión: comprueba la dirección del servidor y las credenciales';

  @override
  String get authUnexpectedServerResponse =>
      'Respuesta inesperada del servidor';

  @override
  String get authSsoUnexpectedResponse =>
      'El SSO ha devuelto una respuesta inesperada';

  @override
  String get authSwitchedToLocalServer => 'Cambiado al servidor local';

  @override
  String get authSwitchedToRemoteServer => 'Cambiado al servidor remoto';

  @override
  String get lpDeletedFinishedDownload => 'Descarga terminada borrada';

  @override
  String lpSubscribedPodcastDownloading(String showTitle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'descargando $count episodios nuevos',
      one: 'descargando 1 episodio nuevo',
    );
    return '$showTitle: $_temp0';
  }

  @override
  String lpSubscribedEpisodeAddedStart(String showTitle) {
    return '$showTitle añadido al principio de la cola';
  }

  @override
  String lpSubscribedEpisodeAddedSecond(String showTitle) {
    return '$showTitle añadido 2.º en la cola';
  }

  @override
  String lpSubscribedEpisodeAddedEnd(String showTitle) {
    return '$showTitle añadido al final de la cola';
  }

  @override
  String lpSubscribedEpisodeDownloaded(String showTitle) {
    return 'Nuevo episodio de $showTitle descargado';
  }

  @override
  String get statsWeekStartsOn => 'La semana empieza el';

  @override
  String get episodeListNewEpisodePosition => 'Posición de episodios nuevos';

  @override
  String get episodeListPositionTop => 'Principio de la cola';

  @override
  String get episodeListPositionSecond => 'Segundo en la cola';

  @override
  String get episodeListPositionEnd => 'Final de la cola';

  @override
  String get episodeListPositionNone => 'No añadir a la cola';

  @override
  String get episodeListPositionNoneDesc =>
      'Se notifica y se descarga igualmente';

  @override
  String sleepRewindUndoNote(int minutes) {
    return 'Pulsa reproducir antes de $minutes minutos y se deshará el retroceso';
  }

  @override
  String lpQueueDownloadingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cola: descargando $count elementos',
      one: 'Cola: descargando 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descargando $count libros',
      one: 'Descargando 1 libro',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descargando $count episodios',
      one: 'Descargando 1 episodio',
    );
    return '$_temp0';
  }

  @override
  String get downloadNotifProgressChannelName => 'Progreso de descargas';

  @override
  String get downloadNotifProgressChannelDesc =>
      'Muestra el progreso al descargar audiolibros';

  @override
  String get downloadNotifAlertChannelName => 'Avisos de descargas';

  @override
  String get downloadNotifAlertChannelDesc =>
      'Notificaciones cuando las descargas terminan o fallan';

  @override
  String get downloadNotifDownloadingTitle => 'Descargando…';

  @override
  String downloadNotifActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descargas activas',
      one: '1 descarga activa',
    );
    return '$_temp0';
  }

  @override
  String downloadNotifSlotTitle(String title) {
    return 'Descargando: $title';
  }

  @override
  String get downloadNotifStartingLabel => 'Iniciando…';

  @override
  String get downloadNotifCompleteTitle => 'Descarga completada';

  @override
  String downloadNotifCompleteBody(String title) {
    return '$title está listo para escuchar sin conexión';
  }

  @override
  String get downloadNotifFailedTitle => 'Error en la descarga';

  @override
  String get upcomingNotifChannelName => 'Búsqueda de próximos lanzamientos';

  @override
  String get upcomingNotifChannelDesc =>
      'Muestra el progreso al buscar próximos lanzamientos';

  @override
  String get upcomingNotifScanTitle => 'Buscando próximos lanzamientos';

  @override
  String get upcomingNotifStartingScan => 'Iniciando búsqueda…';

  @override
  String upcomingNotifCheckingSeries(
    String seriesName,
    int current,
    int total,
  ) {
    return 'Comprobando $seriesName… ($current/$total)';
  }

  @override
  String get upcomingNotifFoundTitle => '¡Hay próximos lanzamientos!';

  @override
  String upcomingNotifFoundBody(int books, int series) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: '$series series',
      one: '1 serie',
    );
    return 'Próximos: $books en $_temp0';
  }

  @override
  String get androidAutoTabContinue => 'Continuar';

  @override
  String get androidAutoTabLibrary => 'Biblioteca';

  @override
  String get androidAutoTabDownloads => 'Descargas';

  @override
  String get settingsSearchHint => 'Buscar en ajustes...';

  @override
  String get settingsSearchNoResults => 'No hay ajustes que coincidan';

  @override
  String get carConnectAutoplay => 'Reproducir al conectar Android Auto';

  @override
  String get carConnectAutoplayIos => 'Reproducir al conectar CarPlay';

  @override
  String get carConnectAutoplayOnSubtitle =>
      'El último libro que escuchabas empieza solo al conectar el coche';

  @override
  String get carConnectAutoplayOffSubtitle =>
      'La reproducción espera a que pulses reproducir';

  @override
  String get sectionCar => 'Android Auto';

  @override
  String get sectionCarIos => 'CarPlay';

  @override
  String get sectionSiri => 'Siri';

  @override
  String get siriUseWithSiri => 'Usar con Siri';

  @override
  String get siriStatusOn =>
      'Activado. Siri puede buscar y reproducir tus libros y podcasts por su nombre.';

  @override
  String get siriStatusAsk =>
      'Permite que Siri busque y reproduzca tus libros y podcasts por su nombre.';

  @override
  String get siriStatusOff =>
      'Siri está desactivado para Karbook. Actívalo en los Ajustes de iOS.';

  @override
  String get siriAllow => 'Permitir';

  @override
  String get siriOpenSettings => 'Abrir Ajustes';

  @override
  String get siriThingsToSay => 'Qué puedes decir';

  @override
  String get siriExamples =>
      '\"Reproduce [título del libro] en Karbook\"\n\"Reproduce [nombre de la serie] en Karbook\"\n\"Reproduce algo de [autor] en Karbook\"\n\"Reproduce el último episodio de [podcast] en Karbook\"\n\"Reanuda Karbook\"\n\"Retrocede en Karbook\"\n\"Siguiente capítulo en Karbook\"\n\"Pon un temporizador de apagado en Karbook\"\n\"Añade un marcador en Karbook\"\n\"Qué estoy escuchando en Karbook\"';

  @override
  String get siriShortcutsNote =>
      'Reanudar, pausar, saltos, capítulos, temporizador, marcadores y lo que suena funcionan incluso sin este permiso. También están en la app Atajos para automatizaciones y el botón de acción.';

  @override
  String get carBookOrder => 'Orden de libros en el coche';

  @override
  String get carBookOrderReverse => 'Orden inverso de libros';

  @override
  String get carBookOrderReverseSubtitle =>
      'De la Z a la A, o primero los añadidos hace más tiempo';

  @override
  String get carPodcastOrder => 'Orden de podcasts en el coche';

  @override
  String get carEpisodesOldestFirst => 'Episodios antiguos primero';

  @override
  String get carEpisodesOldestFirstSubtitle =>
      'Para programas que escuchas desde el principio';

  @override
  String get carGroupContinue => 'Agrupar Continuar por biblioteca';

  @override
  String get carGroupContinueSubtitle =>
      'Una carpeta por biblioteca y después tus 10 más recientes';

  @override
  String get androidAutoCatBooks => 'Libros';

  @override
  String get androidAutoCatSeries => 'Series';

  @override
  String get androidAutoCatAuthors => 'Autores';

  @override
  String get androidAutoCatCollections => 'Colecciones';

  @override
  String get androidAutoCatPlaylists => 'Listas';

  @override
  String get showTipsAgain => 'Volver a mostrar consejos';

  @override
  String get showTipsAgainSubtitle =>
      'Recupera los consejos que has descartado';

  @override
  String get tipsRestored => 'Consejos restaurados';

  @override
  String get resetSpeedPresets => 'Restablecer velocidades';

  @override
  String get resetSpeedPresetsSubtitle =>
      'Recupera los botones de velocidad predeterminados';

  @override
  String get speedPresetsReset => 'Velocidades restablecidas';

  @override
  String get editAuthor => 'Editar autor';

  @override
  String get authorName => 'Nombre';

  @override
  String get authorImage => 'Imagen del autor';

  @override
  String get authorRemoveImage => 'Quitar imagen';

  @override
  String get authorRemoveImageTitle => '¿Quitar la imagen del autor?';

  @override
  String get authorRemoveImageConfirm => 'Se borrará la imagen en el servidor.';

  @override
  String get authorImageRemoved => 'Imagen eliminada';

  @override
  String get authorImageFailed => 'No se pudo actualizar la imagen del autor';

  @override
  String get authorUpdated => 'Autor actualizado';

  @override
  String get authorUpdateFailed => 'No se pudo actualizar el autor';

  @override
  String get authorMatched => 'Autor actualizado con la coincidencia';

  @override
  String get authorNoMatchFound => 'Sin coincidencias';

  @override
  String authorMergedInto(String name) {
    return 'Fusionado con $name';
  }

  @override
  String get authorQuickMatchHint =>
      'Obtiene nombre, ASIN, descripción e imagen de Audible para la región elegida.';

  @override
  String get region => 'Región';

  @override
  String get editTabDetails => 'Detalles';

  @override
  String get editTabCover => 'Portada';

  @override
  String get editTabMatch => 'Identificar';

  @override
  String get editTabEmbed => 'Incrustar';

  @override
  String get chapterEditorTitle => 'Editar capítulos';

  @override
  String get chapterNotConnected => 'Sin conexión a un servidor';

  @override
  String get chapterErrorFirstNotZero =>
      'El primer capítulo debe empezar en 0:00';

  @override
  String get chapterErrorStartAfterPrevious =>
      'El inicio debe ser posterior al capítulo anterior';

  @override
  String get chapterErrorStartBeforeEnd =>
      'El inicio debe ser anterior al final del libro';

  @override
  String get chapterErrorTitleRequired => 'Falta el título';

  @override
  String get chapterEditStartTitle => 'Editar hora de inicio';

  @override
  String get chapterTimeHintSeconds => 'Segundos';

  @override
  String get chapterTimeHintFull => 'HH:MM:SS o segundos';

  @override
  String get chapterInvalidTime => 'Tiempo no válido';

  @override
  String get chapterLocked => 'El capítulo está bloqueado';

  @override
  String get chapterAllLocked => 'Todos los capítulos están bloqueados';

  @override
  String chapterTrackTitle(int number) {
    return 'Pista $number';
  }

  @override
  String get chapterNoAudioForPosition => 'No hay audio en esta posición';

  @override
  String get chapterCouldNotPlayPreview =>
      'No se pudo reproducir la vista previa';

  @override
  String chapterStartSetTo(String time) {
    return 'Inicio fijado en $time';
  }

  @override
  String get chapterAddNumberedTitle => 'Añadir capítulos numerados';

  @override
  String chapterNextPreview(String first, String second) {
    return 'Siguientes: \"$first\", \"$second\", ...';
  }

  @override
  String get chapterHowMany => 'Cuántos capítulos';

  @override
  String get add => 'Añadir';

  @override
  String get chapterCountRange => 'Introduce un número entre 1 y 150';

  @override
  String get chapterTitlesUpdated => 'Títulos de capítulos actualizados';

  @override
  String get chaptersApplied => 'Capítulos aplicados';

  @override
  String get chapterDiscardTitle => '¿Descartar cambios?';

  @override
  String get chapterDiscardMessage => 'Volver a los capítulos guardados.';

  @override
  String get chapterRemoveAllTitle => '¿Quitar todos los capítulos?';

  @override
  String get chapterRemoveAllMessage =>
      'Se quitarán todos los capítulos de este libro.';

  @override
  String get chapterAllRemoved => 'Capítulos eliminados';

  @override
  String get chapterFixHighlighted => 'Corrige primero los capítulos marcados';

  @override
  String get chaptersUpdated => 'Capítulos actualizados';

  @override
  String get chapterReadAlongOnly =>
      'Los capítulos vienen de su ebook para leer a la vez y no se pueden editar';

  @override
  String get ok => 'Aceptar';

  @override
  String get chapterSaveButton => 'Guardar capítulos';

  @override
  String get chapterAddHint => 'Añadir capítulo (p. ej. \"Capítulo 01\")';

  @override
  String get chapterAddTooltip => 'Añadir capítulo(s)';

  @override
  String get chapterRemoveAll => 'Quitar todo';

  @override
  String get chapterShiftTimes => 'Desplazar tiempos';

  @override
  String get chapterFromTracks => 'Desde pistas';

  @override
  String get chapterLookup => 'Buscar';

  @override
  String get chapterShowSeconds => 'Mostrar segundos';

  @override
  String chapterWindowMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get chapterLoopCut => 'Repetir el corte';

  @override
  String get chapterFindStart => 'Buscar el inicio';

  @override
  String get chapterFindStartListening => 'Escuchando alrededor de la marca';

  @override
  String get chapterFindStartNone => 'Nada suena a inicio de capítulo';

  @override
  String get chapterFindStartWider => 'Ampliar búsqueda';

  @override
  String get chapterFindStartCeiling =>
      'Se ha buscado media hora alrededor de la marca. El inicio está más lejos o no hay anuncio de capítulo que oír.';

  @override
  String get chapterFindStartStrong => 'Suena a este capítulo';

  @override
  String get chapterFindStartMaybe => 'Palabras de capítulo';

  @override
  String chapterFindStartGap(String seconds) {
    return 'Silencio de $seconds s';
  }

  @override
  String chapterFindStartRange(String from, String to) {
    return 'Buscado de $from a $to';
  }

  @override
  String get chapterFindStartNeedsModel =>
      'Activa antes la transcripción en Ajustes y descarga un modelo';

  @override
  String get chapterFindStartUseThis => 'Usar este';

  @override
  String chapterFindStartTitle(String title) {
    return 'Título: $title';
  }

  @override
  String get chapterShiftBySeconds => 'Desplazar (segundos)';

  @override
  String get chapterShiftHint =>
      'Desplaza todos los capítulos no bloqueados. Usa un valor negativo para adelantarlos.';

  @override
  String get chapterTitleHint => 'Título del capítulo';

  @override
  String get chapterStopPreview => 'Parar vista previa';

  @override
  String get chapterPreviewFromHere => 'Escuchar desde aquí';

  @override
  String get chapterScrubHint => 'Arrastra o ajusta para mover el inicio';

  @override
  String chapterStartAt(String time) {
    return 'Empieza en $time';
  }

  @override
  String get chapterUnlock => 'Desbloquear';

  @override
  String get chapterLock => 'Bloquear';

  @override
  String get chapterInsertBelow => 'Insertar debajo';

  @override
  String get chapterFindTitle => 'Buscar capítulos';

  @override
  String get chapterFindSubtitle =>
      'Busca capítulos en Audible/Audnexus por ASIN.';

  @override
  String get chapterEnterAsin => 'Introduce un ASIN';

  @override
  String get chapterLookupFailed => 'Error en la búsqueda: revisa el ASIN';

  @override
  String get chapterNoChaptersFound => 'No hay capítulos para ese ASIN';

  @override
  String get chapterRemoveBranding => 'Quitar marca de Audible (intro/final)';

  @override
  String chapterFoundCount(int count) {
    return '$count capítulos encontrados';
  }

  @override
  String chapterAudibleVsBook(String audible, String book) {
    return 'Audible $audible  -  Libro $book';
  }

  @override
  String get chapterAudibleLonger =>
      'La versión de Audible es más larga que tu archivo: los últimos capítulos pueden no cuadrar.';

  @override
  String get chapterAudibleShorter =>
      'La versión de Audible es más corta que tu archivo: los capítulos pueden no cuadrar.';

  @override
  String get chapterTitlesOnly => 'Solo títulos';

  @override
  String get chapterApplyChapters => 'Aplicar capítulos';

  @override
  String get coverSearchTitle => 'Buscar portada';

  @override
  String get coverSearchRefineHint =>
      'Ajusta título/autor para afinar los resultados; el libro no cambia.';

  @override
  String get coverNoneFound => 'No hay portadas';

  @override
  String get coverEnterTitleFirst => 'Introduce antes un título';

  @override
  String get coverUpdated => 'Portada actualizada';

  @override
  String get coverCouldNotUpdate => 'No se pudo actualizar la portada';

  @override
  String get coverApply => 'Aplicar portada';

  @override
  String get coverUnknownResolution => 'Resolución desconocida';

  @override
  String get embedIntro =>
      'Incrusta los metadatos en los archivos de audio, incluidas portada y capítulos.';

  @override
  String get embedBackupOption => 'Hacer antes copia de los audios';

  @override
  String get embedNoteInFolder =>
      'Los metadatos se incrustarán en las pistas de la carpeta del audiolibro.';

  @override
  String get embedNoteMultiTrack =>
      'En audiolibros de varias pistas no se incrustan capítulos.';

  @override
  String get embedNoteNavigateAway =>
      'Una vez iniciada la tarea, puedes salir de esta página.';

  @override
  String get embedStartButton => 'Incrustar metadatos';

  @override
  String embedProgress(String percent) {
    return 'Incrustando $percent%';
  }

  @override
  String get embedProgressIndeterminate => 'Incrustando...';

  @override
  String taskProgressKeepsRunning(String percent) {
    return '$percent% - sigue aunque salgas de esta página';
  }

  @override
  String get taskStarting => 'Iniciando...';

  @override
  String get embedBackupNoteIntro =>
      'Se guardará en el servidor una copia de los audios originales en ';

  @override
  String embedBackupNotePath(String itemId) {
    return '/metadata/cache/items/$itemId/';
  }

  @override
  String get embedBackupNoteOutro =>
      '. Acuérdate de purgar periódicamente la caché de elementos.';

  @override
  String get embedDialogTitle => 'Incrustar metadatos';

  @override
  String embedConfirmMessage(int count, String backup) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# archivos de audio',
      one: '# archivo de audio',
    );
    return '¿Incrustar metadatos en $_temp0? Se reescribirán tus archivos$backup.';
  }

  @override
  String get embedConfirmBackupClause => ' (antes se copian los originales)';

  @override
  String get embedConfirmAction => 'Incrustar';

  @override
  String get embedCouldNotStart => 'No se pudo iniciar la incrustación';

  @override
  String get embedStarted => 'Incrustación iniciada';

  @override
  String get embedComplete => 'Incrustación completada';

  @override
  String get embedFailed => 'Error al incrustar';

  @override
  String get encodeComplete => 'Codificación completada';

  @override
  String get encodeFailedTask => 'Error al codificar';

  @override
  String encodeProgress(String percent) {
    return 'Codificando $percent%';
  }

  @override
  String get encodeProgressIndeterminate => 'Codificando...';

  @override
  String get adminApiKeys => 'Claves API';

  @override
  String get adminApiKeysSubtitle => 'Tokens de acceso para programas';

  @override
  String get adminApiKeysNewTitle => 'Nueva clave API';

  @override
  String get adminApiKeysName => 'Nombre';

  @override
  String get adminApiKeysNameHint => 'p. ej. Home Assistant';

  @override
  String get adminApiKeysOwner => 'Usuario';

  @override
  String get adminApiKeysExpiration => 'Caducidad';

  @override
  String get adminApiKeysActive => 'Activa';

  @override
  String get adminApiKeysActiveSub => 'La clave funciona en cuanto se crea';

  @override
  String get adminApiKeysInactive => 'Inactiva';

  @override
  String get adminApiKeysExpired => 'Caducada';

  @override
  String get adminApiKeysCreate => 'Crear clave';

  @override
  String get adminApiKeysCreated => 'Clave API creada';

  @override
  String get adminApiKeysTokenLabel => 'Tu nueva clave API';

  @override
  String get adminApiKeysCopyWarning =>
      'Copia la clave ahora. Por seguridad no se volverá a mostrar.';

  @override
  String get adminApiKeysCopy => 'Copiar';

  @override
  String get adminApiKeysCopied => 'Copiado al portapapeles';

  @override
  String get adminApiKeysDone => 'Hecho';

  @override
  String get adminApiKeysDeleteTitle => '¿Revocar clave API?';

  @override
  String get adminApiKeysDeleted => 'Clave API revocada';

  @override
  String get adminApiKeysRevoke => 'Revocar';

  @override
  String get adminApiKeysSetActive => 'Activar';

  @override
  String get adminApiKeysSetInactive => 'Desactivar';

  @override
  String get adminApiKeysFailedCreate => 'No se pudo crear la clave API';

  @override
  String get adminApiKeysFailedDelete => 'No se pudo revocar la clave API';

  @override
  String get adminApiKeysFailedUpdate => 'No se pudo actualizar la clave API';

  @override
  String get adminApiKeysEmpty => 'Aún no hay claves API';

  @override
  String get adminApiKeysEmptySub =>
      'Crea una para que apps y scripts accedan a tu servidor';

  @override
  String get adminApiKeysNeverUsed => 'Sin usar';

  @override
  String get adminApiKeysNeverExpires => 'No caduca';

  @override
  String get adminApiKeysNameRequired => 'Introduce un nombre';

  @override
  String get adminApiKeysUserRequired => 'Elige un usuario';

  @override
  String get adminApiKeysExpNever => 'Nunca';

  @override
  String get adminApiKeysExp7d => '7 días';

  @override
  String get adminApiKeysExp30d => '30 días';

  @override
  String get adminApiKeysExp90d => '90 días';

  @override
  String get adminApiKeysExp1y => '1 año';

  @override
  String adminApiKeysLastUsed(String time) {
    return 'Último uso: $time';
  }

  @override
  String adminApiKeysExpiresOn(String date) {
    return 'Caduca el $date';
  }

  @override
  String adminApiKeysDeleteContent(String name) {
    return '¿Revocar \"$name\"? Las apps que usen esta clave perderán el acceso al momento.';
  }

  @override
  String get endOfEpisode => 'Fin del episodio';

  @override
  String get sleepTimerSheetEpisodeSleepStart => 'Apagar al final del episodio';

  @override
  String get bookmarkListen => 'Escuchar';

  @override
  String get bookmarkPause => 'Pausar';

  @override
  String get bookmarkPreviewFailed => 'No se pudo reproducir este punto.';

  @override
  String get clipExport => 'Exportar clip';

  @override
  String get clipJumpToStart => 'Ir al inicio';

  @override
  String get clipJumpToEnd => 'Ir al final';

  @override
  String get clipSetStart => 'Fijar inicio';

  @override
  String get clipSetEnd => 'Fijar fin';

  @override
  String get clipInLabel => 'Inicio';

  @override
  String get clipOutLabel => 'Fin';

  @override
  String get clipSave => 'Guardar clip';

  @override
  String clipExportSaved(String filename) {
    return '$filename guardado';
  }

  @override
  String get clipExportClamped =>
      'Clip guardado, recortado al final de esta pista';

  @override
  String get clipExportFailed => 'No se pudo exportar el clip.';

  @override
  String get clipDownloadToExport =>
      'Descarga antes este libro para exportar un clip en el iPhone.';

  @override
  String get fsPickerTitle => 'Elegir carpeta';

  @override
  String get fsServerRoot => 'Raíz del servidor';

  @override
  String get fsEmptyFolder => 'No hay subcarpetas';

  @override
  String get fsUseThisFolder => 'Usar esta carpeta';

  @override
  String get adminLibrariesManage => 'Bibliotecas';

  @override
  String get adminLibrariesManageSubtitle => 'Crear, editar y reordenar';

  @override
  String get adminUploadTitle => 'Subir contenido';

  @override
  String get adminUploadSubtitle => 'Añade libros y podcasts desde archivos';

  @override
  String get adminUploadNoLibraries =>
      'Crea una biblioteca antes de subir contenido.';

  @override
  String get adminUploadDestination => 'Destino';

  @override
  String get adminUploadFolder => 'Carpeta de la biblioteca';

  @override
  String get adminUploadDetails => 'Detalles del elemento';

  @override
  String get adminUploadOptional => 'Opcional';

  @override
  String get adminUploadAutoMetadata => 'Obtener metadatos automáticamente';

  @override
  String get adminUploadAutoMetadataSubtitle =>
      'Rellena título, autor y serie con la mejor coincidencia';

  @override
  String get adminUploadMetadataProvider => 'Proveedor de metadatos';

  @override
  String get adminUploadMetadataSearching => 'Buscando metadatos...';

  @override
  String get adminUploadMetadataNoResults =>
      'No hay metadatos coincidentes. Puedes subirlo igualmente.';

  @override
  String get adminUploadMetadataFailed =>
      'No se pudieron buscar metadatos. Puedes subirlo igualmente.';

  @override
  String get adminUploadDestinationPreview => 'Destino en el servidor';

  @override
  String get adminUploadFiles => 'Archivos';

  @override
  String adminUploadSelectedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String get adminUploadChooseFiles => 'Elegir archivos';

  @override
  String get adminUploadAddFiles => 'Añadir archivos';

  @override
  String get adminUploadBookFilesHint =>
      'Elige archivos de audio o ebook. También puedes incluir portadas y metadatos.';

  @override
  String get adminUploadPodcastFilesHint =>
      'Elige uno o varios archivos de audio. También puedes incluir portadas y metadatos.';

  @override
  String get adminUploadUnsupportedFiles =>
      'Audiobookshelf no admite algunos de los archivos elegidos.';

  @override
  String get adminUploadFilePickerFailed =>
      'No se pudieron abrir los archivos elegidos.';

  @override
  String get adminUploadTitleRequired => 'Introduce un título';

  @override
  String get adminUploadLibraryRequired => 'Elige una biblioteca';

  @override
  String get adminUploadFolderRequired => 'Elige una carpeta de la biblioteca';

  @override
  String get adminUploadFilesRequired => 'Elige al menos un archivo';

  @override
  String get adminUploadPodcastFileRequired =>
      'Elige al menos un archivo de audio para este podcast.';

  @override
  String get adminUploadBookFileRequired =>
      'Elige al menos un archivo de audio o ebook para este libro.';

  @override
  String get adminUploadPathCheckFailed =>
      'No se pudo comprobar la carpeta de destino. No se ha subido nada.';

  @override
  String get adminUploadDestinationExists =>
      'Esa carpeta de destino ya existe en el servidor.';

  @override
  String adminUploadDestinationUsedBy(String title) {
    return '\"$title\" ya usa ese destino.';
  }

  @override
  String get adminUploadAddToExistingTitle => 'La carpeta ya existe';

  @override
  String adminUploadAddToExisting(String title) {
    return 'Esa carpeta es de \"$title\". ¿Añadirle los archivos? El servidor los detectará en el próximo escaneo.';
  }

  @override
  String get adminUploadAddToExistingNoItem =>
      'Esa carpeta ya existe en el servidor. ¿Añadirle los archivos?';

  @override
  String get adminUploadAddToBook => 'Añadir a un libro existente';

  @override
  String get adminUploadAddToBookHint => 'Buscar en esta biblioteca';

  @override
  String get adminUploadNoBooksFound => 'No hay libros';

  @override
  String adminUploadAddingTo(String title) {
    return 'Añadiendo archivos a \"$title\"';
  }

  @override
  String adminUploadAddedTo(String title) {
    return 'Archivos añadidos a \"$title\"';
  }

  @override
  String get adminUploadTargetNoFolder =>
      'No se encontró la carpeta del libro en el servidor.';

  @override
  String adminUploadTargetFolderMismatch(String preview, String folder) {
    return 'El servidor pondría los archivos en \"$preview\", no en la carpeta del libro \"$folder\". No se ha subido nada.';
  }

  @override
  String get adminUploadUploading => 'Subiendo...';

  @override
  String adminUploadProgress(int percent) {
    return 'Subiendo $percent%';
  }

  @override
  String get adminUploadButton => 'Subir';

  @override
  String adminUploadComplete(String title) {
    return '\"$title\" subido';
  }

  @override
  String get adminUploadFailed => 'Error al subir';

  @override
  String adminUploadFailedReason(String error) {
    return 'Error al subir: $error';
  }

  @override
  String get adminUploadReselectFiles =>
      'Vuelve a elegir los archivos antes de reintentar.';

  @override
  String get adminServerSettings => 'Ajustes del servidor';

  @override
  String get adminServerSettingsSubtitle => 'Escáner, almacenamiento y orden';

  @override
  String get adminAuthentication => 'Autenticación';

  @override
  String get adminAuthenticationSubtitle =>
      'Inicio de sesión con contraseña y OpenID Connect';

  @override
  String get adminStats => 'Estadísticas';

  @override
  String get adminStatsSubtitle => 'Totales de biblioteca y escucha';

  @override
  String get adminAllSessions => 'Todas las sesiones';

  @override
  String get adminAllSessionsSubtitle =>
      'Ver y gestionar las sesiones de escucha';

  @override
  String get adminSessionsAllUsers => 'Todos los usuarios';

  @override
  String get adminSessionsEmpty => 'No hay sesiones';

  @override
  String get statsLibraryTotals => 'Totales de la biblioteca';

  @override
  String get statsTotalItems => 'Elementos';

  @override
  String get statsAudioFiles => 'Archivos de audio';

  @override
  String get statsTotalSize => 'Tamaño total';

  @override
  String get statsBooks => 'Libros';

  @override
  String get statsPodcasts => 'Podcasts';

  @override
  String get statsBooksSize => 'Tamaño de libros';

  @override
  String get statsYearReview => 'Resumen del año';

  @override
  String get statsNoYearData => 'No hay datos de este año';

  @override
  String get statsListeningTime => 'Tiempo de escucha';

  @override
  String get statsSessions => 'Sesiones';

  @override
  String get statsBooksAdded => 'Libros añadidos';

  @override
  String get statsAuthorsAdded => 'Autores añadidos';

  @override
  String get statsTopAuthors => 'Autores principales';

  @override
  String get statsTopNarrators => 'Narradores principales';

  @override
  String get statsTopGenres => 'Géneros principales';

  @override
  String get srvScannerSection => 'Escáner';

  @override
  String get srvFindCovers => 'Buscar portadas';

  @override
  String get srvCoverProvider => 'Proveedor de portadas';

  @override
  String get srvParseSubtitles => 'Extraer subtítulos del nombre de archivo';

  @override
  String get srvPreferMatched => 'Preferir metadatos identificados';

  @override
  String get srvDisableWatcher => 'Desactivar vigilancia de carpetas';

  @override
  String get srvStorageSection => 'Almacenamiento';

  @override
  String get srvStoreCover => 'Guardar portada con el elemento';

  @override
  String get srvStoreMetadata => 'Guardar metadatos con el elemento';

  @override
  String get srvMetadataFormat => 'Formato del archivo de metadatos';

  @override
  String get srvFormatSection => 'Visualización y formato';

  @override
  String get srvDateFormat => 'Formato de fecha';

  @override
  String get srvTimeFormat => 'Formato de hora';

  @override
  String get srvLanguage => 'Idioma del servidor';

  @override
  String get srvChromecast => 'Compatibilidad con Chromecast';

  @override
  String get srvAllowIframe => 'Permitir incrustar en iframe';

  @override
  String get srvSortingSection => 'Ordenación';

  @override
  String get srvIgnorePrefixes => 'Ignorar prefijos al ordenar';

  @override
  String get srvSortingPrefixes => 'Prefijos de ordenación';

  @override
  String get srvAddPrefix => 'Añadir prefijo';

  @override
  String get srvSave => 'Guardar ajustes';

  @override
  String get srvSavePrefixes => 'Guardar prefijos';

  @override
  String get srvSaved => 'Ajustes guardados';

  @override
  String get srvSaveFailed => 'No se pudieron guardar los ajustes';

  @override
  String get srvPrefixesSaved => 'Prefijos de ordenación actualizados';

  @override
  String get authSetLoadFailed =>
      'No se pudieron cargar los ajustes de autenticación';

  @override
  String get authSetCustomMessage => 'Mensaje propio al iniciar sesión';

  @override
  String get authSetMessage => 'Mensaje';

  @override
  String get authSetPasswordAuth => 'Autenticación con contraseña';

  @override
  String get authSetOpenId => 'Autenticación OpenID Connect';

  @override
  String get authSetGuide => 'Guía de configuración';

  @override
  String get authSetIssuerUrl => 'URL del emisor';

  @override
  String get authSetAutoPopulate => 'Autocompletar';

  @override
  String get authSetAuthorizeUrl => 'URL de autorización';

  @override
  String get authSetTokenUrl => 'URL de token';

  @override
  String get authSetUserinfoUrl => 'URL de userinfo';

  @override
  String get authSetJwksUrl => 'URL de JWKS';

  @override
  String get authSetLogoutUrl => 'URL de cierre de sesión';

  @override
  String get authSetClientId => 'ID de cliente';

  @override
  String get authSetClientSecret => 'Secreto de cliente';

  @override
  String get authSetSigningAlgorithm => 'Algoritmo de firma';

  @override
  String get authSetRedirectUris => 'URI de redirección móvil permitidas';

  @override
  String get authSetRedirectUrisInfo =>
      'Las apps solo pueden volver a estas direcciones tras iniciar sesión. Karbook usa absorb://oauth. Un asterisco (*) como única entrada permite cualquier dirección.';

  @override
  String get authSetAddRedirectUri => 'Añadir URI';

  @override
  String get authSetAddAbsorbRedirect => 'Añadir absorb://oauth';

  @override
  String get authSetSubfolder => 'Subcarpeta para las URL de redirección';

  @override
  String get authSetSubfolderNone => 'Ninguna';

  @override
  String get authSetWebRedirectInfo =>
      'Permite estas URL en tu proveedor OAuth para que el inicio de sesión vuelva a la app web:';

  @override
  String get authSetButtonText => 'Texto del botón';

  @override
  String get authSetMatchExisting => 'Vincular usuarios existentes por';

  @override
  String get authSetMatchNone => 'No vincular';

  @override
  String get authSetMatchEmail => 'Correo electrónico';

  @override
  String get authSetMatchUsername => 'Nombre de usuario';

  @override
  String get authSetMatchExistingInfo =>
      'Sirve para vincular usuarios existentes. Una vez vinculados, se identifican por su ID único del proveedor.';

  @override
  String get authSetAutoLaunch => 'Inicio automático';

  @override
  String get authSetAutoLaunchInfo =>
      'Abre el proveedor automáticamente desde la página web de acceso. /login?autoLaunch=0 lo omite.';

  @override
  String get authSetAutoRegister => 'Registro automático';

  @override
  String get authSetAutoRegisterInfo =>
      'Crear usuarios nuevos automáticamente tras iniciar sesión';

  @override
  String get authSetClaimsInfo =>
      'Déjalos vacíos para no asignar grupos ni permisos. Los usuarios nuevos tendrán el rol User.';

  @override
  String get authSetGroupClaim => 'Claim de grupos';

  @override
  String get authSetGroupClaimInfo =>
      'Claim con los grupos del usuario, normalmente groups. Los grupos admin, user o guest fijan el rol y gana el más alto. Si ninguno coincide, se deniega el acceso.';

  @override
  String get authSetPermsClaim => 'Claim de permisos avanzados';

  @override
  String get authSetPermsClaimInfo =>
      'Claim con permisos para usuarios no administradores. Si falta, se deniega el acceso, y una opción ausente cuenta como desactivada. Formato esperado:';

  @override
  String get authSetRestartNote =>
      'Reinicia el servidor tras guardar para aplicar los cambios de OpenID Connect.';

  @override
  String get authSetNoChanges => 'No hay cambios que guardar';

  @override
  String get authSetNeedOneMethod =>
      'Activa al menos un método de inicio de sesión';

  @override
  String authSetFieldRequired(String field) {
    return '$field es obligatorio';
  }

  @override
  String authSetInvalidRedirectUri(String uri) {
    return 'URI de redirección no válida: $uri';
  }

  @override
  String get authSetAsteriskAlone =>
      'El asterisco (*) debe ser la única URI de redirección';

  @override
  String authSetInvalidClaim(String field) {
    return '$field no es un nombre de claim válido';
  }

  @override
  String authSetIssuerFailed(String error) {
    return 'No se pudo leer el emisor: $error';
  }

  @override
  String get libNoneYet => 'Aún no hay bibliotecas';

  @override
  String get libReorderFailed => 'No se pudo guardar el nuevo orden';

  @override
  String get libDeleteTitle => '¿Borrar biblioteca?';

  @override
  String get libDeleteBody =>
      'Se eliminarán del servidor la biblioteca y todos sus elementos de forma permanente.';

  @override
  String get libDeleted => 'Biblioteca borrada';

  @override
  String get libDeleteFailed => 'No se pudo borrar la biblioteca';

  @override
  String libFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carpetas',
      one: '1 carpeta',
    );
    return '$_temp0';
  }

  @override
  String get libNewTitle => 'Nueva biblioteca';

  @override
  String get libEditTitle => 'Editar biblioteca';

  @override
  String get libName => 'Nombre de la biblioteca';

  @override
  String get libMediaType => 'Tipo de contenido';

  @override
  String get libMediaBook => 'Libros';

  @override
  String get libMediaPodcast => 'Podcasts';

  @override
  String get libProvider => 'Proveedor de metadatos';

  @override
  String get libIcon => 'Icono';

  @override
  String get libFolders => 'Carpetas';

  @override
  String get libAddFolder => 'Añadir carpeta';

  @override
  String get libNoFolders => 'Añade al menos una carpeta';

  @override
  String get libAdvanced => 'Ajustes avanzados';

  @override
  String get libCoverShape => 'Forma de portada';

  @override
  String get libCoverSquare => 'Cuadrada';

  @override
  String get libCoverStandard => 'Estándar';

  @override
  String get libDisableWatcher => 'Desactivar vigilancia de carpetas';

  @override
  String get libSkipAsin => 'No identificar libros que ya tengan ASIN';

  @override
  String get libSkipIsbn => 'No identificar libros que ya tengan ISBN';

  @override
  String get libHideSingleSeries => 'Ocultar series de un solo libro';

  @override
  String get libAudiobooksOnly => 'Solo audiolibros';

  @override
  String get libEpubScripted => 'Permitir scripts en ePub';

  @override
  String get libLaterBooksOnly =>
      'Mostrar solo libros posteriores en Continuar serie';

  @override
  String get libPodcastRegion => 'Región de búsqueda de podcasts';

  @override
  String get libMarkPercent => 'Terminado al % completado';

  @override
  String get libMarkTime => 'Terminado con segundos restantes';

  @override
  String get libAutoScan => 'Programación de escaneo automático (cron)';

  @override
  String get libCreate => 'Crear biblioteca';

  @override
  String get libUpdate => 'Guardar cambios';

  @override
  String get libNameRequired => 'Introduce un nombre de biblioteca';

  @override
  String get libCreated => 'Biblioteca creada';

  @override
  String get libCreateFailed => 'No se pudo crear la biblioteca';

  @override
  String get libUpdated => 'Biblioteca actualizada';

  @override
  String get libUpdateFailed => 'No se pudo actualizar la biblioteca';

  @override
  String get libRemoveFoldersTitle => '¿Quitar carpetas?';

  @override
  String get libRemoveFoldersBody =>
      'Al quitar una carpeta se borran sus elementos de la biblioteca. No se puede deshacer.';

  @override
  String get readEbook => 'Leer';

  @override
  String get ebookDownload => 'Descargar';

  @override
  String get ebookDownloaded => 'Descargado';

  @override
  String get ebookSavedOffline => 'Guardado para leer sin conexión';

  @override
  String get ebookRemovedOffline => 'Quitado de sin conexión';

  @override
  String get ebookOfflineFailed => 'No se pudo descargar el ebook';

  @override
  String get ebookSaveToDevice => 'Guardar en el dispositivo';

  @override
  String get ebookSaveToDeviceTitle => '¿Guardar en el dispositivo?';

  @override
  String get ebookSaveToDeviceBody =>
      'Guarda una copia del archivo del ebook en el dispositivo (tú eliges dónde). No lo deja disponible sin conexión en el lector; para eso usa Descargar.';

  @override
  String get ebookSaveNarratedBody =>
      'Este EPUB lleva la narración incluida, así que el archivo completo es grande. Solo texto guarda únicamente el texto y las imágenes, mucho más ligero.';

  @override
  String get ebookSaveTextOnly => 'Solo texto';

  @override
  String get ebookSaveWithNarration => 'Con narración';

  @override
  String get readerFormatUnsupported =>
      'Este formato de ebook aún no se puede abrir en el lector';

  @override
  String get readerCouldNotOpen =>
      'No se pudo abrir el ebook. Puede que el archivo esté dañado.';

  @override
  String get moreActions => 'Más';

  @override
  String get readerChapters => 'Capítulos';

  @override
  String get readerAudioChapters => 'Capítulos de audio';

  @override
  String get readerSettings => 'Ajustes del lector';

  @override
  String get readerFontSize => 'Tamaño de letra';

  @override
  String get readerLineSpacing => 'Interlineado';

  @override
  String get readerTextAlignment => 'Alineación';

  @override
  String get readerAlignJustified => 'Justificado';

  @override
  String get readerAlignLeft => 'Izquierda';

  @override
  String get readerSideMargins => 'Márgenes laterales';

  @override
  String get readerTopBottom => 'Arriba y abajo';

  @override
  String get readerPageLayout => 'Diseño de página';

  @override
  String get readerPinTopBar => 'Mantener título y barra de progreso';

  @override
  String get readerPinTopBarHint =>
      'Los fija sobre la página en vez de mostrarlos al tocar. La página queda un poco más corta para no tapar texto.';

  @override
  String get readerTopBarProgress => 'Progreso en la barra superior';

  @override
  String get readerTopBarProgressBook => 'Libro';

  @override
  String get readerTopBarProgressChapter => 'Capítulo';

  @override
  String get readerTopBarProgressBoth => 'Ambos';

  @override
  String get readerSectionText => 'Texto';

  @override
  String get readerSectionPage => 'Página';

  @override
  String get readerSectionTopBar => 'Barra superior y pantalla';

  @override
  String get readerSectionControls => 'Controles';

  @override
  String get readerSectionStats => 'Estadísticas';

  @override
  String get readerSectionReading => 'Lectura';

  @override
  String get readerSectionScreen => 'Pantalla';

  @override
  String get readerParagraphSpacing => 'Espacio entre párrafos';

  @override
  String get readerParagraphSpacingBook => 'El del libro';

  @override
  String get readerTapZones => 'Zonas táctiles';

  @override
  String get readerTapZonesHint =>
      'Arrastra las líneas para redimensionar los cuadros. Toca uno para cambiar lo que hace o empieza con un diseño.';

  @override
  String get readerTapZonesCardTop => 'Mover arriba';

  @override
  String get readerTapZonesCardBottom => 'Mover abajo';

  @override
  String get readerTapZonesCardHide => 'Encoger la tarjeta';

  @override
  String get readerTapZonesCardShow => 'Mostrar la tarjeta';

  @override
  String get readerTapPrev => 'Página anterior';

  @override
  String get readerTapNext => 'Página siguiente';

  @override
  String get readerTapMenu => 'Mostrar controles';

  @override
  String get readerTapNothing => 'Nada';

  @override
  String get readerTapKeepMenu => 'Un cuadro tiene que mostrar los controles';

  @override
  String get readerHideControls => 'Ocultar controles tras';

  @override
  String get readerHideControlsNever => 'Nunca';

  @override
  String get readerBarNotes => 'Notas y subrayados';

  @override
  String readerHideControlsAfter(int seconds) {
    return '$seconds s';
  }

  @override
  String get playerDownloadStreamingInstead =>
      'Esta descarga no se puede reproducir, así que se emite desde el servidor. Volver a descargarla puede arreglarlo.';

  @override
  String get readerPageTurn => 'Paso de página';

  @override
  String get readerTurnInput => 'Pasar página con';

  @override
  String get readerTurnInputBoth => 'Toques y deslizamientos';

  @override
  String get readerTurnInputTap => 'Toques';

  @override
  String get readerTurnInputSwipe => 'Deslizamientos';

  @override
  String get readerPageTurnNone => 'Ninguno';

  @override
  String get readerPageTurnSlide => 'Deslizar';

  @override
  String get readerPageTurnCurl => 'Curvado';

  @override
  String get readerPageTurnRipple => 'Onda';

  @override
  String get readerScrollMode => 'Modo desplazamiento';

  @override
  String get readerSentenceMode => 'Modo frase';

  @override
  String get readerSentenceModeHint =>
      'Una frase cada vez; toca o desliza para avanzar. Se aplica a todos los libros.';

  @override
  String get readerSentencesAtATime => 'Frases a la vez';

  @override
  String get readerSentenceTransition => 'Transición';

  @override
  String get readerSentenceTransitionFade => 'Fundido';

  @override
  String get readerSentenceTransitionBurst => 'Estallido';

  @override
  String get readerSentenceSpeed => 'Velocidad';

  @override
  String get readerSentenceAutoAdvance => 'Avance automático';

  @override
  String readerSentenceWpmValue(int wpm) {
    return '$wpm palabras por minuto';
  }

  @override
  String get readerSentencePreparing => 'Preparando frases';

  @override
  String get readerSentenceEnd => 'Fin del libro';

  @override
  String get readerScrollModeHint =>
      'Desplázate por el libro en vez de pasar páginas. Se aplica a todos los libros.';

  @override
  String get readerKeepAwake => 'Mantener la pantalla encendida';

  @override
  String get readerKeepAwakeHint =>
      'Evita que la pantalla se apague mientras lees a tu ritmo. El desplazamiento automático y Leer a la vez siempre la mantienen encendida.';

  @override
  String get readerLayoutAuto => 'Auto';

  @override
  String get readerLayoutSingle => 'Una página';

  @override
  String get readerLayoutTwoPage => 'Dos páginas';

  @override
  String get readerTheme => 'Tema';

  @override
  String get readerFont => 'Fuente';

  @override
  String get readerVolumeNav => 'Pasar página con el volumen';

  @override
  String get readerVolumeNavOff => 'Desactivado';

  @override
  String get readerVolumeNavNormal => 'Normal';

  @override
  String get readerVolumeNavMirrored => 'Invertido';

  @override
  String get readerAutoScroll => 'Desplazamiento automático';

  @override
  String get readerAutoScrollSubtitle =>
      'La página siguiente se pinta sobre esta de arriba abajo: arrastra el centro para cambiar la velocidad y toca para parar';

  @override
  String get readerAutoScrollStarted => 'Desplazamiento automático iniciado';

  @override
  String get readerAutoScrollLook => 'Estilo de desplazamiento';

  @override
  String get readerAutoScrollLookHint =>
      'Persiana pinta la página siguiente sobre esta de arriba abajo. Tinta invisible escribe la página a tu ritmo de lectura y la va borrando detrás.';

  @override
  String get readerAutoScrollLookBlind => 'Persiana';

  @override
  String get readerAutoScrollPaused => 'En pausa: mantén pulsado para parar';

  @override
  String get readerAutoScrollResumed => 'Desplazamiento reanudado';

  @override
  String get readerAutoScrollStopped => 'Desplazamiento desactivado';

  @override
  String get readerAutoScrollEndOfBook =>
      'Fin del libro: desplazamiento desactivado';

  @override
  String get readerMoreControls => 'Más controles';

  @override
  String get readerTuckPlayer => 'Esconder el reproductor';

  @override
  String get readerShowPlayer => 'Mostrar el reproductor';

  @override
  String get readerSwipeToSkip =>
      'Desliza el reproductor a derecha o izquierda para saltar. Hacia arriba para el resto de controles.';

  @override
  String get readerAutoScrollSleep => 'Apagado del desplazamiento';

  @override
  String get readerAutoScrollSleepHint =>
      'Para el desplazamiento tras un rato y deja que la pantalla se apague.';

  @override
  String readerAutoScrollSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String readerAutoScrollSleepLeft(int minutes) {
    return 'Quedan $minutes min';
  }

  @override
  String readerAutoScrollSleepIn(int minutes) {
    return 'El desplazamiento para en $minutes min';
  }

  @override
  String get readerAutoScrollSleepOff =>
      'Temporizador de apagado del desplazamiento desactivado';

  @override
  String get readerAutoScrollSleepEnded =>
      'Temporizador de apagado: desplazamiento desactivado';

  @override
  String get readerDownloadStarted => 'Descarga iniciada';

  @override
  String get detailChaptersJumpTitle => '¿Ir a este capítulo?';

  @override
  String detailChaptersJumpContent(String title) {
    return 'La reproducción pasa a \"$title\".';
  }

  @override
  String get detailChaptersJump => 'Ir';

  @override
  String detailChaptersFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos terminados',
      one: '1 capítulo terminado',
    );
    return '$_temp0';
  }

  @override
  String detailOtherListeners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oyentes más',
      one: '1 oyente más',
      zero: 'Ningún otro oyente',
    );
    return '$_temp0';
  }

  @override
  String get seriesUpNext => 'A continuación';

  @override
  String get seriesJumpToUpNext => 'Ir al siguiente';

  @override
  String get seriesStatsFinished => 'Terminados';

  @override
  String get seriesStatsListened => 'Escuchado';

  @override
  String get seriesStatsLeft => 'Restante';

  @override
  String seriesFinishedOf(int done, int total) {
    return '$done de $total';
  }

  @override
  String get detailSessionsNone => 'Aún no hay sesiones de escucha';

  @override
  String detailSessionsAll(int count) {
    return 'Las $count sesiones';
  }

  @override
  String get readerVolumeNavWhilePlaying => 'Incluso con audio sonando';

  @override
  String get readerTranslateWith => 'Traducir con';

  @override
  String get readerTranslateApp => 'App de este dispositivo';

  @override
  String get readerTranslateApple => 'Integrado en iOS';

  @override
  String get readerTranslateWeb => 'Se abre en el navegador';

  @override
  String get readerTranslateHint =>
      'El texto seleccionado se envía al traductor que elijas.';

  @override
  String get readerMoreFonts => 'Descargar más fuentes';

  @override
  String get readerFontRemove => 'Quitar descarga';

  @override
  String get readerServerFonts => 'De tu servidor';

  @override
  String readerFontNewerVersion(String name) {
    return 'Hay una versión más reciente: $name';
  }

  @override
  String get readerFontGetNewer => 'Obtener la nueva versión';

  @override
  String get readerFontTooLarge => 'Demasiado grande para usarla en el lector';

  @override
  String readerFontDownloadFailed(String font) {
    return 'No se pudo descargar $font';
  }

  @override
  String get readerAnnotations => 'Anotaciones';

  @override
  String readerHighlights(int count) {
    return 'Subrayados ($count)';
  }

  @override
  String readerBookmarks(int count) {
    return 'Marcadores ($count)';
  }

  @override
  String get readerNoHighlights => 'Aún no hay subrayados';

  @override
  String readerWords(int count) {
    return 'Palabras ($count)';
  }

  @override
  String get readerHistory => 'Historial';

  @override
  String get sessionReading => 'Lectura';

  @override
  String get readerHistoryEmpty =>
      'Aquí aparecen las páginas que dejas, para que siempre puedas volver.';

  @override
  String get readerHistoryClosed => 'Cerraste el libro';

  @override
  String get readerHistoryBeforeJump => 'Antes de un salto';

  @override
  String get readerHistoryBeforeSync => 'Antes de ajustar al audio';

  @override
  String get readerLogReading => 'Contar la lectura en estadísticas';

  @override
  String get readerLogReadingHint =>
      'Registra tu tiempo en el lector como sesión para que salga en las estadísticas. En Audiobookshelf cuenta como tiempo de escucha.';

  @override
  String get readerNoBookmarks => 'Aún no hay marcadores';

  @override
  String get readerBookmarkDefault => 'Marcador';

  @override
  String get readerNoteTitle => 'Nota';

  @override
  String get readerNoteHint => 'Añade una nota...';

  @override
  String get backupAndSync => 'Copia de seguridad y sincronización';

  @override
  String get backupAndSyncSubtitle =>
      'Guarda una copia o sincroniza ajustes entre dispositivos';

  @override
  String get syncSettingsNeedServer => '¿Necesitas un servidor?';

  @override
  String get syncSettingsNeedServerSub =>
      'Vale cualquier servidor WebDAV. Nextcloud es uno gratuito y autoalojado.';

  @override
  String get syncSettingsConnection => 'Conexión';

  @override
  String get syncSettingsConnectionNotSet => 'Sin configurar';

  @override
  String get syncSettingsBackupFile => 'Archivo de copia';

  @override
  String get syncSettingsBackupFilePlain =>
      'Guarda todo en un archivo para ti.';

  @override
  String get syncSettingsBackupFileWithSync =>
      'Guarda todo en un archivo para ti. Si incluyes los datos de acceso, al restaurarlo en otro móvil también se activa la sincronización.';

  @override
  String get syncSettingsStatusOff => 'Sin sincronizar';

  @override
  String get syncSettingsStatusProblem => 'No se pudo acceder a tu servidor';

  @override
  String get syncSettings => 'Sincronizar ajustes entre dispositivos';

  @override
  String get syncSettingsExtras => 'Sincronizar también';

  @override
  String get syncSettingsIncludeLook => 'Tema y apariencia';

  @override
  String get syncSettingsIncludeLookSub =>
      'Desactívalo para que este dispositivo conserve su tema, colores y fondo de tarjetas';

  @override
  String get syncSettingsIncludeRmab => 'Ajustes de ReadMeABook';

  @override
  String get syncSettingsIncludeRmabSub =>
      'Incluye tu token API de ReadMeABook en el archivo sincronizado';

  @override
  String get syncSettingsSubtitle =>
      'Mantén tus ajustes iguales con tu propio servidor WebDAV';

  @override
  String get syncSettingsEnable => 'Sincronizar ajustes';

  @override
  String get syncSettingsServerUrl => 'URL de carpeta WebDAV';

  @override
  String get syncSettingsServerUrlHint =>
      'https://cloud.example.com/remote.php/dav/files/you/Absorb';

  @override
  String get syncSettingsUsername => 'Nombre de usuario';

  @override
  String get syncSettingsPassword => 'Contraseña';

  @override
  String get syncSettingsHeaders => 'Cabeceras personalizadas (opcional)';

  @override
  String get syncSettingsHeadersHint =>
      'Una por línea, p. ej. CF-Access-Client-Id: abc123';

  @override
  String get syncSettingsTest => 'Probar conexión';

  @override
  String get syncSettingsHoldToUpload => 'Mantén pulsado para subir ya';

  @override
  String get syncSettingsUploadNow => 'Subir ahora';

  @override
  String get syncSettingsDownloadNow => 'Descargar ahora';

  @override
  String get syncSettingsOk => 'Conectado';

  @override
  String get syncSettingsNoRemote => 'Conectado: aún no hay nada sincronizado';

  @override
  String get syncSettingsAuthFailed => 'Usuario o contraseña incorrectos';

  @override
  String get syncSettingsNetworkError => 'No se pudo acceder a esa dirección';

  @override
  String get syncSettingsNotConfigured =>
      'Rellena antes la dirección, el usuario y la contraseña';

  @override
  String get syncSettingsTooLarge =>
      'Tus ajustes son demasiado grandes para sincronizar';

  @override
  String get syncSettingsUploaded => 'Ajustes subidos';

  @override
  String get syncSettingsApplied =>
      'Ajustes actualizados desde tu otro dispositivo';

  @override
  String syncSettingsAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajustes actualizados desde tu otro dispositivo',
      one: '1 ajuste actualizado desde tu otro dispositivo',
    );
    return '$_temp0';
  }

  @override
  String get syncSettingsUpToDate => 'Ya está al día';

  @override
  String syncSettingsLastSynced(String when) {
    return 'Última sincronización: $when';
  }

  @override
  String get syncSettingsNever => 'Aún sin sincronizar';

  @override
  String navHoldPickTitle(String tab) {
    return 'Al mantener pulsado $tab...';
  }

  @override
  String get navHoldPickBody =>
      'Elige qué hace una pulsación larga en esta pestaña. Puedes cambiarlo después en Ajustes.';

  @override
  String get navHoldSettingTitle => 'Atajos de pulsación larga';

  @override
  String get navHoldSettingSubtitle =>
      'Qué hace la pulsación larga en cada pestaña';

  @override
  String get navHoldAskNextTime => 'Preguntar la próxima vez';

  @override
  String get navHoldNothing => 'Nada';

  @override
  String get navHoldPlayPause => 'Reproducir / pausar';

  @override
  String get navHoldOfflineMode => 'Modo sin conexión';

  @override
  String get navHoldOfflineOn => 'Modo sin conexión activado';

  @override
  String get navHoldOfflineOff => 'Modo sin conexión desactivado';

  @override
  String get navHoldMenu => 'Mostrar siempre el menú';

  @override
  String get navHoldStop => 'Detener reproducción';

  @override
  String get navHoldRmabSearch => 'Búsqueda en ReadMeABook';

  @override
  String get navHoldRmabRequests => 'Mis peticiones de libros';

  @override
  String get navHoldRmabWeb => 'Web de ReadMeABook';

  @override
  String get navHoldAdd => 'Añadir';

  @override
  String get navHoldMoveLeft => 'Mover a la izquierda';

  @override
  String get navHoldMoveRight => 'Mover a la derecha';

  @override
  String get navHoldRemoveFromMenu => 'Quitar del menú';

  @override
  String get navHoldEditHint =>
      'Mantén pulsado un elemento para moverlo o quitarlo';

  @override
  String get navHoldResetMenu => 'Restablecer el menú';

  @override
  String get navHoldMenuReset => 'Menú restablecido';

  @override
  String get bookStatsAction => 'Estadísticas de escucha';

  @override
  String get bookStatsYou => 'Tú';

  @override
  String get bookStatsEveryone => 'Todos';

  @override
  String get bookStatsListened => 'Tiempo escuchado';

  @override
  String get bookStatsSessions => 'Sesiones';

  @override
  String get bookStatsFirst => 'Primera escucha';

  @override
  String get bookStatsLast => 'Última escucha';

  @override
  String get bookStatsListeners => 'Personas que lo empezaron';

  @override
  String get bookStatsFinishedCount => 'Personas que lo terminaron';

  @override
  String get bookStatsTotalTime => 'Tiempo escuchado entre todos';

  @override
  String get bookStatsNobody => 'Aún no lo ha empezado nadie';

  @override
  String get bookStatsScanning => 'Revisando sesiones, puede tardar un poco...';

  @override
  String bookStatsScanningCount(int done, int total) {
    return 'Revisando sesiones, $done de $total personas...';
  }

  @override
  String bookStatsLastChecked(String when) {
    return 'Comprobado $when';
  }

  @override
  String get activityYourReading => 'Tu lectura';

  @override
  String get activityYourListening => 'Tu escucha';

  @override
  String activityLastRead(String when) {
    return 'Última lectura: $when';
  }

  @override
  String activityLastListened(String when) {
    return 'Última escucha: $when';
  }

  @override
  String get activityNotStarted => 'Sin empezar';

  @override
  String get activityNoReading => 'Aún no hay sesiones de lectura';

  @override
  String get activityTime => 'Tiempo';

  @override
  String get activityAverage => 'Media';

  @override
  String get activityProgress => 'Progreso';

  @override
  String activityReached(String percent) {
    return 'Alcanzado: $percent';
  }

  @override
  String get readingLogTitle => 'Registro de lectura';

  @override
  String get readingLogTotalTime => 'Tiempo total';

  @override
  String get readingLogAverageSession => 'Sesión media';

  @override
  String get readingLogActiveDays => 'Días activos';

  @override
  String readingLogActiveDaysOf(int active, int total) {
    return '$active de $total';
  }

  @override
  String get readingLogPace => 'Ritmo';

  @override
  String readingLogPacePerHour(String percent) {
    return '$percent%/h';
  }

  @override
  String get readingLogLastRead => 'Última lectura';

  @override
  String get readingLogStarted => 'Empezado';

  @override
  String get readingLogFinished => 'Terminado';

  @override
  String get readingLogNotSet => 'Sin definir';

  @override
  String readingLogLeftMinutes(int m) {
    return 'Unos $m min para terminar';
  }

  @override
  String readingLogLeftHours(int h) {
    return 'Unas $h h para terminar';
  }

  @override
  String readingLogLeftHoursMinutes(int h, int m) {
    return 'Unas $h h $m min para terminar';
  }

  @override
  String get readingLogLeftMax => 'Más de 99 h para terminar';

  @override
  String readingLogUpOnLastWeek(int percent) {
    return '$percent% más que la semana anterior';
  }

  @override
  String readingLogDownOnLastWeek(int percent) {
    return '$percent% menos que la semana anterior';
  }

  @override
  String get readingLogNewThisWeek => 'Nuevo esta semana';

  @override
  String get readingLogSameAsLastWeek => 'Igual que la semana anterior';

  @override
  String get readingLogQuietTwoWeeks => 'Nada en las últimas dos semanas';

  @override
  String get readingLogWhereYouRead => 'Dónde lo leíste';

  @override
  String get readingLogSourceIos => 'App de iOS';

  @override
  String get readingLogSourceAndroid => 'App de Android';

  @override
  String get readingLogChartTitle => 'Progreso en el tiempo';

  @override
  String get readingLogChartPosition => 'Posición alcanzada';

  @override
  String get readingLogChartMinutes => 'Minutos';

  @override
  String get readingLogRecords => 'Récords';

  @override
  String get readingLogLongestSession => 'Sesión más larga';

  @override
  String get readingLogBestDay => 'Mejor día';

  @override
  String get readingLogLongestStreak => 'Racha más larga';

  @override
  String readingLogStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get readingLogJumpedBack => 'Saltos atrás';

  @override
  String readingLogJumpedBackTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String get readingLogFirstOpened => 'Abierto por primera vez';

  @override
  String get readingLogAttempts => 'Intentos';

  @override
  String readingLogAttempt(int index) {
    return 'Intento $index';
  }

  @override
  String readingLogAttemptBegan(int index) {
    return 'Empezó el intento $index';
  }

  @override
  String get readingLogOutcomeCompleted => 'Completado';

  @override
  String get readingLogOutcomeSkimmed => 'Hojeado';

  @override
  String get readingLogOutcomeAbandoned => 'Abandonado';

  @override
  String get readingLogOutcomeInProgress => 'En curso';

  @override
  String readingLogSpanRange(String from, String to) {
    return 'De $from a $to';
  }

  @override
  String readingLogSpanSince(String from) {
    return 'Desde $from';
  }

  @override
  String readingLogSpanEnded(String to) {
    return 'Terminó $to';
  }

  @override
  String get readingLogSpanUnknown => 'Sin fechas registradas';

  @override
  String readingLogSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
    );
    return '$_temp0';
  }

  @override
  String readingLogShowing(int shown, int total) {
    return '$shown de $total';
  }

  @override
  String readingLogGapDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días sin leer',
      one: '1 día sin leer',
    );
    return '$_temp0';
  }

  @override
  String get readingLogEmpty => 'Aún no hay sesiones registradas';

  @override
  String get readingLogEmptyHint =>
      'Las sesiones aparecen aquí según lees o escuchas, desde cualquier app o dispositivo que sincronice con BookOrbit.';

  @override
  String get readingLogNoMatches => 'No hay sesiones en este periodo';

  @override
  String get readingLogAllTime => 'Desde siempre';

  @override
  String get readingLogLast30 => 'Últimos 30 días';

  @override
  String get readingLogLast90 => 'Últimos 90 días';

  @override
  String get readingLogThisYear => 'Este año';

  @override
  String get readingLogAllFormats => 'Todos los formatos';

  @override
  String get readingLogSortBy => 'Ordenar por';

  @override
  String get readingLogSortDay => 'Día';

  @override
  String get readingLogSortLength => 'Duración';

  @override
  String get readingLogSortChange => 'Cambio';

  @override
  String get readingLogSortReached => 'Alcanzado';

  @override
  String get readingLogNewestFirst => 'Más recientes primero';

  @override
  String get readingLogOldestFirst => 'Más antiguas primero';

  @override
  String get readingLogMostFirst => 'De mayor a menor';

  @override
  String get readingLogLeastFirst => 'De menor a mayor';

  @override
  String get readingLogDeleteTitle => '¿Borrar esta sesión?';

  @override
  String get readingLogDeleteBody =>
      'Se quitará del registro de lectura del libro y de tus estadísticas en BookOrbit.';

  @override
  String get readingLogDeleteFailed => 'No se pudo borrar la sesión';

  @override
  String get readingLogLoadFailed => 'No se pudo cargar el registro de lectura';

  @override
  String get navHoldServerScan => 'Escaneo del servidor';

  @override
  String get navHoldScanAll => 'Escanear todas las bibliotecas';

  @override
  String navHoldScanLibrary(String name) {
    return 'Escanear $name';
  }

  @override
  String get navHoldScanStarted => 'Escaneo iniciado';

  @override
  String get navHoldScanFailed => 'No se pudo iniciar el escaneo';

  @override
  String get navHoldAdminLogs => 'Registros del servidor';

  @override
  String navHoldAdminPage(String page) {
    return 'Admin: $page';
  }

  @override
  String get navHoldNothingPlaying => 'Aún no hay nada que reproducir';

  @override
  String get navHoldReadBook => 'Leer el libro actual';

  @override
  String get navHoldBookDetails => 'Detalles del libro actual';

  @override
  String get syncSourceTitle => '¿Qué copia debe conservar la sincronización?';

  @override
  String get syncSourceBody =>
      'Esta copia de seguridad activó la sincronización de ajustes. ¿Usar la última sincronización del servidor o tomar esta copia como referencia? Si eliges la copia, se sustituye la del servidor en todos tus dispositivos sincronizados.';

  @override
  String get syncSourceUseServer => 'La del servidor';

  @override
  String get syncSourceUseBackup => 'Esta copia';

  @override
  String get syncSettingsWhatTravels =>
      'Se sincronizan tus preferencias, velocidades por libro, diseño de inicio, orden de En curso, notas y subrayados del ebook. Los accesos, carpetas de descarga, descargas automáticas, estilos del lector y lo que aún no se haya enviado al servidor se quedan en este dispositivo.';

  @override
  String get syncSettingsDownloadWarnTitle =>
      '¿Sustituir los ajustes de este dispositivo?';

  @override
  String get syncSettingsDownloadWarnBody =>
      'La copia sincronizada sobrescribirá los ajustes de este dispositivo.';

  @override
  String get syncSettingsDownloadWarnConfirm => 'Sustituir';

  @override
  String get syncFirstTitle => 'Tu servidor ya tiene ajustes';

  @override
  String get syncFirstBody =>
      'Otro dispositivo ha sincronizado ajustes de esta cuenta. ¿Descargarlos aquí o sustituirlos por los de este dispositivo? Sustituirlos los cambia en todos los dispositivos sincronizados.';

  @override
  String get syncFirstDownload => 'Descargar';

  @override
  String get syncFirstUseDevice => 'Usar este dispositivo';

  @override
  String get syncHistoryTitle => 'Ajustes anteriores';

  @override
  String get syncHistoryBody =>
      'Este dispositivo guarda sus ajustes de antes de que una sincronización los cambiara, para que puedas volver. No incluye listas, notas ni subrayados.';

  @override
  String get syncHistoryKeep => 'Copias a conservar';

  @override
  String get syncHistoryEmpty => 'Aún no hay copias';

  @override
  String get syncHistoryBeforeSync => 'Antes de sincronizar';

  @override
  String get syncHistoryBeforeDownload => 'Antes de descargar';

  @override
  String get syncHistoryBeforeGoBack => 'Antes de volver atrás';

  @override
  String get syncHistoryGoBack => 'Volver';

  @override
  String get syncHistoryGoBackTitle => '¿Volver a estos ajustes?';

  @override
  String syncHistoryGoBackBody(String when) {
    return 'Este dispositivo vuelve a sus ajustes de $when. Los demás los recibirán en su próxima sincronización.';
  }

  @override
  String get syncHistoryRestored => 'Ajustes restaurados';

  @override
  String get readerCopied => 'Copiado al portapapeles';

  @override
  String get dictionaryNotFound => 'No hay definición para esta palabra.';

  @override
  String get dictionaryError =>
      'No se pudo acceder al diccionario. Revisa tu conexión.';

  @override
  String get dictionaryRetry => 'Reintentar';

  @override
  String get dictionarySearchWeb => 'Buscar en la web';

  @override
  String get readerTooltipCopy => 'Copiar';

  @override
  String get readerTooltipSearch => 'Buscar';

  @override
  String get readerTooltipDefine => 'Definir';

  @override
  String get readerTooltipTranslate => 'Traducir';

  @override
  String get readerSearchHint => 'Buscar en este libro…';

  @override
  String readerSearchMatches(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coincidencias de \"$query\"',
      one: '$count coincidencia de \"$query\"',
    );
    return '$_temp0';
  }

  @override
  String get readerSearchEmpty => 'Escribe una palabra o frase y toca buscar.';

  @override
  String readerSearchNoResults(String query) {
    return 'No hay coincidencias de \"$query\".';
  }

  @override
  String get transcriptionTitle => 'Transcripción';

  @override
  String get transcriptionAdvancedSubtitle =>
      'Para transcribir marcadores y encontrar tu punto entre audiolibro y ebook';

  @override
  String get transcriptionEnable => 'Activar transcripción';

  @override
  String get transcriptionEnableSubtitle =>
      'Añade Transcribir a los marcadores, Buscar posición en ebook al reproductor y Buscar en audiolibro al lector';

  @override
  String get transcriptionDisclaimer =>
      'Funciona por completo en tu dispositivo, no se envía nada. Gasta más batería y procesador mientras trabaja, y solo se pueden transcribir libros descargados.';

  @override
  String get transcriptionNeedModelHint =>
      'Descarga un modelo abajo para empezar a transcribir.';

  @override
  String get transcriptionModelSection => 'Modelos';

  @override
  String get transcriptionModelTiny => 'Tiny';

  @override
  String get transcriptionModelTinyDesc =>
      'El más rápido, menos preciso. Unos 31 MB.';

  @override
  String get transcriptionModelBase => 'Base';

  @override
  String get transcriptionModelBaseDesc => 'Un buen término medio. Unos 57 MB.';

  @override
  String get transcriptionModelSmall => 'Small';

  @override
  String get transcriptionModelSmallDesc =>
      'Más lento pero el más preciso; ideal en un móvil de gama alta. Unos 182 MB.';

  @override
  String get transcriptionAutoHint =>
      'Con varios descargados, cada tarea elige entre ellos. Los libros con ebook usan el más rápido, porque las palabras exactas salen del ebook. Los que no tienen usan el más preciso, salvo Leer a la vez, que se queda por debajo de Small para seguir el ritmo de la narración.';

  @override
  String get transcriptionDownload => 'Descargar';

  @override
  String get transcriptionDownloadFailed =>
      'Error en la descarga. Revisa la conexión y vuelve a probar.';

  @override
  String get transcribe => 'Transcribir';

  @override
  String get transcribing => 'Transcribiendo...';

  @override
  String get transcriptionResultTitle => 'Transcripción';

  @override
  String get transcriptionSaveToNote => 'Guardar en la nota';

  @override
  String get transcriptionSavedToNote => 'Guardado en la nota del marcador';

  @override
  String get transcriptionDisabledHint =>
      'Activa la transcripción de marcadores en Ajustes, en Avanzado.';

  @override
  String get transcriptionNoModelDownloaded =>
      'Descarga antes un modelo de transcripción en Ajustes.';

  @override
  String get transcriptionNotDownloadedBook =>
      'Descarga este libro o conéctate al servidor para transcribirlo.';

  @override
  String get transcriptionNoMetadataMsg =>
      'No se localiza este punto en la descarga. Prueba a descargar el libro de nuevo.';

  @override
  String get transcriptionBusyMsg =>
      'Ya se está transcribiendo algo. Espera un momento.';

  @override
  String get transcriptionEmptyMsg => 'No se ha detectado voz en este punto.';

  @override
  String get transcriptionFailedMsg =>
      'No se pudo transcribir este punto. Vuelve a probar.';

  @override
  String get transcriptionPlaySnippet => 'Escuchar';

  @override
  String get transcriptionPauseSnippet => 'Pausar';

  @override
  String get transcriptionIntroBody =>
      'Escucha la cantidad de audio elegida, empezando justo antes del marcador, y la convierte en texto en tu dispositivo. Los clips largos tardan más y la transcripción no es 100% precisa. Al terminar, el texto se guarda en la nota del marcador, listo para corregir o compartir.';

  @override
  String get transcriptionUseEbookText =>
      'Usar el texto exacto del ebook si coincide';

  @override
  String get lyricsMode => 'Transcripción en directo';

  @override
  String get lyricsListeningAhead => 'Escuchando por adelantado...';

  @override
  String get lyricsFindingWords => 'Abriendo el libro...';

  @override
  String get lyricsAudioUnreadable =>
      'Transcripción en directo detenida. No se pudo cargar el audio del libro.';

  @override
  String get lyricsNoWords => 'No se pudo cargar el texto de este libro';

  @override
  String get cardShowCover => 'Portada';

  @override
  String get lyricsDisplaySection => 'Transcripción en directo';

  @override
  String get lyricsFontSize => 'Tamaño de línea';

  @override
  String get readAlongSettingsSubtitle =>
      'Qué necesita y cómo se ven las palabras';

  @override
  String get readAlongNeedsOne => 'Leer a la vez necesita uno de estos';

  @override
  String get readAlongNeedsThis => 'Leer a la vez necesita esto';

  @override
  String get readAlongNeedsEpub => 'Un EPUB con narración';

  @override
  String get readAlongNeedsEpubHint =>
      'La narración y sus tiempos ya están en el libro, no hay que configurar nada.';

  @override
  String get readAlongNeedsWhisper => 'Transcripción';

  @override
  String get readAlongNeedsWhisperHint =>
      'En otros audiolibros, Whisper escucha a la vez y escribe las palabras en este dispositivo.';

  @override
  String get readAlongWhisperReady => 'Listo';

  @override
  String get readAlongWhisperSetUp => 'Configurar';

  @override
  String get readAlongOpens => 'Leer a la vez se abre';

  @override
  String get readAlongOpensHint =>
      'La tarjeta muestra las palabras en lugar de la portada mientras escuchas. El lector abre el ebook completo.';

  @override
  String get readAlongOpensCard => 'En la tarjeta';

  @override
  String get readAlongOpensReader => 'En el lector';

  @override
  String get lyricsBatteryInfo =>
      'Transcribir mientras escuchas gasta más batería y procesador. En móviles lentos las líneas pueden tardar más en aparecer.';

  @override
  String get lyricsClearCache => 'Borrar caché de transcripciones';

  @override
  String lyricsClearCacheHint(String size) {
    return '$size de líneas transcritas guardadas. Los libros y episodios borrados se vuelven a transcribir al escucharlos.';
  }

  @override
  String get lyricsClearCacheConfirm =>
      '¿Borrar las transcripciones guardadas de todos los libros y episodios? Se regeneran solas al escuchar.';

  @override
  String get lyricsCacheCleared => 'Caché de transcripciones borrada';

  @override
  String get lyricsIntroBody =>
      'Escucha un poco por delante de la narración y muestra cada línea al pronunciarse, transcrita en tu móvil: nada sale del dispositivo. Tras activarlo, espera unos segundos antes de reproducir para que tome ventaja. La transcripción aparece cuando la tiene, y empezar en pausa da el resultado más fluido. Gasta más batería y procesador mientras funciona.';

  @override
  String lyricsBuildingLead(String percent) {
    return 'Adelantándose a la narración... $percent';
  }

  @override
  String lyricsCantKeepUp(String speed) {
    return 'No se puede transcribir al ritmo de tu escucha a $speed';
  }

  @override
  String get lyricsTurnOn => 'Activar';

  @override
  String get readAlong => 'Leer a la vez';

  @override
  String get readAlongNeedsPlaying => 'Reproduce antes el audiolibro';

  @override
  String get narrationListen => 'Escuchar';

  @override
  String get narrationPlayFromHere => 'Reproducir desde aquí';

  @override
  String get narrationPreparing => 'Preparando la narración';

  @override
  String get narrationNone => 'Este ebook no tiene narración';

  @override
  String get narrationDownloadTitle => 'Descargar para escuchar';

  @override
  String get narrationDownloadBody =>
      'Este libro es un EPUB3 que se lee solo en voz alta. Audiobookshelf no puede emitir su narración, así que hay que descargar el audio antes de reproducirlo.';

  @override
  String get narrationDownloadStarted =>
      'Descargando la narración. Toca Reproducir cuando termine.';

  @override
  String get narrationTextBody =>
      'El EPUB de este libro tiene las palabras de cada momento del audio, así que el texto se copia directamente del libro. Elige cuánto añadir a la nota del marcador.';

  @override
  String get narrationTextLoading => 'Obteniendo el texto del libro';

  @override
  String get downloadToAbsorb => 'Descargar para reproducir';

  @override
  String get narrationUpNextTitle => 'Descarga lo siguiente';

  @override
  String narrationUpNextBody(String title) {
    return '$title es el siguiente de tu cola. Es un EPUB3 que se lee solo, así que hay que descargarlo antes de reproducirlo.';
  }

  @override
  String narrationQueueStopped(String title) {
    return 'Detenido antes de $title. Descárgalo para seguir.';
  }

  @override
  String get transcriptionNeedsDownload =>
      'Necesita el audio en el móvil. ¿Descargarlo ahora?';

  @override
  String get transcriptionDownloadStarted =>
      'Descargando. Vuelve a activarlo cuando termine';

  @override
  String get readAlongFollow => 'Leer a la vez sigue';

  @override
  String get syncReadingListening => 'Sincronizar lectura y escucha';

  @override
  String get syncReadingListeningHint =>
      'Para libros con audiolibro y ebook. Al dejar de escuchar, el ebook avanza hasta donde paraste. Al salir del lector, el audiolibro avanza hasta tu página. Solo se mueve hacia delante.';

  @override
  String get syncEbookMoved => 'Ebook movido a donde dejaste de escuchar';

  @override
  String get syncAudioMoved => 'Audiolibro movido a donde dejaste de leer';

  @override
  String get syncAudioOffer => 'Toca para ir a donde dejaste de leer';

  @override
  String get syncFindingAudio => 'Buscando tu página en el audiolibro';

  @override
  String get syncFindingEbook => 'Buscando tu posición en el ebook';

  @override
  String get syncFailed => 'No se ha podido sincronizar tu posición';

  @override
  String get syncAlreadyTogether => 'Ya está sincronizado';

  @override
  String get syncPosition => 'Sincronizar posición';

  @override
  String get readAlongFollowHint =>
      'La mayoría de los EPUB con lectura en voz alta solo tienen tiempos por frase. Con la transcripción se calculan los de cada palabra y pueden desviarse un poco.';

  @override
  String get readAlongFollowWord => 'Palabra';

  @override
  String get readAlongFollowSentence => 'Frase';

  @override
  String get readAlongStyle => 'Estilo de resaltado';

  @override
  String get readAlongStyleHint =>
      'Clásico colorea las palabras según se leen. Tinta invisible las escribe en la página según se leen y las desvanece después. Solo en el lector.';

  @override
  String get readAlongStyleClassic => 'Clásico';

  @override
  String get readAlongStyleInk => 'Tinta invisible';

  @override
  String get readAlongAsReading => 'Contar Leer a la vez como lectura';

  @override
  String get readAlongAsReadingHint =>
      'Si está desactivado, cuenta como tiempo de escucha en tus estadísticas.';

  @override
  String get readAlongColor => 'Color de Leer a la vez';

  @override
  String get readAlongLost => 'No se encuentra la narración en la página';

  @override
  String get readAlongBackToNarration => 'Volver a la narración';

  @override
  String get findInEbook => 'Buscar en el ebook';

  @override
  String get findInEbookSearching => 'Buscando este punto en el ebook...';

  @override
  String get findInEbookNotFound =>
      'No se ha encontrado este punto en el ebook.';

  @override
  String get findInEbookNeedsEpub =>
      'Para buscar en el ebook hace falta un EPUB.';

  @override
  String get findInEbookNoEbook => 'Este libro no tiene ebook.';

  @override
  String get findInAudiobook => 'Buscar en el audiolibro';

  @override
  String get findInAudiobookSearching =>
      'Buscando este punto en el audiolibro...';

  @override
  String get findInAudiobookStillSearching =>
      'Aún buscando este punto en el audio...';

  @override
  String get findInAudiobookSearchingLong =>
      'Capítulo largo, seguimos buscando. Puede tardar un minuto o dos...';

  @override
  String get findInAudiobookNotFound =>
      'No se ha encontrado este punto en el audiolibro.';

  @override
  String get transcriptionWhisperInfo =>
      'La transcripción usa Whisper, un modelo abierto de reconocimiento de voz que escucha la narración y escribe las palabras, todo en este dispositivo.';

  @override
  String get transcriptionWhisperLearnMore => 'Más información sobre Whisper';

  @override
  String get findInAudiobookIntroBody =>
      'Escucha el audiolibro cerca de donde estás leyendo y lo compara con este pasaje, todo en tu dispositivo. Puede tardar hasta un minuto. Si no hay una coincidencia fiable, no se mueve nada.';

  @override
  String get findInAudiobookAfterLabel => 'Al encontrar el punto';

  @override
  String get findInAudiobookStay => 'Seguir leyendo';

  @override
  String get findInAudiobookGoPlayer => 'Abrir el reproductor';

  @override
  String get findInAudiobookPlaying =>
      'Reproduciendo este pasaje en el audiolibro';

  @override
  String get catchUpAudioAhead =>
      'El audiolibro va más avanzado. Toca para ir allí.';

  @override
  String get catchUpPageAhead =>
      'Esta página va por delante del audiolibro. Toca para traerlo aquí.';

  @override
  String get readerShortcutButton => 'Botón de acceso rápido';

  @override
  String get keepScreenOn => 'Mantener pantalla encendida';

  @override
  String get keepScreenOnActive => 'La pantalla seguirá encendida';

  @override
  String get keepScreenOnUntilClosed =>
      'La pantalla seguirá encendida hasta que cierres la app';

  @override
  String get keepScreenOnOff => 'La pantalla puede volver a apagarse';

  @override
  String get keepScreenOnOffUntilRestart =>
      'Desactivado hasta reiniciar la app. El ajuste sigue activado';

  @override
  String get keepScreenOnPlayer => 'Pantalla encendida en el reproductor';

  @override
  String get keepScreenOnPlayerSubtitle =>
      'La pantalla no se apaga con el reproductor abierto';

  @override
  String get keepScreenOnCarMode => 'Pantalla encendida en modo coche';

  @override
  String get keepScreenOnCarModeSubtitle =>
      'La pantalla no se apaga con el modo coche abierto';

  @override
  String get loginServerType => 'Tipo de servidor';

  @override
  String get authBookOrbitDefaultPassword =>
      'Esta cuenta aún tiene la contraseña predeterminada. Cámbiala en BookOrbit y vuelve a iniciar sesión.';

  @override
  String get authBookOrbitPasswordOff =>
      'El inicio de sesión con contraseña está desactivado en este servidor. Usa un enlace mágico o el inicio de sesión único.';

  @override
  String get authServerIsBookOrbit =>
      'Este es un servidor BookOrbit. Elige BookOrbit encima de la dirección del servidor.';

  @override
  String get authServerIsAudiobookshelf =>
      'Este es un servidor Audiobookshelf. Elige Audiobookshelf encima de la dirección del servidor.';

  @override
  String get castNotAvailableBookOrbit =>
      'No se puede transmitir con servidores BookOrbit';

  @override
  String get loginMagicLink => 'Enlace mágico';

  @override
  String get loginMagicLinkDescription =>
      'Inicia sesión con un enlace mágico de BookOrbit, o pega un enlace de contraseña para establecerla.';

  @override
  String get collectionPublicTitle => 'Pública';

  @override
  String get collectionPublicSubtitle =>
      'Todos en este servidor pueden ver esta colección';

  @override
  String loginSignInWithProvider(String provider) {
    return 'Iniciar sesión con $provider';
  }

  @override
  String get loginSignInWithSso => 'Iniciar sesión con SSO';

  @override
  String get loginChooseSsoProvider => 'Elige cómo iniciar sesión';

  @override
  String get loginRedirectUriBookOrbit =>
      'URI de redirección: bookorbit://oauth2-callback';

  @override
  String get readStatusTitle => 'Estado de lectura';

  @override
  String get readStatusHint =>
      'Escuchar o leer el libro puede cambiarlo de nuevo.';

  @override
  String get readStatusUnread => 'Sin leer';

  @override
  String get readStatusWantToRead => 'Quiero leerlo';

  @override
  String get readStatusReading => 'Leyendo';

  @override
  String get readStatusOnHold => 'En pausa';

  @override
  String get readStatusRereading => 'Releyendo';

  @override
  String get readStatusRead => 'Leído';

  @override
  String get readStatusSkimmed => 'Leído por encima';

  @override
  String get readStatusAbandoned => 'Abandonado';

  @override
  String get personalNoteTitle => 'Tu nota';

  @override
  String get personalNoteAdd => 'Añadir una nota privada';

  @override
  String get personalNoteHint => 'Solo tú puedes ver esta nota.';

  @override
  String get moreLikeThis => 'Más como este';

  @override
  String get coverSlotAudiobook => 'Portada del audiolibro';

  @override
  String get coverSlotBook => 'Portada del libro';

  @override
  String get cardButtonShape => 'Forma de los botones';

  @override
  String get cardButtonShapeSubtitle =>
      'Píldoras anchas en cuadrícula, botones redondos con su nombre debajo o una barra de iconos';

  @override
  String get cardButtonShapePills => 'Píldoras';

  @override
  String get cardButtonShapeRound => 'Redondos';

  @override
  String get cardButtonShapeBar => 'Barra';

  @override
  String get cardButtonFill => 'Fondo de los botones';

  @override
  String get cardButtonFillSubtitle =>
      'Cómo se rellenan los botones de la tarjeta del reproductor';

  @override
  String get cardButtonFillClear => 'Transparente';

  @override
  String get cardButtonFillSubtle => 'Sutil';

  @override
  String get cardButtonFillSolid => 'Sólido';

  @override
  String get signedOutTapToSignIn =>
      'Sesión cerrada. Toca para volver a entrar.';

  @override
  String get authSignedOutKeepListening =>
      'Se ha cerrado tu sesión. Las descargas siguen funcionando. Toca la nube roja para volver a entrar.';

  @override
  String signedOutSyncNote(String username, String server) {
    return 'Lo que escuches sin sesión se guarda en este teléfono y se sincroniza cuando vuelvas a entrar como $username en $server. Sirve cualquier forma de acceder a esa cuenta.';
  }

  @override
  String get comicReadingDirection => 'Sentido de lectura';

  @override
  String comicPageNumber(int page) {
    return 'Página $page';
  }

  @override
  String get comicBookmarkRemoveFailed =>
      'No se ha podido quitar el marcador del servidor. Inténtalo cuando tengas conexión.';

  @override
  String get comicLeftToRight => 'De izquierda a derecha';

  @override
  String get comicRightToLeft => 'De derecha a izquierda (manga)';

  @override
  String get readerDirection => 'Sentido';

  @override
  String get comicNeedsConnection =>
      'Este cómic se abre página a página desde tu servidor, así que necesita conexión.';

  @override
  String get comicNoPages => 'No hay páginas en este cómic.';

  @override
  String get boAdminTitle => 'Administración del servidor';

  @override
  String get boAdminSubtitle =>
      'Usuarios y bibliotecas de este servidor BookOrbit';

  @override
  String get boAdminUsers => 'Usuarios';

  @override
  String get boAdminLibraries => 'Bibliotecas';

  @override
  String boAdminUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String boAdminLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotecas',
      one: '1 biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get boAdminSaved => 'Guardado';

  @override
  String get boAdminFailed => 'No ha funcionado. Inténtalo de nuevo.';

  @override
  String get boAdminOffline => 'No se ha podido conectar con el servidor.';

  @override
  String get boUsersSearch => 'Buscar usuarios';

  @override
  String get boUsersNone => 'No hay usuarios';

  @override
  String get boUsersFilterAll => 'Todos';

  @override
  String get boUsersFilterAdmins => 'Admins';

  @override
  String get boUsersFilterActive => 'Activos';

  @override
  String get boUsersFilterInactive => 'Inactivos';

  @override
  String get boUsersFilterAttention => 'Requieren atención';

  @override
  String get boUserBadgeAdmin => 'Admin';

  @override
  String get boUserBadgeInactive => 'Inactivo';

  @override
  String get boUserBadgeLocked => 'Bloqueado';

  @override
  String get boUserBadgeNoPassword => 'Sin contraseña aún';

  @override
  String boUserLastActive(String date) {
    return 'Última actividad: $date';
  }

  @override
  String get boUserNeverSignedIn => 'Nunca ha entrado';

  @override
  String get boUserNew => 'Nuevo usuario';

  @override
  String get boUserCreate => 'Crear';

  @override
  String get boUserUsername => 'Nombre de usuario';

  @override
  String get boUserUsernameHint =>
      'Mínimo 3 caracteres. No se puede cambiar después.';

  @override
  String get boUserName => 'Nombre';

  @override
  String get boUserEmail => 'Correo';

  @override
  String get boUserEmailInvalid => 'Introduce un correo válido';

  @override
  String get boUserActive => 'Activo';

  @override
  String get boUserActiveSubtitle =>
      'Los usuarios inactivos no pueden iniciar sesión';

  @override
  String get boUserAdmin => 'Administrador';

  @override
  String get boUserAdminSubtitle => 'Acceso total a todo el servidor';

  @override
  String get boUserAdminHasAll =>
      'Los administradores tienen todos los permisos y ven todas las bibliotecas.';

  @override
  String get boUserPermissions => 'Permisos';

  @override
  String get boUserPresetNone => 'Ninguno';

  @override
  String get boUserPresetStandard => 'Estándar';

  @override
  String get boUserPresetEverything => 'Todo';

  @override
  String get boUserLibraries => 'Bibliotecas';

  @override
  String get boUserLibrariesHint =>
      'Las bibliotecas que puede ver esta persona.';

  @override
  String get boUserPasswordLink => 'Enviar enlace de contraseña';

  @override
  String get boUserPasswordLinkSubtitle =>
      'Un enlace para establecer una contraseña nueva';

  @override
  String get boUserExternal =>
      'Entra con inicio de sesión único, así que la contraseña se gestiona allí.';

  @override
  String get boUserUnlock => 'Desbloquear cuenta';

  @override
  String get boUserUnlocked => 'Cuenta desbloqueada';

  @override
  String get boUserDelete => 'Borrar usuario';

  @override
  String boUserDeleteTitle(String name) {
    return '¿Borrar a $name?';
  }

  @override
  String get boUserDeleteBody =>
      'Se eliminan su cuenta y todo lo que tiene en este servidor. No se puede deshacer.';

  @override
  String get boUserDeleted => 'Usuario borrado';

  @override
  String get boUserLinkTitle => 'Enlace de contraseña';

  @override
  String boUserLinkBody(String name) {
    return 'Comparte este enlace con $name. Permite establecer una contraseña y dura 15 minutos.';
  }

  @override
  String boUserLinkBodyUntil(String name, String time) {
    return 'Comparte este enlace con $name. Permite establecer una contraseña y funciona hasta $time.';
  }

  @override
  String get boPasswordRules =>
      'Mínimo 8 caracteres, con una mayúscula, una minúscula y un número.';

  @override
  String get boSetPasswordTitle => 'Establece tu contraseña';

  @override
  String get boSetPasswordSubmit => 'Guardar contraseña y entrar';

  @override
  String boSetPasswordLinkBody(String username, String server) {
    return 'Elige una contraseña para $username en $server.';
  }

  @override
  String boSetPasswordLinkBodyNoName(String server) {
    return 'Elige una contraseña para tu cuenta en $server.';
  }

  @override
  String get boSetPasswordStartingBody =>
      'Esta cuenta aún tiene la contraseña con la que se creó. Elige una nueva para terminar de entrar.';

  @override
  String get boSetPasswordTrust =>
      'Continúa solo si confías en quien te ha enviado este enlace.';

  @override
  String get boPasswordLinkExpired =>
      'Este enlace ha caducado o ya se ha usado. Pide otro al admin del servidor.';

  @override
  String boPasswordSetSignInFailed(String error) {
    return 'Tu contraseña está guardada, pero no se ha podido iniciar sesión: $error';
  }

  @override
  String get boChangePasswordSubtitle => 'Cambia tu contraseña de BookOrbit';

  @override
  String get boPasswordChangeEffect =>
      'Al cambiar la contraseña se cierran tus otras sesiones de BookOrbit. Este dispositivo sigue conectado.';

  @override
  String get boPasswordChanged =>
      'Contraseña cambiada. Se ha cerrado la sesión en los demás dispositivos.';

  @override
  String boPasswordShareDescription(String username) {
    return 'Envía este enlace o haz que $username escanee el código QR para elegir contraseña y entrar en Karbook. Dura 15 minutos.';
  }

  @override
  String boPasswordShareDescriptionUntil(String username, String time) {
    return 'Envía este enlace o haz que $username escanee el código QR para elegir contraseña y entrar en Karbook. Funciona hasta $time.';
  }

  @override
  String boPasswordShareWarning(String username) {
    return 'Cualquiera con este enlace puede elegir la contraseña de $username hasta que se use o caduque.';
  }

  @override
  String get setupLinkCopyWebLink => 'Copiar enlace web';

  @override
  String get boUserLinkCopy => 'Copiar enlace';

  @override
  String get boUserLinkCopied => 'Enlace copiado';

  @override
  String get boUserLinkShare => 'Compartir';

  @override
  String get boUserNoLink =>
      'Se ha añadido el usuario, pero el servidor no ha enviado enlace de contraseña. Envíalo desde su página.';

  @override
  String get boPermGroupLibrary => 'Biblioteca y libros';

  @override
  String get boPermGroupRequests => 'Peticiones de libros';

  @override
  String get boPermGroupDevices => 'Dispositivos';

  @override
  String get boPermGroupIntegrations => 'Integraciones de lectura';

  @override
  String get boPermGroupDock => 'Book Dock';

  @override
  String get boPermGroupEmail => 'Correo y notificaciones';

  @override
  String get boPermGroupAdmin => 'Administración';

  @override
  String get boPermLibraryDownload => 'Descargar libros';

  @override
  String get boPermLibraryUpload => 'Subir libros';

  @override
  String get boPermLibraryEditMetadata => 'Editar metadatos';

  @override
  String get boPermLibraryDeleteBooks => 'Borrar libros';

  @override
  String get boPermBookRequestAccess => 'Pedir libros';

  @override
  String get boPermBookRequestAutoApprove =>
      'Peticiones aprobadas automáticamente';

  @override
  String get boPermBookRequestSelfFulfill =>
      'Descargar directamente los libros pedidos';

  @override
  String get boPermManageBookRequests => 'Gestionar peticiones de libros';

  @override
  String get boPermKoboSync => 'Sincronización con Kobo';

  @override
  String get boPermKoreaderSync => 'Sincronización con KOReader';

  @override
  String get boPermOpdsAccess => 'Acceso OPDS';

  @override
  String get boPermHardcoverSync => 'Sincronización con Hardcover';

  @override
  String get boPermReadwiseSync => 'Sincronización con Readwise';

  @override
  String get boPermStorygraphSync => 'Sincronización con StoryGraph';

  @override
  String get boPermBookDockAccess => 'Usar Book Dock';

  @override
  String get boPermManageBookDock => 'Gestionar Book Dock';

  @override
  String get boPermEmailSend => 'Enviar libros por correo';

  @override
  String get boPermNotificationAccess => 'Notificaciones';

  @override
  String get boPermManageEmail => 'Gestionar correo';

  @override
  String get boPermManageLibraries => 'Gestionar bibliotecas';

  @override
  String get boPermManageMetadataConfig => 'Ajustes de metadatos';

  @override
  String get boPermManageIcons => 'Gestionar iconos';

  @override
  String get boPermManageUsers => 'Gestionar usuarios';

  @override
  String get boPermViewUserActivity => 'Ver actividad de usuarios';

  @override
  String get boPermViewAuditLog => 'Ver el registro de auditoría';

  @override
  String get boPermManageAppSettings => 'Ajustes de la app';

  @override
  String get boLibsNone => 'Aún no hay bibliotecas';

  @override
  String boLibBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get boLibScanNow => 'Escanear ahora';

  @override
  String get boLibScanStarted => 'Escaneo iniciado';

  @override
  String get boLibScanning => 'Escaneando';

  @override
  String boLibLastScan(String date, int added, int updated, int missing) {
    return 'Escaneada el $date: $added añadidos, $updated actualizados, $missing desaparecidos';
  }

  @override
  String get boLibScanFailed => 'El último escaneo ha fallado';

  @override
  String get boLibNeverScanned => 'Aún sin escanear';

  @override
  String get boLibNew => 'Nueva biblioteca';

  @override
  String get boLibName => 'Nombre';

  @override
  String get boLibNeedName => 'Ponle nombre a la biblioteca';

  @override
  String get boLibIcon => 'Icono';

  @override
  String get boLibFolders => 'Carpetas';

  @override
  String get boLibFoldersHint =>
      'Carpetas del servidor donde están los libros de esta biblioteca.';

  @override
  String get boLibNeedFolder => 'Añade al menos una carpeta';

  @override
  String get boLibAddFolder => 'Añadir carpeta';

  @override
  String boLibFolderFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String boLibFolderInUse(String library) {
    return 'Ya está en $library';
  }

  @override
  String get boLibFolderUnreadable => 'El servidor no puede leer esta carpeta';

  @override
  String get boLibFolderRescan =>
      'Al cambiar las carpetas se vuelve a escanear la biblioteca.';

  @override
  String get boLibOrganization => 'Los libros se guardan como';

  @override
  String get boLibPerFolder => 'Un libro por carpeta';

  @override
  String get boLibPerFile => 'Un libro por archivo';

  @override
  String get boLibOrganizationFixed =>
      'No se puede cambiar una vez creada la biblioteca.';

  @override
  String get boLibWatch => 'Vigilar cambios';

  @override
  String get boLibWatchSubtitle =>
      'Detecta archivos nuevos y modificados según aparecen';

  @override
  String get boLibSchedule => 'Escaneo programado';

  @override
  String get boLibScheduleOff => 'Apagado';

  @override
  String get boLibScheduleDaily => 'Diario';

  @override
  String get boLibScheduleWeekly => 'Semanal';

  @override
  String boLibScheduleCustom(String cron) {
    return 'Personalizado ($cron)';
  }

  @override
  String get boLibScheduleHint => 'Se ejecuta a las 3:00, hora del servidor.';

  @override
  String get boLibCovers => 'Forma de la portada';

  @override
  String get boLibCoverBook => 'Libro (2:3)';

  @override
  String get boLibCoverSquare => 'Cuadrada (1:1)';

  @override
  String get boLibAccess => 'Quién puede verla';

  @override
  String get boLibAccessHint =>
      'Los administradores ven todas las bibliotecas. El resto necesita acceso aquí.';

  @override
  String get boLibAccessNone => 'De momento, solo administradores';

  @override
  String get boLibAccessAdd => 'Añadir persona';

  @override
  String get boLibAccessEveryoneHas => 'Todos tienen ya acceso';

  @override
  String get boLibLevelViewer => 'Lector';

  @override
  String get boLibLevelEditor => 'Editor';

  @override
  String get boLibLevelOwner => 'Propietario';

  @override
  String get boLibAccessRemove => 'Quitar acceso';

  @override
  String get boLibDelete => 'Borrar biblioteca';

  @override
  String boLibDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get boLibDeleteBody =>
      'La biblioteca se elimina de BookOrbit, junto con el progreso y los subrayados de sus libros. Los archivos del servidor no se tocan.';

  @override
  String get boLibDeleted => 'Biblioteca borrada';

  @override
  String get boFolderPickTitle => 'Elige una carpeta';

  @override
  String get boFolderUseThis => 'Usar esta carpeta';

  @override
  String get boFolderEmpty => 'No hay carpetas dentro';

  @override
  String get statsTotalTime => 'TIEMPO TOTAL';

  @override
  String get statsTotalReadingTime => 'TIEMPO TOTAL DE LECTURA';

  @override
  String statsDaysOfTime(String days) {
    return 'Son $days días';
  }

  @override
  String statsHoursOfTime(String hours) {
    return 'Son $hours horas';
  }

  @override
  String get statsMediaAll => 'Todo';

  @override
  String get statsMediaListening => 'Escucha';

  @override
  String get statsMediaReading => 'Lectura';

  @override
  String statsZoneMismatch(String server, String phone) {
    return 'BookOrbit cuenta tus días según la zona $server, pero este teléfono usa $phone. El tiempo de última hora puede caer en el día equivocado.';
  }

  @override
  String statsZoneUse(String zone) {
    return 'Usar $zone';
  }

  @override
  String statsZoneSaved(String zone) {
    return 'BookOrbit ya usa $zone. Los días anteriores pueden tardar unos minutos en actualizarse.';
  }

  @override
  String get statsZoneFailed =>
      'No se ha podido cambiar la zona horaria en BookOrbit';

  @override
  String get statsTimeOfDay => 'Hora del día';

  @override
  String statsBusiestAround(String time) {
    return 'Más actividad hacia las $time';
  }

  @override
  String get statsFinishedByMonth => 'Libros terminados por mes';

  @override
  String statsFinishedLast12(int count) {
    return '$count en los últimos 12 meses';
  }

  @override
  String get statsWhereTitle => 'Dónde escuchas y lees';

  @override
  String get statsLast12Months => 'Últimos 12 meses';

  @override
  String get statsHabits => 'Hábitos';

  @override
  String get statsTypicalSession => 'Sesión habitual';

  @override
  String get statsProgressPerSession => 'Progreso por sesión';

  @override
  String get statsTimeToFinish => 'Tiempo para terminar';

  @override
  String statsDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get statsBooksStarted => 'Libros empezados';

  @override
  String get statsBooksInProgress => 'En curso';

  @override
  String get statsAverageProgress => 'Progreso medio';

  @override
  String get statsTopBooks => 'Libros destacados';

  @override
  String get statsYearRead => 'Leídos';

  @override
  String boNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin leer',
      one: '1 sin leer',
      zero: 'Nada nuevo',
    );
    return '$_temp0';
  }

  @override
  String get boNotificationsMarkAllRead => 'Marcar todo leído';

  @override
  String get boNotificationsClearAll => 'Borrar todo';

  @override
  String get boNotificationsClearTitle => '¿Borrar todas las notificaciones?';

  @override
  String get boNotificationsClearBody =>
      'Se eliminan todas las notificaciones de tu cuenta de BookOrbit.';

  @override
  String get boNotificationsEmpty => 'Aún no hay notificaciones';

  @override
  String get boNotificationsLoadFailed =>
      'No se han podido cargar las notificaciones';

  @override
  String get boNotificationsUpdateFailed =>
      'No se han podido actualizar las notificaciones en BookOrbit';

  @override
  String boNotificationsOccurrences(int count) {
    return 'Ha ocurrido $count veces';
  }

  @override
  String get boNotificationsSettings => 'Ajustes de notificaciones';

  @override
  String get boNotificationsSettingsIntro =>
      'Elige qué notificaciones guarda BookOrbit para ti.';

  @override
  String get boNotificationsProblemsHint =>
      '«Problemas» te avisa únicamente cuando algo falla o requiere atención.';

  @override
  String get boNotificationLevelOff => 'Apagado';

  @override
  String get boNotificationLevelProblems => 'Problemas';

  @override
  String get boNotificationLevelAll => 'Todo';

  @override
  String get boNotificationsSaved => 'Ajustes de notificaciones guardados';

  @override
  String get boNotificationsSaveFailed =>
      'No se han podido guardar los ajustes de notificaciones';

  @override
  String get boNotificationGroupLibrary => 'Biblioteca';

  @override
  String get boNotificationGroupFiles => 'Archivos';

  @override
  String get boNotificationGroupIntegrations => 'Integraciones';

  @override
  String get boNotificationGroupPersonal => 'Personal';

  @override
  String get boNotifyScanning => 'Escaneo de bibliotecas';

  @override
  String get boNotifyScanningDesc =>
      'Cuando un escaneo termina, falla o detecta libros desaparecidos.';

  @override
  String get boNotifyMetadata => 'Obtención de metadatos';

  @override
  String get boNotifyMetadataDesc =>
      'Cuando las búsquedas de metadatos de tus libros terminan o fallan.';

  @override
  String get boNotifyAuthorEnrichment => 'Datos de autores';

  @override
  String get boNotifyAuthorEnrichmentDesc =>
      'Cuando terminan de descargarse biografías y fotos de autores.';

  @override
  String get boNotifyFileWriteBack => 'Guardado en archivos';

  @override
  String get boNotifyFileWriteBackDesc =>
      'Cuando los datos editados se guardan en los archivos de los libros.';

  @override
  String get boNotifyFileRename => 'Cambio de nombre de archivos';

  @override
  String get boNotifyFileRenameDesc =>
      'Cuando un archivo se renombra según tu patrón de nombres.';

  @override
  String get boNotifyBulkRename => 'Renombrado masivo';

  @override
  String get boNotifyBulkRenameDesc =>
      'Cuando renombrar muchos libros, o moverlos entre bibliotecas, termina o falla.';

  @override
  String get boNotifyMigration => 'Importaciones';

  @override
  String get boNotifyMigrationDesc =>
      'Cuando una importación desde otra app de biblioteca termina o falla.';

  @override
  String get boNotifyBookDock => 'Book Dock';

  @override
  String get boNotifyBookDockDesc =>
      'Cuando Book Dock termina de añadir libros o tiene problemas.';

  @override
  String get boNotifyBookRequests => 'Peticiones de libros';

  @override
  String get boNotifyBookRequestsDesc =>
      'Cuando se envía o resuelve una petición, o el libro pasa a estar disponible.';

  @override
  String get boNotifyEmail => 'Envío por correo';

  @override
  String get boNotifyEmailDesc =>
      'Cuando el envío de un libro por correo funciona o falla.';

  @override
  String get boNotifyAchievements => 'Logros';

  @override
  String get boNotifyAchievementsDesc => 'Cuando desbloqueas un logro nuevo.';

  @override
  String get achievementsTitle => 'Logros';

  @override
  String achievementsEarnedSummary(int earned, int total) {
    return '$earned de $total conseguidos';
  }

  @override
  String get achievementsFilterAll => 'Todos';

  @override
  String get achievementsFilterEarned => 'Conseguidos';

  @override
  String get achievementsFilterInProgress => 'En curso';

  @override
  String get achievementsFilterLocked => 'Bloqueados';

  @override
  String get achievementsCategoryReading => 'Lectura';

  @override
  String get achievementsCategoryLibrary => 'Biblioteca';

  @override
  String get achievementsCategoryExploration => 'Exploración';

  @override
  String get achievementsCategoryDedication => 'Dedicación';

  @override
  String get achievementsCategoryDevices => 'Dispositivos';

  @override
  String get achievementsRarityCommon => 'Común';

  @override
  String get achievementsRarityRare => 'Raro';

  @override
  String get achievementsRarityEpic => 'Épico';

  @override
  String get achievementsRarityLegendary => 'Legendario';

  @override
  String get achievementsLoadFailed => 'No se han podido cargar los logros';

  @override
  String get achievementsNoneMatch => 'Ningún logro coincide con este filtro';

  @override
  String get achievementsSecretName => 'Logro secreto';

  @override
  String get achievementsSecretHint => 'Sigue leyendo para descubrirlo.';

  @override
  String achievementsEarnedOn(String date) {
    return 'Conseguido el $date';
  }

  @override
  String achievementsWhileReading(String title) {
    return 'Leyendo $title';
  }

  @override
  String achievementsTierOf(int earned, int total) {
    return 'Nivel $earned de $total';
  }

  @override
  String get achievementsTiers => 'Niveles';

  @override
  String get achievementsAllTiers => 'Todos los niveles conseguidos';

  @override
  String achievementsProgress(String current, String threshold) {
    return '$current / $threshold';
  }

  @override
  String achievementsProgressBooks(String current, String threshold) {
    return '$current / $threshold libros';
  }

  @override
  String achievementsProgressPages(String current, String threshold) {
    return '$current / $threshold páginas';
  }

  @override
  String achievementsProgressHours(String current, String threshold) {
    return '$current / $threshold horas';
  }

  @override
  String achievementsProgressAnnotations(String current, String threshold) {
    return '$current / $threshold subrayados y notas';
  }

  @override
  String achievementsProgressRatings(String current, String threshold) {
    return '$current / $threshold valoraciones';
  }

  @override
  String achievementsProgressGenres(String current, String threshold) {
    return '$current / $threshold géneros';
  }

  @override
  String achievementsProgressLanguages(String current, String threshold) {
    return '$current / $threshold idiomas';
  }

  @override
  String achievementsProgressDays(String current, String threshold) {
    return '$current / $threshold días';
  }

  @override
  String get achievementsHowToGetIt => 'Cómo conseguirlo';

  @override
  String achievementsHintReadingPace(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Has leído $count horas en los últimos $days días.',
      one: 'Has leído 1 hora en los últimos $days días.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Unos $count días a este ritmo.',
      one: 'Alrededor de 1 día a este ritmo.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Unas $count semanas a este ritmo.',
      one: 'Alrededor de 1 semana a este ritmo.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Unos $count meses a este ritmo.',
      one: 'Alrededor de 1 mes a este ritmo.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintDecadeUnread(int count, String decade) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros de los años $decade te esperan en tus estanterías.',
      one: '1 libro de los años $decade te espera en tus estanterías.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintCenturyUnread(int count, String century) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count libros de los años $century te esperan en tus estanterías.',
      one: '1 libro de los años $century te espera en tus estanterías.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintStalled(String title, String percent, String date) {
    return 'Llevas un $percent de $title, empezado el $date.';
  }

  @override
  String achievementsHintStalledNoProgress(String title, String date) {
    return 'Empezaste $title el $date.';
  }

  @override
  String get achievementsHintUntitledBook => 'Un libro en curso';

  @override
  String achievementsHintNearlyFinished(int count, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros en curso superan el $percent.',
      one: '1 libro en curso supera el $percent.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintUnrated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros que terminaste aún no tienen valoración.',
      one: '1 libro que terminaste aún no tiene valoración.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintShortBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count libros de menos de $pages páginas te esperan en tus estanterías.',
      one: '1 libro de menos de $pages páginas te espera en tus estanterías.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAlreadyStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ya están en curso.',
      one: '1 ya está en curso.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintLongBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count libros de $pages páginas o más te esperan en tus estanterías.',
      one: '1 libro de $pages páginas o más te espera en tus estanterías.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintOldBooks(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count libros publicados antes de $year te esperan en tus estanterías.',
      one: '1 libro publicado antes de $year te espera en tus estanterías.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAuthorUnread(String author, int finished, int count) {
    return '$author: $finished terminados, $count más en tus estanterías.';
  }

  @override
  String achievementsHintLanguageUnread(int count, String language) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros en $language te esperan en tus estanterías.',
      one: '1 libro en $language te espera en tus estanterías.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsRead(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Has leído en $count meses de $year hasta ahora.',
      one: 'Has leído en 1 mes de $year hasta ahora.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsLeft(int count, String months) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $months.',
      one: 'Falta $months.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintNoLongBook(String pages) {
    return 'Ningún libro de tus estanterías tiene aún $pages páginas o más.';
  }

  @override
  String achievementsHintNothingBefore(String year) {
    return 'Nada de tus estanterías se publicó antes de $year.';
  }

  @override
  String achievementsHintTooFewDecades(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tus estanterías solo abarcan $count décadas por ahora.',
      one: 'Tus estanterías solo abarcan 1 década por ahora.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintTooFewCenturies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tus estanterías solo abarcan $count siglos por ahora.',
      one: 'Tus estanterías solo abarcan 1 siglo por ahora.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMissedMonth(String month, String year) {
    return 'No leíste en $month, así que $year ya no es posible. La cuenta vuelve a empezar en enero.';
  }

  @override
  String get achievementsSwitch => 'Logros';

  @override
  String get achievementsSwitchSubtitle =>
      'Registra logros en BookOrbit. Si lo desactivas, se ocultan aquí y en la web.';

  @override
  String get achievementsTurnedOn => 'Logros activados';

  @override
  String get achievementsTurnedOff => 'Logros desactivados';

  @override
  String get achievementsSwitchFailed =>
      'No se han podido cambiar los logros en BookOrbit';

  @override
  String get boLibraryVisibilityTitle => 'Visibilidad de bibliotecas';

  @override
  String get boLibraryVisibilityIntro =>
      'Oculta una biblioteca en cualquiera de estos sitios. Sigue en la lista de bibliotecas, en la búsqueda y en su página. Se guarda en tu cuenta, así que la web también lo aplica.';

  @override
  String get boLibraryVisibilityShelves => 'Estanterías';

  @override
  String get boLibraryVisibilityShelvesDesc =>
      'Seguir leyendo, Continuar escuchando, Siguiente en la serie y Descubrir algo nuevo.';

  @override
  String get boLibraryVisibilitySeries => 'Series';

  @override
  String get boLibraryVisibilitySeriesDesc =>
      'La página Series. Una serie repartida entre bibliotecas conserva los libros de las que sigan visibles.';

  @override
  String get boLibraryVisibilityStats => 'Estadísticas';

  @override
  String get boLibraryVisibilityStatsDesc =>
      'Estadísticas, historial de lectura y Resumen del año. La lectura se sigue registrando, así que al volver a mostrarla regresan sus cifras.';

  @override
  String get boLibraryVisibilitySaveFailed =>
      'No se ha podido guardar la visibilidad';

  @override
  String get readAlongPaused => 'En pausa';

  @override
  String get readAlongPausedHint => 'Conserva la posición y sigue al reanudar.';

  @override
  String get readAlongPause => 'Pausar';

  @override
  String get readAlongResume => 'Reanudar';

  @override
  String boQuickMatchStillRunning(int count) {
    return 'El servidor sigue buscando coincidencias ($count)';
  }

  @override
  String get boQuickMatchBusy =>
      'El servidor ya tiene demasiadas búsquedas en espera. Inténtalo cuando terminen algunas.';

  @override
  String get boNotifyStoryGuides => 'Guías de la historia';

  @override
  String get boNotifyStoryGuidesDesc =>
      'Cuando una guía que empezaste a crear está lista o falla.';

  @override
  String get boNotifyBulkActions => 'Acciones masivas';

  @override
  String get boNotifyBulkActionsDesc =>
      'Cuando una acción masiva tuya termina tras salir de ella, se detiene o la corta un reinicio.';

  @override
  String get boNotifyReadAlong => 'Versiones para leer a la vez';

  @override
  String get boNotifyReadAlongDesc =>
      'Cuando una versión para leer a la vez tuya está lista, requiere revisión o falla.';

  @override
  String get readAlongCreate => 'Crear versión para leer a la vez';

  @override
  String get readAlongLoadFailed =>
      'No se ha podido comprobar si se puede crear una versión para leer a la vez de este libro.';

  @override
  String get readAlongCheckAgain => 'Comprobar de nuevo';

  @override
  String get readAlongWhyWorkerOffline =>
      'El worker de Leer a la vez de BookOrbit está sin conexión.';

  @override
  String get readAlongWhyWorkerOutdated =>
      'Hay que actualizar el worker de Leer a la vez de BookOrbit para este servidor.';

  @override
  String get readAlongWhyFilesMissing =>
      'Restaura los archivos que faltan para crear una versión para leer a la vez.';

  @override
  String get readAlongWhyNoEpub =>
      'Añade un EPUB normal a este libro para crear una versión para leer a la vez.';

  @override
  String get readAlongWhyNoEpubHasOne =>
      'Este libro ya tiene versión para leer a la vez y no hay un EPUB normal para crear otra.';

  @override
  String get readAlongWhyTooManyTracks =>
      'Este audiolibro tiene demasiados archivos para crear una versión para leer a la vez.';

  @override
  String get readAlongWhyEpubNotAllowed =>
      'Esta biblioteca no admite EPUB, así que no se puede añadir una versión para leer a la vez.';

  @override
  String get readAlongWhyNotMounted =>
      'El worker de Leer a la vez de BookOrbit no accede a la carpeta de esta biblioteca.';

  @override
  String get readAlongWhyReadOnly =>
      'Esta biblioteca es de solo lectura y BookOrbit no puede añadirle una versión para leer a la vez.';

  @override
  String get readAlongWhyRunning =>
      'Ya se está creando una versión para leer a la vez para este libro.';

  @override
  String get readAlongWhyUnknown =>
      'Ahora mismo no se puede crear una versión para leer a la vez para este libro.';

  @override
  String get readAlongSheetTitle => 'Crear versión para leer a la vez';

  @override
  String get readAlongSheetIntro =>
      'BookOrbit ajusta la narración al texto del ebook y añade un EPUB que se resalta al ritmo del audio.';

  @override
  String get readAlongEbook => 'Ebook';

  @override
  String get readAlongEbookHint =>
      'Elige el EPUB normal que corresponde a la narración.';

  @override
  String get readAlongAudio => 'Audiolibro';

  @override
  String readAlongTracks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String readAlongExistingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Este libro ya tiene $count versiones para leer a la vez',
      one: 'Este libro ya tiene una versión para leer a la vez',
    );
    return '$_temp0';
  }

  @override
  String readAlongReplace(String name) {
    return 'Sustituir $name';
  }

  @override
  String readAlongKeepBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Conservar todas',
      one: 'Conservar ambas',
    );
    return '$_temp0';
  }

  @override
  String get readAlongKeepHint => 'La nueva se añade como otro archivo.';

  @override
  String get readAlongReplaceHint =>
      'El archivo antiguo solo se sustituye cuando el nuevo pasa las comprobaciones, y se conservan las posiciones de lectura.';

  @override
  String get readAlongReplaceNotAllowed =>
      'Para sustituirla necesitas permiso para borrar libros, así que la nueva se añade como otro archivo.';

  @override
  String get readAlongMadeByBookOrbit => 'Creada por BookOrbit';

  @override
  String get readAlongImported => 'Importada';

  @override
  String get readAlongLanguage => 'Idioma de la narración';

  @override
  String get readAlongPickLanguage => 'Elige un idioma';

  @override
  String readAlongLanguageUnsupported(String language) {
    return 'El modelo de voz no conoce el idioma de este libro ($language).';
  }

  @override
  String get readAlongLanguageFromBook => 'Según los datos del libro.';

  @override
  String get readAlongLanguageIsDefault => 'Tu idioma predeterminado.';

  @override
  String get readAlongLanguageSaved => 'Guardado como idioma predeterminado.';

  @override
  String get readAlongSetDefault => 'Usar como predeterminado';

  @override
  String get readAlongDefaultFailed =>
      'No se ha podido guardar tu idioma predeterminado.';

  @override
  String get readAlongHighlighting => 'Resaltado';

  @override
  String get readAlongSentence => 'Frase';

  @override
  String get readAlongSentenceHint =>
      'Resalta una frase cada vez. Recomendado.';

  @override
  String get readAlongWord => 'Palabra';

  @override
  String get readAlongWordHint =>
      'Resalta cada palabra. Tarda más y genera un archivo mayor. Aún experimental.';

  @override
  String readAlongEstimatedSize(String size) {
    return 'Tamaño estimado: $size';
  }

  @override
  String get readAlongBackgroundNote =>
      'Se ejecuta en el servidor, así que puedes cerrar esto. Los audiolibros largos pueden tardar horas y la primera vez con un idioma se descarga su modelo de voz.';

  @override
  String readAlongLowDisk(String needed, String free) {
    return 'Poco espacio: hacen falta unos $needed de trabajo en el worker, que tiene $free libres.';
  }

  @override
  String get readAlongStart => 'Empezar';

  @override
  String get readAlongStartFailed =>
      'No se ha podido iniciar la versión para leer a la vez. Inténtalo de nuevo.';

  @override
  String get readAlongStartInvalid =>
      'Algunos archivos elegidos ya no están en este libro. Revísalos e inténtalo de nuevo.';

  @override
  String get readAlongStartOffline =>
      'El worker de Leer a la vez de BookOrbit está sin conexión. Inténtalo más tarde.';

  @override
  String get readAlongNotAllowed => 'No tienes permiso para hacer eso.';

  @override
  String get readAlongGone => 'Esta tarea de Leer a la vez ya no existe.';

  @override
  String get readAlongMovedOn =>
      'La tarea ya había avanzado. Ahora se muestra su estado.';

  @override
  String get readAlongActionFailed =>
      'No se ha completado. Inténtalo de nuevo.';

  @override
  String readAlongStartedBy(String name) {
    return 'Iniciada por $name';
  }

  @override
  String get readAlongStartedByOther => 'Iniciada por otro usuario';

  @override
  String get readAlongWaiting => 'Esperando para empezar';

  @override
  String get readAlongNextInLine => 'Siguiente en la cola';

  @override
  String readAlongJobsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas por delante',
      one: '1 tarea por delante',
    );
    return '$_temp0';
  }

  @override
  String get readAlongStopping => 'Deteniendo';

  @override
  String get readAlongStoppingHint =>
      'Terminará el paso actual y se detendrá. No se añadirá nada a este libro.';

  @override
  String get readAlongStagePreparingAudio => 'Preparando el audio';

  @override
  String get readAlongStageDownloadingModel => 'Descargando el modelo de voz';

  @override
  String get readAlongStageListening => 'Escuchando la narración';

  @override
  String get readAlongStageMarkingUp => 'Marcando el texto del ebook';

  @override
  String get readAlongStageAligning => 'Ajustando el texto a la narración';

  @override
  String get readAlongStageChecking => 'Comprobando el resultado';

  @override
  String get readAlongStagePublishing =>
      'Añadiendo la versión para leer a la vez al libro';

  @override
  String get readAlongStageWorking => 'Procesando';

  @override
  String readAlongFileOf(int current, int total) {
    return 'Archivo $current de $total';
  }

  @override
  String readAlongTrackOf(int current, int total) {
    return 'Pista $current de $total';
  }

  @override
  String readAlongChapterOf(int current, int total) {
    return 'Capítulo $current de $total';
  }

  @override
  String readAlongStepOf(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get readAlongFirstRun => 'Primera vez con este idioma';

  @override
  String get readAlongJustStarted => 'Recién iniciada';

  @override
  String readAlongRunningFor(String duration) {
    return 'En marcha desde hace $duration';
  }

  @override
  String get readAlongStepAudio => 'Audio';

  @override
  String get readAlongStepSpeech => 'Voz';

  @override
  String get readAlongStepText => 'Texto';

  @override
  String get readAlongStepAlign => 'Ajuste';

  @override
  String get readAlongStepCheck => 'Revisión';

  @override
  String get readAlongStepAdd => 'Añadir';

  @override
  String get readAlongReviewTitle => 'Lista para revisar';

  @override
  String readAlongReviewMatched(String percent) {
    return 'El $percent del texto coincide con la narración. Revísalo antes de añadirlo al libro.';
  }

  @override
  String get readAlongReviewPlain => 'Revísala antes de añadirla al libro.';

  @override
  String get readAlongReviewWeb =>
      'Para excluir capítulos y volver a ajustar, abre este libro en BookOrbit desde la web.';

  @override
  String readAlongReviewExpires(String date) {
    return 'Se descartará automáticamente el $date si no la revisas.';
  }

  @override
  String get readAlongAddAnyway => 'Añadir igualmente';

  @override
  String get readAlongDiscard => 'Descartar';

  @override
  String get readAlongDiscardPrompt =>
      '¿Descartar esta versión para leer a la vez?';

  @override
  String get readAlongKeepIt => 'Conservar';

  @override
  String get readAlongReady => 'Versión para leer a la vez lista';

  @override
  String get readAlongReadyWarnings =>
      'Versión para leer a la vez lista, con avisos';

  @override
  String get readAlongAdded => 'Añadida a este libro como un EPUB nuevo.';

  @override
  String get readAlongReplaced =>
      'Se ha sustituido la anterior. Se conservan las posiciones de lectura.';

  @override
  String readAlongMatchedSentences(String matched, String total) {
    return '$matched de $total frases coinciden con la narración';
  }

  @override
  String readAlongAudioUsed(String percent) {
    return '$percent del audio usado';
  }

  @override
  String readAlongOutside(String chapters) {
    return 'No están en la narración y quedan sin audio: $chapters.';
  }

  @override
  String readAlongOutsideMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos más',
      one: '1 capítulo más',
    );
    return '$_temp0';
  }

  @override
  String get readAlongWarnUnaligned =>
      'No se ha podido ajustar una o varias pistas de audio.';

  @override
  String get readAlongWarnUnmatched =>
      'Una parte considerable del texto no coincide con la narración.';

  @override
  String get readAlongWarnInterpolated =>
      'Parte de los tiempos se han estimado entre coincidencias fiables.';

  @override
  String get readAlongWarnDropped =>
      'Parte del texto del ebook ha quedado sin resaltado.';

  @override
  String get readAlongFailed => 'Ha fallado la versión para leer a la vez';

  @override
  String get readAlongCancelled => 'Versión para leer a la vez cancelada';

  @override
  String get readAlongDiscarded => 'Versión para leer a la vez descartada';

  @override
  String get readAlongNothingAdded => 'No se ha añadido nada a este libro.';

  @override
  String get readAlongExpired =>
      'No se revisó en 14 días, así que no se ha añadido nada a este libro.';

  @override
  String readAlongRetryUntil(String date) {
    return 'Hasta el $date, al reintentar se sigue desde el último paso completado.';
  }

  @override
  String get readAlongStartOver => 'Empezar de cero';

  @override
  String get readAlongCancel => 'Cancelar creación';

  @override
  String get readAlongCancelPrompt =>
      '¿Cancelar esta versión para leer a la vez?';

  @override
  String get readAlongKeepRunning => 'Seguir';

  @override
  String get readAlongErrorWorkerOffline =>
      'BookOrbit no ha podido contactar con su worker de Leer a la vez.';

  @override
  String get readAlongErrorWorkerCrashed =>
      'El worker de Leer a la vez se ha detenido inesperadamente.';

  @override
  String get readAlongErrorSourceMissing => 'Un archivo elegido ya no está.';

  @override
  String get readAlongErrorSourceChanged =>
      'Un archivo elegido cambió tras iniciar la tarea.';

  @override
  String get readAlongErrorInvalidSource =>
      'No se ha podido leer el EPUB o el audiolibro.';

  @override
  String get readAlongErrorLanguage =>
      'El modelo de voz no conoce el idioma elegido.';

  @override
  String get readAlongErrorStorage =>
      'No hay espacio libre suficiente en el worker para terminar.';

  @override
  String get readAlongErrorAudio => 'No se ha podido preparar el audiolibro.';

  @override
  String get readAlongErrorModel =>
      'No se ha podido descargar el modelo de voz.';

  @override
  String get readAlongErrorListening =>
      'El reconocimiento de voz ha fallado al escuchar la narración.';

  @override
  String get readAlongErrorMarkup =>
      'No se ha podido preparar el texto del ebook.';

  @override
  String get readAlongErrorAlignment =>
      'No se ha podido ajustar el texto a la narración.';

  @override
  String get readAlongErrorOutput =>
      'El nuevo EPUB no ha pasado las comprobaciones.';

  @override
  String get readAlongErrorPublish =>
      'No se ha podido añadir el nuevo EPUB a este libro.';

  @override
  String get readAlongErrorDiscarded => 'Se descartó en la revisión.';

  @override
  String get readAlongErrorCancelled => 'Se canceló.';

  @override
  String get readAlongErrorUnknown =>
      'Algo ha fallado al crear la versión para leer a la vez.';

  @override
  String get fileInfoNoAudiobook => 'Aún sin audiolibro';

  @override
  String get fileInfoNoEbook => 'Aún sin ebook';

  @override
  String get fileInfoRequestedBySomeone => 'Pedido por otra persona';

  @override
  String get fileInfoOwnedSeparately => 'En tu biblioteca como libro aparte';

  @override
  String get fileInfoCopyPath => 'Copiar ruta';

  @override
  String get fileInfoSave => 'Guardar una copia';

  @override
  String get fileInfoSaveFailed => 'No se ha podido guardar el archivo';

  @override
  String get fileInfoDeleteTitle => '¿Borrar archivo?';

  @override
  String fileInfoDeletePrompt(String name) {
    return '«$name» se borrará del servidor. No se puede deshacer.';
  }

  @override
  String get fileInfoDeleteLast =>
      'Es el último archivo de audio o ebook, así que el libro aparecerá como desaparecido.';

  @override
  String get fileInfoDeleteNotAllowed =>
      'No tienes permiso para borrar archivos';

  @override
  String get chapterSourceEmbedded => 'Leídos de los archivos de audio';

  @override
  String get chapterSourceTracks =>
      'Un capítulo por archivo de audio, sin guardar';

  @override
  String get chapterSourceProvider => 'De los metadatos obtenidos';

  @override
  String get chapterSourceMigration => 'Importados de Audiobookshelf';

  @override
  String get chapterSourceManual => 'Editados en BookOrbit';

  @override
  String chapterSourceManualBy(String name) {
    return 'Editados por $name';
  }

  @override
  String get chapterSourceNone => 'Aún no hay capítulos';

  @override
  String get chapterProtected => 'Protegidos de reescaneos';

  @override
  String get chapterNotProtected => 'Un reescaneo puede sustituirlos';

  @override
  String get chapterProtectOnSave => 'Proteger de reescaneos';

  @override
  String get chapterGetFrom => 'Obtener capítulos de';

  @override
  String get chapterFromFiles => 'Los archivos de audio';

  @override
  String get chapterFromEbookToc => 'El índice del ebook';

  @override
  String get chapterFromReadAlong => 'La versión para leer a la vez';

  @override
  String get chapterFromHistory => 'Versiones anteriores';

  @override
  String get chapterHistoryTitle => 'Versiones anteriores';

  @override
  String get chapterHistoryEmpty => 'Las versiones guardadas aparecen aquí.';

  @override
  String chapterHistoryBy(String source, String name) {
    return '$source por $name';
  }

  @override
  String get chapterReadingFiles => 'Leyendo los archivos de audio...';

  @override
  String get chapterRevertToFiles => 'Volver a los archivos';

  @override
  String get chapterRevertTitle => '¿Volver a los capítulos de los archivos?';

  @override
  String get chapterRevertMessage =>
      'BookOrbit vuelve a leer los capítulos de los archivos de audio y deja de protegerlos de reescaneos. Se pierden los cambios sin guardar. La lista actual queda en las versiones anteriores.';

  @override
  String get chapterReverted =>
      'Capítulos restaurados desde los archivos de audio';

  @override
  String get chapterWriteFiles => 'Escribir en archivos';

  @override
  String get chapterWriteTitle =>
      '¿Escribir los capítulos en los archivos de audio?';

  @override
  String chapterWriteMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se reescribirán los $count archivos de audio del libro con estos capítulos.',
      one: 'Se reescribirá el archivo de audio del libro con estos capítulos.',
    );
    return '$_temp0 El audio se copia sin cambios. Los teléfonos que ya descargaron el libro conservan su copia hasta que se vuelva a descargar.';
  }

  @override
  String get chapterWriteConfirm => 'Escribir';

  @override
  String get chapterWriting =>
      'Escribiendo los capítulos en los archivos de audio...';

  @override
  String chapterWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Capítulos escritos en los $count archivos de audio',
      one: 'Capítulos escritos en el archivo de audio',
    );
    return '$_temp0';
  }

  @override
  String chapterWrittenPartly(int written, int total) {
    return 'Capítulos escritos en $written de $total archivos. El resto no se ha modificado.';
  }

  @override
  String get chapterStaleTitle => 'Estos capítulos han cambiado';

  @override
  String get chapterStaleMessage =>
      'Alguien ha guardado estos capítulos después de que los abrieras. Recarga para ver su versión. Tus cambios se mantienen hasta entonces.';

  @override
  String get chapterReload => 'Recargar';

  @override
  String get chapterKeepEditing => 'Seguir editando';

  @override
  String get matchExplicitYes => 'Marcado como explícito';

  @override
  String get matchExplicitNo => 'No explícito';

  @override
  String get matchAbridgedYes => 'Abreviado';

  @override
  String get matchAbridgedNo => 'Íntegro';

  @override
  String boQuickMatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'estos $count libros',
      one: 'este libro',
    );
    return 'BookOrbit busca $_temp0 y rellena lo que encuentra, según sus ajustes de metadatos.';
  }

  @override
  String get boQuickMatchIgnoreCache => 'Volver a consultar todas las fuentes';

  @override
  String get boQuickMatchIgnoreCacheHint =>
      'Ignora las respuestas guardadas. Es más lento y gasta más del límite de peticiones de cada fuente.';

  @override
  String boAdminServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servidores de correo',
      one: '1 servidor de correo',
      zero: 'Ninguno aún',
    );
    return '$_temp0';
  }

  @override
  String get boEmailTitle => 'Enviar por correo';

  @override
  String get boEmailSubtitle =>
      'Dispositivos, servidores de correo y plantillas para enviar libros';

  @override
  String get boEmailTabDevices => 'Dispositivos';

  @override
  String get boEmailTabServers => 'Servidores';

  @override
  String get boEmailTabTemplates => 'Plantillas';

  @override
  String get boEmailTabHistory => 'Historial';

  @override
  String get boEmailName => 'Nombre';

  @override
  String boEmailDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get boEmailMakeDefault => 'Hacer predeterminado';

  @override
  String get boEmailBadgeDefault => 'Predeterminado';

  @override
  String get boEmailBadgeShared => 'Compartido';

  @override
  String get boEmailBadgeSystem => 'Restablecer contraseñas';

  @override
  String get boEmailBadgeBuiltIn => 'Integrada';

  @override
  String get boEmailDevicesEmpty =>
      'Aún no hay dispositivos. Añade el correo de tu lector electrónico para enviarle libros.';

  @override
  String get boEmailAddDevice => 'Añadir dispositivo';

  @override
  String get boEmailNewDevice => 'Nuevo dispositivo';

  @override
  String get boEmailDeviceNameHint => 'Mi Kindle';

  @override
  String get boEmailDeviceAddress => 'Dirección de correo';

  @override
  String get boEmailDeviceType => 'Dispositivo';

  @override
  String get boEmailDeviceNone => 'Persona o buzón';

  @override
  String get boEmailDeviceKindle => 'Kindle';

  @override
  String get boEmailDeviceKobo => 'Kobo';

  @override
  String get boEmailDeviceOther => 'Otro lector electrónico';

  @override
  String get boEmailKindleHint =>
      'A Kindle se le envía el asunto \"convert\" y solo admite EPUB y PDF por correo.';

  @override
  String boEmailKindleApprove(String address) {
    return 'Kindle descarta el correo de direcciones desconocidas. En los ajustes de documentos personales de Amazon, añade $address a la lista aprobada.';
  }

  @override
  String get boEmailKindleApproveNoServer =>
      'Añade primero un servidor de correo para ver la dirección que Kindle debe aprobar.';

  @override
  String get boEmailFormat => 'Formato';

  @override
  String get boEmailFormatPrimary => 'Archivo principal del libro';

  @override
  String get boEmailFormatHint =>
      'Si un libro no tiene este formato, se envía su archivo principal.';

  @override
  String get boEmailReadAlong => 'Libros para leer a la vez';

  @override
  String get boEmailReadAlongAuto => 'Automático';

  @override
  String get boEmailReadAlongAutoHint =>
      'Solo texto si se puede crear esa copia; si no, el original.';

  @override
  String get boEmailReadAlongText => 'Solo texto';

  @override
  String get boEmailReadAlongTextHint =>
      'Sin narración. Ocupa poco para el correo.';

  @override
  String get boEmailReadAlongOriginal => 'Con narración';

  @override
  String get boEmailReadAlongOriginalHint =>
      'Conserva la narración. Suele pesar 100 MB o más, por encima del límite de la mayoría de servidores.';

  @override
  String get boEmailTemplate => 'Plantilla';

  @override
  String get boEmailTemplateYourDefault => 'Tu predeterminada';

  @override
  String get boEmailTemplateKindleHint =>
      'Kindle nunca muestra el mensaje, así que no usa plantilla.';

  @override
  String get boEmailDefaultDevice => 'Dispositivo predeterminado';

  @override
  String get boEmailDefaultDeviceHint => 'Aparece elegido al enviar un libro.';

  @override
  String get boEmailSendTest => 'Enviar correo de prueba';

  @override
  String get boEmailTestSubject => 'Correo de prueba de Karbook';

  @override
  String boEmailTestBody(String name) {
    return 'Esto es una prueba de Karbook. Si puedes leerlo, los libros enviados a $name también llegarán aquí.';
  }

  @override
  String boEmailTestSent(String name) {
    return 'Correo de prueba enviado a $name';
  }

  @override
  String boEmailTestFailed(String error) {
    return 'El correo de prueba no se ha enviado: $error';
  }

  @override
  String get boEmailDeleteDevice => 'Borrar dispositivo';

  @override
  String get boEmailDeleteDeviceBody => 'Su historial de envíos se conserva.';

  @override
  String get boEmailDeviceRequired => 'Introduce un nombre y un correo';

  @override
  String get boEmailLastSendFailed => 'El último envío falló';

  @override
  String get boEmailGroups => 'Grupos';

  @override
  String get boEmailGroupsHint => 'Envía a varios dispositivos a la vez.';

  @override
  String get boEmailNewGroup => 'Nuevo grupo';

  @override
  String get boEmailGroupNameHint => 'Club de lectura';

  @override
  String get boEmailGroupMembers => 'Dispositivos del grupo';

  @override
  String get boEmailGroupMembersEmpty => 'Añade antes un dispositivo.';

  @override
  String boEmailGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos',
      one: '1 dispositivo',
      zero: 'Sin dispositivos',
    );
    return '$_temp0';
  }

  @override
  String get boEmailDeleteGroup => 'Borrar grupo';

  @override
  String get boEmailDeleteGroupBody => 'Sus dispositivos se conservan.';

  @override
  String get boEmailGroupRequired => 'Introduce un nombre de grupo';

  @override
  String get boEmailServersEmptyManage =>
      'Aún no hay servidores de correo. Añade uno para empezar a enviar libros.';

  @override
  String get boEmailServersEmpty =>
      'Aún no hay servidores de correo. Pide a un admin que añada uno.';

  @override
  String get boEmailAddServer => 'Añadir servidor de correo';

  @override
  String get boEmailNewServer => 'Nuevo servidor de correo';

  @override
  String get boEmailServerPresetOther => 'Otro';

  @override
  String get boEmailServerPresetHint =>
      'Un ajuste predefinido rellena host, puerto y seguridad. Puedes cambiarlos.';

  @override
  String get boEmailServerHost => 'Host';

  @override
  String get boEmailServerPort => 'Puerto';

  @override
  String get boEmailServerSecurity => 'Seguridad';

  @override
  String get boEmailServerSecurityNone => 'Ninguna';

  @override
  String get boEmailServerSecurityHint =>
      'STARTTLS en el puerto 587, SSL/TLS en el 465.';

  @override
  String get boEmailServerNeedsPassword => 'Inicia sesión con contraseña';

  @override
  String get boEmailServerUsername => 'Nombre de usuario';

  @override
  String get boEmailServerPassword => 'Contraseña';

  @override
  String get boEmailServerAppPassword => 'Contraseña de aplicación';

  @override
  String get boEmailServerPasswordKeep => 'Guardada. Escribe para cambiarla';

  @override
  String get boEmailServerAppPasswordHint =>
      'Gmail e iCloud requieren una contraseña de aplicación, no la de tu cuenta.';

  @override
  String get boEmailServerFromName => 'Nombre del remitente';

  @override
  String get boEmailServerFromAddress => 'Dirección del remitente';

  @override
  String get boEmailServerFromAddressHint =>
      'Quien tenga un Kindle debe aprobar esta dirección.';

  @override
  String get boEmailServerShare => 'Compartir con todos';

  @override
  String get boEmailServerShareHint =>
      'Otras personas pueden enviar libros con este servidor sin ver la contraseña.';

  @override
  String get boEmailServerSystem =>
      'Enviar restablecimientos y enlaces de acceso';

  @override
  String get boEmailServerSystemHint =>
      'El servidor que BookOrbit usa para su propio correo.';

  @override
  String get boEmailServerVerifyTls => 'Verificar el certificado del servidor';

  @override
  String get boEmailServerVerifyTlsHint =>
      'Desactívalo solo para un servidor de tu red con certificado autofirmado.';

  @override
  String get boEmailServerTest => 'Probar conexión';

  @override
  String get boEmailServerTestSaveFirst => 'Guarda antes de probar';

  @override
  String get boEmailServerTestOk => 'Conectado';

  @override
  String boEmailServerTestFailed(String error) {
    return 'No se puede conectar: $error';
  }

  @override
  String get boEmailServerDelete => 'Borrar servidor de correo';

  @override
  String get boEmailServerDeleteBody =>
      'Las personas con las que se comparte dejarán de tenerlo.';

  @override
  String get boEmailServerSystemFirst =>
      'Desactiva el restablecimiento de contraseñas en este servidor antes de borrarlo.';

  @override
  String get boEmailServerRequired => 'Introduce un nombre y un host';

  @override
  String get boEmailServerNotYours =>
      'Este servidor lo añadió otra persona. Solo ella puede cambiarlo.';

  @override
  String get boEmailTemplatesEmpty => 'Aún no hay plantillas.';

  @override
  String get boEmailNewTemplate => 'Nueva plantilla';

  @override
  String get boEmailTemplateSubject => 'Asunto';

  @override
  String get boEmailTemplateMessage => 'Mensaje';

  @override
  String get boEmailTemplateInsert => 'Insertar';

  @override
  String get boEmailTemplateInsertHint =>
      'Se inserta donde está el cursor. Los datos que un libro no tenga quedan en blanco.';

  @override
  String get boEmailVarBook => 'Libro';

  @override
  String get boEmailVarFile => 'Archivo';

  @override
  String get boEmailVarOther => 'Otros';

  @override
  String get boEmailTemplatePreview => 'Vista previa';

  @override
  String get boEmailTemplatePreviewNone =>
      'Envía un libro una vez para previsualizar una plantilla con él.';

  @override
  String boEmailTemplateAttached(String name) {
    return 'Adjunto: $name';
  }

  @override
  String get boEmailTemplateBuiltIn =>
      'Integrada. Solo un admin puede cambiarla.';

  @override
  String get boEmailTemplateKindleNote =>
      'Kindle nunca muestra plantillas. Siempre recibe el asunto \"convert\".';

  @override
  String get boEmailTemplateDelete => 'Borrar plantilla';

  @override
  String get boEmailTemplateDeleteBody =>
      'Los dispositivos que la usan vuelven a tu plantilla predeterminada.';

  @override
  String get boEmailTemplateRequired => 'Introduce un nombre y un asunto';

  @override
  String get boEmailHistoryEmpty => 'Aún no se ha enviado nada.';

  @override
  String get boEmailHistoryAll => 'Todo';

  @override
  String get boEmailHistoryEveryone => 'Todos';

  @override
  String get boEmailStatusSent => 'Enviado';

  @override
  String get boEmailStatusSending => 'Enviando';

  @override
  String boEmailStatusRetrying(int attempt) {
    return 'Reintentando ($attempt)';
  }

  @override
  String get boEmailStatusFailed => 'Fallido';

  @override
  String boEmailTo(String name) {
    return 'Para $name';
  }

  @override
  String get boEmailResend => 'Reenviar';

  @override
  String get boEmailResent => 'Reenviando';

  @override
  String get boEmailForget => 'Quitar del historial';

  @override
  String get boEmailLoadMore => 'Cargar más';

  @override
  String get boEmailUnknownBook => 'Libro borrado';

  @override
  String get boEmailSendNoServer =>
      'Este servidor aún no tiene servidor de correo.';

  @override
  String get boEmailSendAskAdmin => 'Pide a un admin que añada uno.';

  @override
  String get boEmailSendNoDevices =>
      'Añade un dispositivo al que enviar este libro.';

  @override
  String get boEmailSendOptions => 'Opciones';

  @override
  String get boEmailSendFormatEach => 'El de cada dispositivo';

  @override
  String get boEmailSendServer => 'Servidor de correo';

  @override
  String get boEmailSendButton => 'Enviar';

  @override
  String boEmailSendGets(String format, String size) {
    return 'Recibe $format · $size';
  }

  @override
  String boEmailSendMissing(String format, String got) {
    return 'Sin $format, recibe $got';
  }

  @override
  String boEmailSendKindleRejects(String format) {
    return 'Kindle no admite $format por correo';
  }

  @override
  String boEmailSendOverKindle(String size) {
    return '$size, supera el límite de 50 MB de Kindle';
  }

  @override
  String boEmailSendOverGmail(String size) {
    return '$size, supera el límite de 25 MB de Gmail';
  }

  @override
  String get boEmailSendTextOnly => 'Recibe el EPUB solo texto, sin narración';

  @override
  String boEmailSendNarrated(String size) {
    return 'Recibe la copia narrada · $size';
  }

  @override
  String boEmailSendHanding(String server) {
    return 'Enviando mediante $server';
  }

  @override
  String boEmailSendAccepted(String server) {
    return 'Enviado mediante $server';
  }

  @override
  String boEmailSendFailedLine(String error) {
    return 'No enviado: $error';
  }

  @override
  String get boEmailSendStillGoing =>
      'Aún enviando. Recibirás una notificación al terminar.';

  @override
  String get boEmailKindleOriginal =>
      'Un Kindle no admite la copia narrada. Ponlo en solo texto.';

  @override
  String get boEmailNoCopy => 'No se ha podido crear una copia sin narración.';

  @override
  String get boForgotLink => '¿Has olvidado la contraseña?';

  @override
  String get boForgotTitle => 'Restablece tu contraseña';

  @override
  String get boForgotBody =>
      'Introduce el correo de tu cuenta y el servidor te enviará un enlace para elegir una nueva contraseña.';

  @override
  String get boForgotSend => 'Enviar enlace';

  @override
  String get boForgotSent =>
      'Si ese correo pertenece a una cuenta, el enlace va de camino. Ábrelo para elegir una contraseña y entra aquí.';

  @override
  String get boForgotNotSetUp =>
      'Este servidor no está configurado para enviar correo. Pide un enlace de contraseña a quien lo administra.';

  @override
  String get boForgotTooMany =>
      'Demasiados intentos. Espera un rato y vuelve a probar.';

  @override
  String get boActivityTitle => 'Actividad de lectura';

  @override
  String get boActivityPrivate => 'Mantiene privada su actividad de lectura';

  @override
  String get boActivitySharesSummary =>
      'Comparte un resumen. Puede ver cuándo lo consultas.';

  @override
  String get boActivitySharesDetails =>
      'Comparte detalles, incluidos los libros. Puede ver cuándo los consultas.';

  @override
  String get boActivityNotice =>
      'Esta persona puede ver que has consultado esto.';

  @override
  String get boActivityNowPrivate =>
      'Esta persona ya no comparte su actividad de lectura.';

  @override
  String get boActivityLoadFailed =>
      'No se ha podido cargar la actividad de lectura.';

  @override
  String get boActivityEmpty => 'Sin lectura en este periodo';

  @override
  String get boActivityReadingTime => 'Tiempo de lectura';

  @override
  String get boActivitySessions => 'Sesiones';

  @override
  String get boActivityActiveDays => 'Días activos';

  @override
  String get boActivityStarted => 'Libros empezados';

  @override
  String get boActivityFinished => 'Libros terminados';

  @override
  String get boActivityTrend => 'Lectura diaria';

  @override
  String get boActivitySources => 'Leído en';

  @override
  String get boActivityFormats => 'Formatos';

  @override
  String get boActivityGenres => 'Géneros';

  @override
  String get boActivityTopBooks => 'Más leídos';

  @override
  String get boActivityRecentBooks => 'Leídos recientemente';

  @override
  String get boActivityTopAuthors => 'Autores principales';

  @override
  String get boActivityTopGenres => 'Géneros principales';

  @override
  String get boActivityTopSeries => 'Series principales';

  @override
  String get boActivityTopNarrators => 'Narradores principales';

  @override
  String get boActivityUntitled => 'Libro sin título';

  @override
  String get boActivitySourceWeb => 'Lector web';

  @override
  String get boActivitySourceIos => 'App de iOS';

  @override
  String get boActivitySourceWatch => 'Apple Watch';

  @override
  String get boActivitySourceAndroid => 'App de Android';

  @override
  String get boActivitySourceManual => 'Manual';

  @override
  String get boActivitySourceUnknown => 'Desconocido';

  @override
  String get boActivityGenreSciFi => 'Ciencia ficción';

  @override
  String get boActivityGenreFantasy => 'Fantasía';

  @override
  String get boActivityGenreMystery => 'Misterio y thriller';

  @override
  String get boActivityGenreRomance => 'Romántica';

  @override
  String get boActivityGenreHorror => 'Terror';

  @override
  String get boActivityGenreHistory => 'Historia y biografía';

  @override
  String get boActivityGenreScience => 'Ciencia y tecnología';

  @override
  String get boActivityGenreBusiness => 'Empresa y economía';

  @override
  String get boActivityGenreSelf => 'Desarrollo personal';

  @override
  String get boActivityGenreSociety => 'Sociedad y cultura';

  @override
  String get boActivityGenreChildren => 'Infantil y juvenil';

  @override
  String get boActivityGenreComics => 'Cómics y novela gráfica';

  @override
  String get boActivityGenrePoetry => 'Poesía';

  @override
  String get boActivityGenreOther => 'Otros';

  @override
  String boActivityDays(int count) {
    return '$count días';
  }

  @override
  String boActivityMinutes(int count) {
    return '$count min';
  }

  @override
  String boActivityHours(double count) {
    return '$count h';
  }

  @override
  String get loginBoKeyOrLink => 'Clave API o enlace mágico';

  @override
  String get loginBoKeyOrLinkDescription =>
      'Entra con una clave API de BookOrbit o un enlace mágico, o pega un enlace de contraseña para establecerla.';

  @override
  String get boPermLibraryMergeBooks => 'Combinar y vincular libros';

  @override
  String get boPermLibraryGenerateReadAloud =>
      'Generar libros con lectura en voz alta';

  @override
  String get boPermApiKeys => 'Crear claves API';

  @override
  String get boAdminApiKeysSubtitle =>
      'Permite claves en este servidor y limita su duración';

  @override
  String get boAccountApiKeysSubtitle => 'Claves que entran sin tu contraseña';

  @override
  String get boAccountKeySession => 'Sesión iniciada con una clave API';

  @override
  String get boAccountKeySessionSubtitle =>
      'Para cambiar contraseña o claves hay que entrar antes con contraseña';

  @override
  String get boAccountKeyReadOnly =>
      'Esta clave es de solo lectura, así que nada de lo que hagas se guarda en el servidor';

  @override
  String get boUserApiKeysSubtitle =>
      'Emite una clave para que esta persona entre en Karbook, o revoca las suyas';

  @override
  String get boApiKeysTitle => 'Claves API';

  @override
  String boApiKeysForUser(String name) {
    return 'Claves API de $name';
  }

  @override
  String get boApiKeysIntro =>
      'Una clave entra sin tu contraseña, para un script u otro Karbook. No puede hacer más que tú, y puedes limitarla más.';

  @override
  String boApiKeysIntroAdmin(String name) {
    return 'Una clave entra como $name sin su contraseña. No puede hacer más que esa persona y actúa en su nombre.';
  }

  @override
  String get boApiKeysDisabled =>
      'Las claves API están desactivadas en este servidor';

  @override
  String get boApiKeysNoPermission =>
      'Tu cuenta no puede crear claves API. Un administrador puede permitírtelo o emitirte una.';

  @override
  String boApiKeysLimit(int count) {
    return 'Cada persona puede tener como máximo $count claves activas. Revoca una para hacer sitio.';
  }

  @override
  String get boApiKeysEmpty => 'Aún no hay claves API';

  @override
  String get boApiKeyCreate => 'Nueva clave';

  @override
  String get boApiKeyIssue => 'Emitir clave';

  @override
  String boApiKeyIssueFor(String name) {
    return 'Emitir clave para $name';
  }

  @override
  String get boApiKeyCreateHint =>
      'La clave solo se muestra una vez, al crearla.';

  @override
  String get boApiKeyName => 'Nombre';

  @override
  String get boApiKeyNameHint => '¿Para qué es esta clave?';

  @override
  String get boApiKeyAccess => 'Acceso';

  @override
  String get boApiKeyAccessRead => 'Lectura';

  @override
  String get boApiKeyAccessWrite => 'Lectura y escritura';

  @override
  String get boApiKeyAccessReadHint =>
      'Puede consultar pero no cambiar nada. Con una clave de lectura, Karbook no puede guardar el progreso.';

  @override
  String get boApiKeyAccessWriteHint =>
      'Lo que necesita Karbook para guardar progreso, marcadores y ajustes.';

  @override
  String get boApiKeyExpires => 'Caducidad';

  @override
  String get boApiKeyExpiryNever => 'Nunca';

  @override
  String boApiKeyExpiryDays(int count) {
    return '$count días';
  }

  @override
  String boApiKeyExpiryCapped(int count) {
    return 'Este servidor limita las claves a $count días.';
  }

  @override
  String get boApiKeyAdmin => 'Acceso de administrador';

  @override
  String get boApiKeyAdminHint =>
      'La clave puede hacer todo lo que un administrador. No se puede limitar a bibliotecas.';

  @override
  String get boApiKeyPermissions => 'Permisos';

  @override
  String get boApiKeyPermissionsHint =>
      'Elige qué puede usar la clave. Sin ninguno, aún puede leer las bibliotecas y los datos personales.';

  @override
  String get boApiKeyAdminHasAll =>
      'Una clave de administrador tiene todos los permisos.';

  @override
  String get boApiKeyNoGrantable =>
      'La cuenta no tiene permisos que una clave pueda llevar.';

  @override
  String get boApiKeyLibraries => 'Bibliotecas';

  @override
  String get boApiKeyAllLibraries => 'Todas las bibliotecas';

  @override
  String get boApiKeyRename => 'Cambiar nombre';

  @override
  String get boApiKeyRegenerate => 'Regenerar';

  @override
  String get boApiKeyRegenerateTitle => '¿Regenerar esta clave?';

  @override
  String boApiKeyRegenerateBody(String name) {
    return '«$name» recibe un secreto nuevo y el anterior deja de funcionar al momento. Habrá que actualizar lo que lo use.';
  }

  @override
  String get boApiKeyRevoke => 'Revocar';

  @override
  String get boApiKeyRevokeTitle => '¿Revocar esta clave?';

  @override
  String boApiKeyRevokeBody(String name) {
    return '«$name» deja de funcionar al momento. Se cierran las sesiones iniciadas con ella.';
  }

  @override
  String get boApiKeyRevoked => 'Clave revocada';

  @override
  String get boApiKeyRevokeAll => 'Revocar todas';

  @override
  String get boApiKeyRevokeAllTitle => '¿Revocar todas las claves?';

  @override
  String boApiKeyRevokeAllBody(int count) {
    return '$count claves dejan de funcionar al momento. Se cierran las sesiones iniciadas con ellas.';
  }

  @override
  String boApiKeyRevokedCount(int count) {
    return '$count claves revocadas';
  }

  @override
  String boApiKeyRevokedOn(String date) {
    return 'Revocada el $date';
  }

  @override
  String boApiKeyExpiredOn(String date) {
    return 'Caducó el $date';
  }

  @override
  String boApiKeyExpiresSoon(String date) {
    return 'Caduca pronto, el $date';
  }

  @override
  String boApiKeyExpiresOn(String date) {
    return 'Caduca el $date';
  }

  @override
  String get boApiKeyNeverExpires => 'No caduca';

  @override
  String get boApiKeyNeverUsed => 'Nunca usada';

  @override
  String boApiKeyLastUsed(String date) {
    return 'Último uso: $date';
  }

  @override
  String boApiKeyLastUsedFrom(String date, String ip) {
    return 'Último uso: $date desde $ip';
  }

  @override
  String boApiKeyLibrariesOnly(String names) {
    return 'Solo $names';
  }

  @override
  String boApiKeyIssuedBy(String name) {
    return 'Emitida por $name';
  }

  @override
  String get boApiKeyAdminBadge => 'Admin';

  @override
  String get boApiKeyExpiringBadge => 'Por caducar';

  @override
  String get boApiKeyExpiredBadge => 'Caducada';

  @override
  String get boApiKeyRevokedBadge => 'Revocada';

  @override
  String get boApiKeyRevealHint =>
      'Cópiala ahora o envíala al otro dispositivo. No se vuelve a mostrar.';

  @override
  String get boApiKeyCopy => 'Copiar clave';

  @override
  String get boApiKeyCopied => 'Clave copiada';

  @override
  String get boApiKeySignInElsewhere => 'Entrar en otro dispositivo';

  @override
  String get boApiKeyRevealWarning =>
      'La clave solo se muestra esta vez. Si la pierdes, regénérala.';

  @override
  String boApiKeyShareDescription(String username) {
    return 'Abre este enlace o escanea el código QR en el otro dispositivo para entrar en Karbook como $username con esta clave.';
  }

  @override
  String boApiKeyShareWarning(String name) {
    return 'Cualquiera con este enlace puede usar la clave «$name» hasta que se revoque.';
  }

  @override
  String get boApiKeyErrorExpiryCap =>
      'Esa duración supera lo que permite este servidor';

  @override
  String get boApiKeyErrorOwner =>
      'Esta cuenta no puede tener claves ahora: está suspendida o no puede crearlas';

  @override
  String get boApiKeyErrorAdminLibraries =>
      'Una clave de administrador no se puede limitar a bibliotecas';

  @override
  String get boApiKeyErrorScope =>
      'La clave pide más de lo que tiene su propietario';

  @override
  String get boApiKeyErrorKeySession =>
      'No se pueden gestionar claves desde una sesión iniciada con una clave';

  @override
  String get boPasswordSessionTitle => 'Inicia sesión para continuar';

  @override
  String get boPasswordSessionBody =>
      'BookOrbit no permite hacer esto con una clave API. Inicia sesión una vez y Karbook lo recordará.';

  @override
  String get boPasswordSessionSignIn => 'Iniciar sesión';

  @override
  String boPasswordSessionWith(String provider) {
    return 'Iniciar sesión con $provider';
  }

  @override
  String get boPasswordSessionWrongPassword => 'Esa contraseña no es válida';

  @override
  String get boPasswordSessionOtherAccount => 'Esa es otra cuenta';

  @override
  String get boPasswordSessionFailed => 'No se ha podido iniciar sesión';

  @override
  String get boPasswordSessionNoMethods =>
      'Este servidor no tiene contraseña ni inicio de sesión único para entrar';

  @override
  String get boPasswordSessionUsed => 'Usando tu sesión con contraseña';

  @override
  String boPasswordSessionUsedWith(String provider) {
    return 'Usando tu sesión de $provider';
  }

  @override
  String get boPasswordSessionNeeded =>
      'Hace falta iniciar sesión con contraseña';

  @override
  String get coverNotSavedYet => 'Toca Guardar para usar esta portada';

  @override
  String get boApiKeySettingsSaved => 'Ajustes de claves API guardados';

  @override
  String get boApiKeySettingsIntro =>
      'Se aplican a todas las claves del servidor.';

  @override
  String get boApiKeySettingsEnabled => 'Permitir claves API';

  @override
  String get boApiKeySettingsEnabledHint =>
      'Desactivado, bloquea todas las claves sin revocarlas e impide crear otras';

  @override
  String get boApiKeySettingsMaxLifetime => 'Duración máxima';

  @override
  String get boApiKeySettingsMaxLifetimeHint =>
      'Las claves nuevas y regeneradas no pueden durar más. Las actuales conservan su caducidad.';

  @override
  String get boApiKeySettingsNoLimit => 'Sin límite';

  @override
  String get boApiKeySettingsCustom => 'Otra';

  @override
  String get boApiKeySettingsCustomDays => 'Días';

  @override
  String boApiKeySettingsCustomRange(int max) {
    return 'Entre 1 y $max días';
  }

  @override
  String get boUserKeyLink => 'Enlace de acceso con clave API';

  @override
  String get boUserKeyLinkSubtitle =>
      'Crea una clave con todo lo que tiene esta persona y muestra un QR para entrar en Karbook';

  @override
  String get boApiKeyLinkName => 'Acceso a Karbook';

  @override
  String boApiKeyLinkFor(String name) {
    return 'Enlace de acceso para $name';
  }

  @override
  String get tvSignInTitle => 'Inicia sesión desde tu teléfono';

  @override
  String get tvSignInStep1 => 'Apunta la cámara del teléfono a este código';

  @override
  String get tvSignInStep2 => 'Toca Abrir en Karbook y después Conectar TV';

  @override
  String get tvSignInNeedsPhone =>
      'Karbook en tu teléfono debe tener la sesión iniciada y estar en la misma Wi-Fi que esta TV.';

  @override
  String get tvSignInHere => 'Iniciar sesión en la TV';

  @override
  String get tvSignInNoNetwork =>
      'Esta TV no está en ninguna red. Conéctala a la Wi-Fi para entrar desde el teléfono.';

  @override
  String get tvSignInRetry => 'Reintentar';

  @override
  String get tvHomeEmpty =>
      'Aún no hay nada que continuar. Busca algo en Biblioteca o Buscar y aparecerá aquí.';

  @override
  String get signInTvTitle => 'Iniciar sesión en tu TV';

  @override
  String get signInTvKeyNote =>
      'La TV recibe su propia clave API llamada Karbook TV. Puedes quitarla luego en Claves API.';

  @override
  String get signInTvPasswordNote =>
      'Escribe tu contraseña para conectar la TV. Va directa a la TV y no se guarda en este teléfono.';

  @override
  String get signInTvSameKeyNote =>
      'La TV entra con la misma clave que este teléfono.';

  @override
  String get signInTvButton => 'Conectar TV';

  @override
  String get signInTvDone => 'Tu TV ya tiene la sesión iniciada';

  @override
  String get signInTvNotSignedIn =>
      'Inicia sesión primero en este teléfono y vuelve a escanear el código de la TV.';

  @override
  String get signInTvRefused =>
      'La TV lo ha rechazado. Vuelve a escanear su código.';

  @override
  String get signInTvBusy => 'La TV ya está iniciando sesión';

  @override
  String get signInTvNoAnswer => 'La TV no ha respondido';

  @override
  String get signInTvUnreachable =>
      'No se puede conectar con la TV. Comprueba que el teléfono está en la misma Wi-Fi.';

  @override
  String get signInTvFailed => 'La TV no ha podido iniciar sesión';

  @override
  String get signInTvKeyFailed => 'No se ha podido crear una clave para la TV';

  @override
  String get signInTvKeyName => 'Karbook TV';

  @override
  String signInTvAs(String server, String username) {
    return '$server como $username';
  }

  @override
  String get tvHome => 'Inicio';

  @override
  String get tvLibrary => 'Biblioteca';

  @override
  String get tvSearch => 'Buscar';

  @override
  String get tvLibraries => 'Bibliotecas';

  @override
  String get tvSortAdded => 'Añadidos recientemente';

  @override
  String get tvSortTitle => 'Título';

  @override
  String get tvSortAuthor => 'Autor';

  @override
  String get tvSortListened => 'Escuchados recientemente';

  @override
  String get tvNothingHere => 'No hay nada';

  @override
  String get tvSearchHint => 'Buscar en esta biblioteca';

  @override
  String get tvPlay => 'Reproducir';

  @override
  String get tvContinue => 'Continuar';

  @override
  String get tvNoAudio => 'Sin audio';

  @override
  String get tvSignedInAs => 'Sesión iniciada';

  @override
  String get tvSignOut => 'Cerrar sesión';

  @override
  String tvBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get tvNowPlayingHint => 'Mantén pulsado OK para abrir';

  @override
  String get tvStartOver => 'Empezar de cero';

  @override
  String get tvFinished => 'Terminado';

  @override
  String tvNarratedBy(String name) {
    return 'Narrado por $name';
  }

  @override
  String tvTimeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get tvNightMode => 'Modo noche';

  @override
  String get tvAccounts => 'Cuentas';

  @override
  String get tvLayoutHint =>
      'Mantén pulsado OK para coger un botón, muévelo con arriba y abajo y pulsa OK para soltarlo';

  @override
  String get tvRead => 'Leer';

  @override
  String get tvOpenInReader => 'Abrir en el lector';

  @override
  String get tvRefreshed => 'Al día con el servidor';

  @override
  String get tvStop => 'Detener';

  @override
  String tvSignOutQuestion(String name) {
    return '¿Cerrar la sesión de $name en esta TV?';
  }

  @override
  String get tvBooks => 'Libros';

  @override
  String get tvLists => 'Listas';

  @override
  String get tvMoreInSeries => 'Más de la serie';

  @override
  String get tvPlayback => 'Reproducción';

  @override
  String tvSkipBack(int seconds) {
    return 'Atrás $seconds s';
  }

  @override
  String tvSkipForward(int seconds) {
    return 'Adelante $seconds s';
  }

  @override
  String get tvSleep => 'Apagado';

  @override
  String get tvRewindOff => 'No retroceder al reanudar';

  @override
  String get tvAutoSleepOn => 'Temporizador de apagado automático activado';

  @override
  String get tvAutoSleepOff => 'Temporizador de apagado automático desactivado';

  @override
  String get tvAutoNightOff => 'Sin modo noche con temporizador';

  @override
  String get tvAutoNightHint =>
      'Con el temporizador activo, el modo noche se activa cuando el mando lleva este tiempo sin usarse.';

  @override
  String tvDefaultSpeed(String speed) {
    return 'Velocidad ${speed}x en libros nuevos';
  }

  @override
  String tvRewindOnResume(int seconds) {
    return 'Retroceder $seconds s al reanudar';
  }

  @override
  String tvSleepDefault(int minutes) {
    return 'Temporizador $minutes min';
  }

  @override
  String tvAutoSleepFrom(String time) {
    return 'Desde $time';
  }

  @override
  String tvAutoSleepUntil(String time) {
    return 'Hasta $time';
  }

  @override
  String tvAutoNightAfter(int minutes) {
    return 'Modo noche tras $minutes min';
  }

  @override
  String get tvLoginTitle => 'Inicia sesión en esta TV';

  @override
  String get tvLoginServerHint =>
      'Dirección del servidor, p. ej. 192.168.1.10:13378';

  @override
  String get tvLoginUsername => 'Nombre de usuario';

  @override
  String get tvLoginFillIn =>
      'Introduce la dirección del servidor y tu usuario';

  @override
  String tvPodcastCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podcasts',
      one: '1 podcast',
    );
    return '$_temp0';
  }

  @override
  String get tvPodcastDetails => 'Detalles del podcast';

  @override
  String get settingsGroupSpeed => 'Velocidad';

  @override
  String get settingsGroupSkipping => 'Saltos';

  @override
  String get settingsGroupRewind => 'Retroceso al reanudar';

  @override
  String playbackSummary(String speed, int back, int forward) {
    return '${speed}x, atrás $back s, adelante $forward s';
  }

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsGroupLook => 'Aspecto';

  @override
  String get settingsGroupColor => 'Color';

  @override
  String get settingsGroupCoversAndText => 'Portadas y texto';

  @override
  String get settingsGroupGoals => 'Objetivos';

  @override
  String get settingsGroupCharts => 'Gráficos';

  @override
  String get settingsGroupPlayer => 'Reproductor';

  @override
  String get settingsGroupQueue => 'Cola';

  @override
  String get settingsGroupLockScreen => 'Notificación y pantalla de bloqueo';

  @override
  String get settingsGroupSorting => 'Ordenación';

  @override
  String get settingsGroupSleepTriggers => 'Agitar y botones';

  @override
  String get settingsGroupSleepEnd => 'Al acabar el temporizador';

  @override
  String get settingsGroupSleepSchedule => 'Horario';

  @override
  String get settingsGroupDownloading => 'Descarga';

  @override
  String get settingsGroupAutoDownloads => 'Descargas automáticas';

  @override
  String get settingsGroupStorage => 'Almacenamiento';

  @override
  String get settingsGroupBrowsing => 'Navegación';

  @override
  String get settingsGroupBadges => 'Insignias y botones';

  @override
  String get settingsGroupLibraries => 'Bibliotecas';

  @override
  String get settingsGroupHelp => 'Ayuda';

  @override
  String get settingsGroupContact => 'Contacto';

  @override
  String get settingsGroupLogs => 'Registros';

  @override
  String get settingsGroupConnection => 'Conexión';

  @override
  String get settingsGroupTools => 'Herramientas';

  @override
  String get trueCoverColorsLabel => 'Colores fieles a la portada';

  @override
  String get trueCoverColorsSubtitle =>
      'Mantiene el color de cada libro cercano al de su portada en vez de suavizarlo';

  @override
  String get sectionGeneral => 'General';

  @override
  String get settingsGroupGlow => 'Resplandor';

  @override
  String get settingsGroupStyle => 'Fondos';

  @override
  String get settingsGroupPlayerCard => 'Tarjeta del reproductor';

  @override
  String get settingsClassicWording => 'Textos clásicos';

  @override
  String get settingsClassicWordingOnSubtitle =>
      'Usando \"Reproducir\", \"Reproduciendo\", \"Terminado\"';

  @override
  String get settingsClassicWordingOffSubtitle =>
      'Usando \"Reproducir\", \"En curso\", \"Terminado\"';

  @override
  String get settingsLockRotation => 'Bloquear rotación';

  @override
  String get settingsLockRotationOnSubtitle =>
      'La pantalla se queda en vertical';

  @override
  String get settingsLockRotationOffSubtitle =>
      'La pantalla puede girar con el dispositivo';

  @override
  String get settingsDuckInterruptions => 'Atenuar en interrupciones breves';

  @override
  String get settingsDuckInterruptionsOnSubtitle =>
      'Las notificaciones y avisos bajan el volumen en vez de pausar';

  @override
  String get settingsDuckInterruptionsOffSubtitle =>
      'Las notificaciones y avisos pausan la reproducción';

  @override
  String get settingsAutoDownloadSeries => 'Descargar series automáticamente';

  @override
  String get settingsAutoDownloadSeriesOnSubtitle =>
      'Al empezar un libro de una serie, se mantienen descargados los siguientes';

  @override
  String get settingsAutoDownloadSeriesOffSubtitle =>
      'Activa tú las descargas desde el menú de la serie';

  @override
  String get settingsAutoDownloadShows => 'Descargar podcasts automáticamente';

  @override
  String get settingsAutoDownloadShowsOnSubtitle =>
      'Al empezar un episodio, se mantienen descargados los siguientes de ese podcast';

  @override
  String get settingsAutoDownloadShowsOffSubtitle =>
      'Activa tú las descargas desde la lista de episodios de cada podcast';

  @override
  String get backgroundLabel => 'Fondo';

  @override
  String get expressiveShapesLabel => 'Formas expresivas';

  @override
  String get expressiveShapesOnSubtitle =>
      'Formas más redondeadas que se aplastan al pulsarlas';

  @override
  String get expressiveShapesOffSubtitle => 'Botones y formas estándar';

  @override
  String get backgroundPlain => 'Liso';

  @override
  String get glowStrengthLabel => 'Intensidad del resplandor';

  @override
  String get appColorLabel => 'Color de la app';

  @override
  String get appColorSoftCover => 'Portada suave';

  @override
  String get appColorTrueCover => 'Portada fiel';

  @override
  String get appColorMine => 'Mi color';

  @override
  String get appColorSoftCoverDescription =>
      'Sigue la portada del libro en reproducción, atenuada';

  @override
  String get appColorTrueCoverDescription =>
      'Sigue la portada del libro en reproducción, cercana a su color real';

  @override
  String get appColorMineDescription =>
      'Un color que eliges, suene lo que suene';

  @override
  String get appColorCover => 'Portada';

  @override
  String get appColorCoverDescription =>
      'Sigue la portada del libro en reproducción. La intensidad tonal fija cuánto se nota su color';

  @override
  String get bookDockJoinTitle => '¿Libro nuevo o uno que ya tienes?';

  @override
  String get bookDockJoinHint =>
      'Si lo añades a un libro que ya tienes, el archivo va a su carpeta como otro formato.';

  @override
  String get bookDockJoinNewBook => 'Añadir como libro nuevo';

  @override
  String get bookDockJoinSameIsbn => 'Mismo ISBN';

  @override
  String get bookDockJoinSameTitle => 'Mismo título y autor';

  @override
  String get bookDockJoinLooksSame => 'Parece el mismo libro';

  @override
  String bookDockJoinSearch(String library) {
    return 'Buscar en $library';
  }

  @override
  String get bookDockJoinSearchFailed =>
      'No se ha podido buscar en esta biblioteca';

  @override
  String get bookDockJoinNoMatch => 'Ningún libro coincide';

  @override
  String bookDockJoined(String title) {
    return 'Añadido a $title como otro formato';
  }

  @override
  String get breqHoldForReview => 'Retener para revisión';

  @override
  String get breqHoldForReviewHint =>
      'Esperar a que lo revises en vez de ir directo a la biblioteca';

  @override
  String get breqGrabbedHeld => 'Descarga iniciada. Esperará tu revisión';

  @override
  String get boSettingsSaved => 'Ajustes guardados';

  @override
  String get boDestinationNone => 'Ninguna';

  @override
  String get boDestinationPick => 'Elige una biblioteca';

  @override
  String get boReqSettingsTitle => 'Ajustes de peticiones';

  @override
  String get boReqSettingsSubtitle =>
      'Descarga, comprobación y destino de las peticiones';

  @override
  String get boReqAutoSection => 'Descarga sin preguntar';

  @override
  String get boReqAutoGrab => 'Descargar sin preguntar';

  @override
  String get boReqAutoGrabHint =>
      'Una petición aprobada va a la mejor release que encuentre BookOrbit, sin que nadie la elija';

  @override
  String boReqAutoGrabScore(int score) {
    return 'Puntuación mínima para descargar: $score';
  }

  @override
  String get boReqAutoRetry => 'Probar la siguiente release si una falla';

  @override
  String boReqAttempts(int count) {
    return 'Intentos por petición: $count';
  }

  @override
  String get boReqSearchSection => 'Nuevas búsquedas';

  @override
  String get boReqAutoSearch => 'Seguir buscando si no hay resultados';

  @override
  String get boReqAutoSearchHint =>
      'Solo actúa con «Descargar sin preguntar» activado';

  @override
  String boReqSearchInterval(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: 'hora',
    );
    return 'Volver a buscar cada $_temp0';
  }

  @override
  String boReqSearchMaxAge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Dejar de buscar tras $_temp0';
  }

  @override
  String get boReqVerifySection => 'Comprobación de descargas';

  @override
  String get boReqVerify => 'Comparar las descargas con la petición';

  @override
  String get boReqVerifyHint =>
      'Si coincide poco, espera en Book Dock en vez de ir a la biblioteca';

  @override
  String boReqVerifyThreshold(int percent) {
    return 'Coincidencia necesaria para añadirlo: $percent%';
  }

  @override
  String get boReqFormatsSection => 'Descarga con varios formatos';

  @override
  String get boReqFormatsAll => 'Conservar todos los formatos';

  @override
  String get boReqFormatsPreferred => 'Conservar solo el formato preferido';

  @override
  String get boReqDestSection => 'Destino de las peticiones';

  @override
  String get boReqDestHint =>
      'Se usa cuando nadie elige biblioteca para una petición';

  @override
  String get boReqDestEbooks => 'Ebooks';

  @override
  String get boReqDestAudiobooks => 'Audiolibros';

  @override
  String get boReqProfilesNote =>
      'Los perfiles de release se configuran en la web de BookOrbit.';

  @override
  String get boDockSettingsTitle => 'Ajustes de Book Dock';

  @override
  String get boDockSettingsSubtitle =>
      'Qué pasa cuando un archivo llega a Book Dock';

  @override
  String get boDockPaused => 'Pausar Book Dock';

  @override
  String get boDockPausedHint =>
      'No recibe ni añade archivos hasta que lo desactives';

  @override
  String get boDockFolder => 'Carpeta en el servidor';

  @override
  String get boDockLookUp => 'Buscar datos en internet';

  @override
  String get boDockLookUpHint => 'Busca los datos de un archivo cuando llega';

  @override
  String get boDockAutoSection => 'Añadir a una biblioteca sin preguntar';

  @override
  String get boDockAutoFile => 'Añadir buenas coincidencias sin preguntar';

  @override
  String get boDockAutoFileHint =>
      'Desactivado, cada archivo espera en Book Dock hasta que lo añadas';

  @override
  String boDockAutoThreshold(int percent) {
    return 'Coincidencia necesaria: $percent%';
  }

  @override
  String get boDockAutoLibrary => 'Biblioteca para archivos sin destino';

  @override
  String get boDockAutoLibraryNone => 'Ninguna, te esperan';

  @override
  String get boDockModeSection => 'Datos que usar';

  @override
  String get boDockModeSafe => 'Primero los encontrados; el resto, del archivo';

  @override
  String get boDockModeFound => 'Solo los datos encontrados en internet';

  @override
  String get boDockModeFile => 'Solo los datos del archivo';

  @override
  String get boDockModeFileHint =>
      'Añade todos los archivos listos, coincidan o no';

  @override
  String get boDockUnsortedSection => 'Archivos sin biblioteca';

  @override
  String get boDockAutoJoin => 'Añadir a un libro coincidente';

  @override
  String get boDockAutoJoinHint =>
      'Solo si comparten ISBN, ASIN o ID de proveedor. Título y autor por sí solos no cuentan.';

  @override
  String get boDockKeepOriginal => 'Conservar el archivo original';

  @override
  String get boDockKeepOriginalHint =>
      'Deja el archivo en la carpeta de Book Dock, para un cliente de descargas que aún lo comparta';

  @override
  String get upcomingReleasesBulkRescanDates => 'Volver a comprobar fechas';

  @override
  String upcomingReleasesBulkDatesChecked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fechas comprobadas',
      one: '1 fecha comprobada',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkDatesFailed(int count) {
    return '$count con error';
  }

  @override
  String get audibleSeriesBulkAddUpcoming => 'Añadir a próximos';

  @override
  String audibleSeriesBulkAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count añadidos a próximos lanzamientos',
      one: '1 añadido a próximos lanzamientos',
    );
    return '$_temp0';
  }

  @override
  String get deleteFinishedElsewhere => 'También si se termina en otro sitio';

  @override
  String get deleteFinishedElsewhereSubtitle =>
      'Borra una descarga cuando se termina en la web o en otro dispositivo';

  @override
  String lpDeletedFinishedElsewhere(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Borradas $count descargas terminadas en otro sitio',
      one: 'Borrada 1 descarga terminada en otro sitio',
    );
    return '$_temp0';
  }

  @override
  String get comicViewSettings => 'Vista';

  @override
  String get comicViewSettingsTitle => 'Cómo leer';

  @override
  String get comicModeTitle => 'Modo';

  @override
  String get comicModePaged => 'Por páginas';

  @override
  String get comicModeWebtoon => 'Continuo (webtoon)';

  @override
  String get comicFitTitle => 'Ajuste';

  @override
  String get comicFitPage => 'Pantalla';

  @override
  String get comicFitWidth => 'Ancho';

  @override
  String get comicFitHeight => 'Alto';

  @override
  String get comicFitOriginal => 'Original';

  @override
  String get comicDoublePage => 'Doble página';

  @override
  String get comicDoublePageHint =>
      'Con la pantalla en horizontal. La portada va sola.';

  @override
  String get comicShiftPages => 'Desplazar el emparejado';

  @override
  String get comicShiftPagesHint =>
      'Úsalo si las dos mitades de una página doble no coinciden.';

  @override
  String get comicSaveAsDefault => 'Usar en todos los cómics';

  @override
  String get comicSavedAsDefault => 'Guardado como predeterminado';

  @override
  String get comicResetBook => 'Restablecer este libro';

  @override
  String get comicNextInSeries => 'Siguiente de la serie';

  @override
  String get comicReadNext => 'Leer el siguiente';

  @override
  String get comicNextFailed =>
      'No se ha podido abrir el siguiente. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get comicNextDismiss => 'Cerrar';

  @override
  String get comicOpenFailed =>
      'No se ha podido abrir este cómic. Comprueba la conexión o vuelve a descargarlo.';

  @override
  String pdfxPage(int page) {
    return 'Página $page';
  }

  @override
  String get pdfxSearch => 'Buscar';

  @override
  String get pdfxSearchHint => 'Busca en el documento';

  @override
  String get pdfxPrevResult => 'Resultado anterior';

  @override
  String get pdfxNextResult => 'Resultado siguiente';

  @override
  String get pdfxNoResults => 'Sin resultados';

  @override
  String get pdfxGoToPage => 'Ir a página';

  @override
  String pdfxPageRange(int count) {
    return 'Número de página (de 1 a $count)';
  }

  @override
  String get pdfxInvalidPage => 'Esa página no existe';

  @override
  String get pdfxView => 'Vista';

  @override
  String get pdfxScrolling => 'Desplazamiento';

  @override
  String get pdfxContinuous => 'Continuo';

  @override
  String get pdfxPaged => 'Por páginas';

  @override
  String get pdfxFit => 'Ajuste';

  @override
  String get pdfxFitWidth => 'Ancho';

  @override
  String get pdfxFitPage => 'Página';

  @override
  String get pdfxColors => 'Colores';

  @override
  String get pdfxNormal => 'Normal';

  @override
  String get pdfxNight => 'Noche';

  @override
  String get pdfxSepia => 'Sepia';

  @override
  String get pdfxSpread => 'Dos páginas en horizontal';

  @override
  String get pdfxPasswordTitle => 'PDF protegido';

  @override
  String get pdfxPasswordPrompt => 'Escribe la contraseña para abrirlo';

  @override
  String get pdfxPasswordWrong => 'Contraseña incorrecta. Inténtalo de nuevo';

  @override
  String get pdfxPasswordLabel => 'Contraseña';

  @override
  String get pdfxPasswordRequired =>
      'Este PDF necesita una contraseña para abrirse';

  @override
  String get pdfxOpenFailed => 'No se ha podido abrir este PDF';

  @override
  String get pdfxRetry => 'Reintentar';

  @override
  String get pdfxBookmarkRemoveFailed =>
      'No se ha podido quitar el marcador. Revisa la conexión';

  @override
  String get libxMyRating => 'Tu valoración';

  @override
  String get libxNotRated => 'Sin valorar';

  @override
  String libxStars(String stars) {
    return '$stars estrellas';
  }

  @override
  String get libxRatingClear => 'Quitar tu valoración';

  @override
  String get libxRatingFailed => 'No se ha podido guardar tu valoración';

  @override
  String get libxRatingLocked => 'La valoración está bloqueada en este libro';

  @override
  String get libxAddBooks => 'Añadir libros';

  @override
  String get libxScanTitle => 'Escanear ISBN';

  @override
  String get libxIsbnLabel => 'O escribe el ISBN';

  @override
  String get libxIsbnSearch => 'Buscar en la biblioteca';

  @override
  String get libxIsbnInvalid => 'Ese ISBN no es válido. Revisa el número.';

  @override
  String libxIsbnNotFound(String isbn) {
    return 'No hay ningún libro con ISBN $isbn en tu biblioteca';
  }

  @override
  String get libxIsbnLookupFailed =>
      'No se ha podido buscar en la biblioteca. Revisa la conexión y vuelve a intentarlo.';

  @override
  String libxIsbnChip(String isbn) {
    return 'ISBN $isbn';
  }

  @override
  String get libxCameraDenied =>
      'No hay permiso para usar la cámara. Puedes escribir el ISBN.';

  @override
  String get libxCameraUnavailable =>
      'No hay cámara disponible. Escribe el ISBN.';

  @override
  String get libxCameraSettings => 'Abrir ajustes';

  @override
  String get libxUploadTitle => 'Subir un libro';

  @override
  String get libxUploadLibrary => 'Biblioteca';

  @override
  String get libxUploadFolder => 'Carpeta';

  @override
  String get libxUploadChoose => 'Elegir archivo';

  @override
  String libxUploadFormats(String formats) {
    return 'Formatos admitidos: $formats';
  }

  @override
  String get libxUploadSend => 'Subir';

  @override
  String libxUploadProgress(int percent) {
    return 'Subiendo… $percent %';
  }

  @override
  String get libxUploadProcessing => 'Añadiendo a la biblioteca…';

  @override
  String get libxUploadDone => 'Libro subido';

  @override
  String get libxUploadOpenBook => 'Abrir el libro';

  @override
  String get libxUploadNoPermission =>
      'Tu cuenta no puede subir libros a esta biblioteca.';

  @override
  String get libxUploadReadOnlyKey => 'Esta clave de API es de solo lectura.';

  @override
  String get libxUploadTooLarge =>
      'El archivo supera el tamaño que admite el servidor.';

  @override
  String get libxUploadEmpty => 'El archivo está vacío.';

  @override
  String get libxUploadFormat => 'Esta biblioteca no admite ese formato.';

  @override
  String get libxUploadContent =>
      'El archivo parece dañado o no es lo que indica su extensión.';

  @override
  String get libxUploadDuplicate =>
      'Ya hay un archivo con ese nombre o contenido.';

  @override
  String get libxUploadStorageFull => 'El servidor no tiene espacio.';

  @override
  String get libxUploadTarget => 'Esa biblioteca o carpeta no admite archivos.';

  @override
  String get libxUploadUnreadable =>
      'No se ha podido leer el archivo. Vuelve a elegirlo.';

  @override
  String get libxUploadNetwork =>
      'Se ha cortado la conexión. Vuelve a intentarlo.';

  @override
  String get libxUploadServer => 'El servidor no ha podido añadir el archivo.';

  @override
  String get rdxScreenTitle => 'Pantalla';

  @override
  String get rdxOrientation => 'Orientación';

  @override
  String get rdxOrientationAuto => 'Auto';

  @override
  String get rdxOrientationPortrait => 'Vertical';

  @override
  String get rdxOrientationLandscape => 'Horizontal';

  @override
  String get rdxBrightness => 'Brillo';

  @override
  String get rdxBrightnessSystem => 'Usar el brillo del sistema';

  @override
  String get rdxTtsTitle => 'Lectura en voz alta';

  @override
  String get rdxTtsShort => 'Voz alta';

  @override
  String get rdxTtsPlay => 'Seguir leyendo en voz alta';

  @override
  String get rdxTtsPause => 'Pausar la lectura';

  @override
  String get rdxTtsStop => 'Cerrar la lectura en voz alta';

  @override
  String get rdxTtsPrevious => 'Frase anterior';

  @override
  String get rdxTtsNext => 'Frase siguiente';

  @override
  String get rdxTtsSettings => 'Voz y velocidad';

  @override
  String get rdxTtsSpeed => 'Velocidad';

  @override
  String get rdxTtsLanguage => 'Idioma';

  @override
  String rdxTtsBookLanguage(String language) {
    return '$language (el del libro)';
  }

  @override
  String get rdxTtsVoice => 'Voz';

  @override
  String get rdxTtsVoiceDefault => 'Voz predeterminada';

  @override
  String rdxTtsNoLanguage(String language) {
    return 'Tu dispositivo no tiene ninguna voz para $language. Instala una o elige otro idioma.';
  }

  @override
  String get rdxTtsBookEnd => 'Fin del libro';

  @override
  String get rdxTtsNoText => 'Aquí no hay texto que leer';

  @override
  String get rdxTtsFailed =>
      'No se ha podido leer en voz alta. Revisa los ajustes de síntesis de voz de tu dispositivo.';

  @override
  String get readerBarAutoScroll => 'Avance';

  @override
  String bookDetailOtherFormat(String format) {
    return 'Abrir en $format';
  }

  @override
  String get updateNotesTitle => 'Novedades';

  @override
  String get updateCheckFailed =>
      'No se ha podido buscar actualizaciones. Inténtalo más tarde.';

  @override
  String get highlightsExport => 'Exportar subrayados';

  @override
  String get highlightsExportNote => 'Nota';

  @override
  String get highlightsExportUnknownBook => 'Libro sin título';

  @override
  String get highlightsExportFailed => 'No se pudieron exportar los subrayados';
}
