///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsIdId extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsIdId({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.idId,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

	/// Metadata for the translations of <id-ID>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	late final TranslationsIdId _root = this; // ignore: unused_field

	@override 
	TranslationsIdId $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIdId(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$aria$id_ID aria = _Translations$aria$id_ID._(_root);
	@override late final _Translations$misskey$id_ID misskey = _Translations$misskey$id_ID._(_root);
}

// Path: aria
class _Translations$aria$id_ID extends Translations$aria$en_US {
	_Translations$aria$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get aboutAria => 'Tentang Aria';
	@override TextSpan acknowledgements({required InlineSpan miria, required InlineSpan misskey}) => TextSpan(children: [
		const TextSpan(text: 'Aria adalah fork dari '),
		miria,
		const TextSpan(text: '.\nTerjemahan Aria berdasarkan dari berkas terjemahan dari '),
		misskey,
		const TextSpan(text: '.\nKami ingin menunjukkan apresiasi kami kepada semua kontributor projek ini.'),
	]);
	@override String get addTab => 'Tambah tab';
	@override String get alwaysExpandCw => 'Selalu tampilkan isi Content Warning';
	@override String get alwaysExpandLongNote => 'Selalu tampilkan isi note panjang';
	@override String get alwaysExpandMediaInSubNote => 'Selalu tampilkan media di subnote';
	@override String get alwaysShowAllReactions => 'Selalu tampilkan semua reaksi';
	@override String get alwaysShowTabHeader => 'Selalu tampilkan informasi tab';
	@override String get authenticate => 'Autentikasi';
	@override String get authenticated => 'Terautentikasi';
	@override String get avatarSize => 'Ukuran avatar';
	@override String get background => 'Latar belakang';
	@override String get buttonTypes => 'Jenis tombol';
	@override String get calculating => 'Mengkalkulasi...';
	@override TextSpan cancelFollowRequestConfirm({required InlineSpan name}) => TextSpan(children: [
		const TextSpan(text: 'Apa anda yakin ingin membatalkan permintaan mengikuti ke '),
		name,
		const TextSpan(text: '?'),
	]);
	@override String get confirmBeforeFollow => 'Konfirmasi sebelum mengikuti';
	@override String get confirmBeforePost => 'Konfirmasi sebelum mengunggah note';
	@override String get confirmBeforeReact => 'Konfirmasi sebelum menambahkan reaksi';
	@override String get copied => 'Disalin ke papan klip';
	@override String get copyName => 'Salin nama';
	@override String get crop => 'Potong';
	@override String get custom => 'Kustom';
	@override String get defaultReaction => 'Reaksi standar';
	@override String deleteAccountTabsConfirm({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(n,
		one: 'Apakah anda ingin menghapus tab ${n} terkait dengan akun ini?',
		other: 'Apakah anda ingin menghapus tab ${n} terkait dengan akun ini?',
	);
	@override String deleteFilesConfirm({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(n,
		one: 'Anda yakin ingin menghapus ${n} berkas?',
		other: 'Anda yakin ingin menghapus ${n} berkas?',
	);
	@override String get deleteTabConfirm => 'Anda yakin ingin menghapus tab ini?';
	@override String get disableDataSaverWhenOnWifi => 'Matikan penghematan data ketika terhubung via Wi-Fi';
	@override String get disableSubscribingNotes => 'Matikan pembaruan reaksi secara tepat waktu';
	@override String get discardChangesConfirm => 'Apa anda yakin untuk membuang pengubahan pengaturan dan kembali?';
	@override String get displayOfThumbnail => 'Tampilan thumbnail';
	@override String get doubleTapToShow => 'Tab dua kali untuk menampilkan';
	@override String get draw => 'Gambar';
	@override String get editImage => 'Sunting gambar';
	@override String get emojiPickerAutofocus => 'Tampilkan keyboard saat membuka pemilih emoji';
	@override String get emojiPickerScale => 'Ukuran pemilih emoji';
	@override String get emojiPickerUseDialog => 'Tampilkan pemilih emoji sebagai dialog';
	@override String get enableEmojiFadeIn => 'Nyalakan animasi fade-in untuk emoji kustom';
	@override String get enableFederation => 'Nyalakan federasi';
	@override String get enablePredictiveBack => 'Nyalakan animasi untuk predictive back';
	@override String get enableSpellCheck => 'Nyalakan pemeriksaan ejaan';
	@override String get endpoint => 'Endpoint';
	@override String get expandNote => 'Tampilkan note';
	@override String get extraMentionsWarning => 'Note ini memiliki mention yang tidak tercantum di target balasan note';
	@override String get fileNotFound => 'Berkas tidak ditemukan';
	@override String get findServer => 'Cari server Misskey';
	@override TextSpan followConfirm({required InlineSpan name}) => TextSpan(children: [
		const TextSpan(text: 'Apakah kamu yakin ingin mengikuti '),
		name,
		const TextSpan(text: '?'),
	]);
	@override String get font => 'Font';
	@override String get fromDevice => 'Dari perangkat';
	@override String get guest => 'Pengunjung';
	@override TextSpan i18nInfo({required InlineSpan link}) => TextSpan(children: [
		const TextSpan(text: 'Aria diterjemahkan ke dalam banyak bahasa oleh sukarelawan. Kamu juga dapat ikut membantu menerjemahkannya di '),
		link,
		const TextSpan(text: '.'),
	]);
	@override TextSpan iconAttribution({required InlineSpan sevenc_nanashi, required InlineSpan cc_by}) => TextSpan(children: [
		const TextSpan(text: 'Icon dari Aria dibuat oleh '),
		sevenc_nanashi,
		const TextSpan(text: ' dan memiliki lisensi di bawah '),
		cc_by,
		const TextSpan(text: '.'),
	]);
	@override String get importCompleted => 'Impor selesai';
	@override String get importConfirm => 'Apakah anda yakin akan mengimpor pengaturan? Pengaturan yang ada akan tergantikan.';
	@override String get invalidListFormat => 'Format daftar tidak berlaku';
	@override String jumpTo({required Object x}) => 'Lompat ke ${x}';
	@override String get keepOpen => 'Tetap buka';
	@override String get keepTimelinePosition => 'Jaga posisi timeline';
	@override String get lineHeight => 'Tinggi baris';
	@override String get loginWithAccessToken => 'Masuk dengan token akses';
	@override String get margin => 'Marjin';
	@override String get media => 'Media';
	@override String get mentionToRemoteWarning => 'Note ini mengandung mention kepada user dari server lain';
	@override String get mergeReactionsByName => 'Gabungkan reaksi dengan nama yang sama';
	@override String get moved => 'Dipindahkan';
	@override String get muted => 'Dibisukan';
	@override String get mutedEmojis => 'Emoji yang dibisukan';
	@override String nFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(n,
		one: '${n} berkas',
		other: '${n} berkas',
	);
	@override String get newFollowRequestReceived => 'Ada permintaan ikuti baru';
	@override String get newNotes => 'Note baru';
	@override String get newNotificationReceived => 'Ada notifikasi baru';
	@override String get newNotifications => 'Notifikasi baru';
	@override String get noAccounts => 'Tidak ada akun';
	@override String get noTabs => 'Tidak ada tab';
	@override String get noThemes => 'Tidak ada tema';
	@override String get noteDoubleTapAction => 'Aksi untuk ketukan ganda pada note';
	@override String get noteFooterSize => 'Ukuran tombol untuk aksi note';
	@override String get noteLongPressAction => 'Aksi untuk ketukan panjang note';
	@override String get noteTapAction => 'Aksi untuk ketukan note';
	@override String get notesAfterRenotes => 'Note setelah renote';
	@override TextSpan onlineUsersCount({required InlineSpan n}) => TextSpan(children: [
		n,
		const TextSpan(text: ' orang sedang daring'),
	]);
	@override String get opacity => 'Opacity';
	@override String get openAsGuest => 'Buka sebagai guest';
	@override String get openInAnotherAccount => 'Buka dengan akun lainnya';
	@override String get openInBrowser => 'Buka di browser';
	@override String get openInExternalBrowser => 'Buka di browser eksternal';
	@override String get openInInternalBrowser => 'Buka di browser internal';
	@override String get openMenu => 'Buka menu';
	@override String get openNote => 'Tampilkan note';
	@override TextSpan openScratchpadAndRunCode({required InlineSpan scratchpad}) => TextSpan(children: [
		const TextSpan(text: 'Buka '),
		scratchpad,
		const TextSpan(text: ' di browser anda, lalu masukkan kode di bawah ini dan jalankan.'),
	]);
	@override String get openSensitiveMediaOnDoubleTap => 'Buka media sensitif dengan ketukan ganda';
	@override String get parameters => 'Parameter';
	@override String get paste => 'Tempel';
	@override String get pasteResponseBelow => 'Tempel respon di bawah.';
	@override String get pinToEmojiPicker => 'Sematkan ke pemilih emoji';
	@override String get playAudio => 'Putar audio';
	@override String get playVideo => 'Putar video';
	@override String get pleaseCopyResponse => 'Mohon salin respon ini';
	@override String get postConfirm => 'Apa anda yakin untuk mengunggah note ini?';
	@override String get reactionConfirm => 'Apa anda yakin untuk menambahkan reaksi?';
	@override String get recentlyUsedEmojis => 'Emoji yang terakhir dipakai';
	@override TextSpan rejectFollowRequestConfirm({required InlineSpan name}) => TextSpan(children: [
		const TextSpan(text: 'Apa anda yakin ingin menolak permintaan mengikuti dari '),
		name,
		const TextSpan(text: '?'),
	]);
	@override String get renoteConfirm => 'Apa anda yakin untuk me-renote note ini?';
	@override String get renoteToChannel => 'Renote kepada kanal';
	@override TextSpan renotedBy({required InlineSpan user}) => TextSpan(children: [
		const TextSpan(text: 'Direnote oleh '),
		user,
	]);
	@override String get reset => 'Atur ulang';
	@override String get rotate => 'Putar';
	@override String get selectIcon => 'Pilih icon';
	@override TextSpan selfRenotedBy({required InlineSpan user}) => TextSpan(children: [
		const TextSpan(text: 'Swa-renote oleh '),
		user,
	]);
	@override String get serverUrl => 'URL Server';
	@override String get settingsFileForAria => 'Berkas pengaturan untuk Aria';
	@override TextSpan settingsForUser({required InlineSpan user}) => TextSpan(children: [
		const TextSpan(text: 'Pengaturan untuk '),
		user,
	]);
	@override String get showAvatarsInNote => 'Tampilkan avatar di note';
	@override String get showAvatarsInSubNote => 'Tampilkan avatar di subnote';
	@override String get showEntireImage => 'Tampilkan keseluruhan gambar';
	@override String get showExpandedImage => 'Tampilkan gambar yang diperbesar';
	@override String get showImage => 'Tampilkan gambar';
	@override String get showLikeButtonInNoteFooter => 'Tambahkan "Sukai" ke menu aksi note';
	@override String get showMenuButtonInTabBar => 'Tampilkan tombol menu di kolom tab';
	@override String get showNoteCreatedAt => 'Tampilkan tanggal pembuatan note';
	@override String get showNoteFooter => 'Tampilkan tombol aksi di note';
	@override String get showNoteReactionsViewer => 'Tampilkan penampil reaksi di note';
	@override String get showPopupOnNewNote => 'Tampilkan popup pada note baru';
	@override String get showQuoteButtonInNoteFooter => 'Tambahkan "Quote" pada menu aksi note';
	@override String get showReactionsCountForEachTypes => 'Lihat jumlah reaksi pada tiap jenis reaksi';
	@override String get showRenotesCount => 'Lihat jumlah renote pada note';
	@override String get showRepliesCount => 'Lihat jumlah reply pada note';
	@override String get showSelfRenotes => 'Tampilkan swa-renote';
	@override String get showSmallButtons => 'Tampilkan tombol berukuran kecil';
	@override String get showSquaredButtons => 'Tampilkan tombol dengan tampilan kotak';
	@override String get showStackTrace => 'Tampilkan lacak berkas';
	@override String get showSubNoteFooter => 'Tampilkan tombol aksi di subnote';
	@override String get showSubNoteReactionsViewer => 'Tampilkan penampil reaksi di subnote';
	@override String get showTabHeaderInOneLine => 'Tampilkan informasi tab dalam satu baris';
	@override String get showTimelineLastViewedAt => 'Tampilkan tanggal terakhir timeline dilihat';
	@override String get showTimelineTabBarAtBottom => 'Tampilkan kolom tab timeline di bawah layar';
	@override String get showTranslateButtonInNoteFooter => 'Tambahkan opsi "Terjemah" pada menu aksi note';
	@override String get sinceDate => 'Sejak';
	@override String get stackTrace => 'Lacak berkas';
	@override String get streamingChannel => 'Kanal siaran';
	@override String get swapCw => 'Tukar komentar dengan isi';
	@override String get tabName => 'Nama tab';
	@override String get tabType => 'Jenis tab';
	@override String get tabs => 'Tab';
	@override String get tapToShow => 'Ketuk untuk menampilkan';
	@override String get timeMachine => 'Mesin waktu';
	@override String get timelinesPageButtons => 'Tombol laman timeline';
	@override String get unfavorited => 'Dihapus dari daftar favorit';
	@override TextSpan unfollowConfirm({required InlineSpan name}) => TextSpan(children: [
		const TextSpan(text: 'Berhenti mengikuti '),
		name,
		const TextSpan(text: '?'),
	]);
	@override String get untilDate => 'Hingga';
	@override String get uploaded => 'Terunggah';
	@override String get useThisEmoji => 'Gunakan emoji ini';
	@override TextSpan userSaysSomething({required InlineSpan name}) => TextSpan(children: [
		name,
		const TextSpan(text: ' mengatakan sesuatu'),
	]);
	@override TextSpan userSaysSomethingAbout({required InlineSpan name, required InlineSpan word}) => TextSpan(children: [
		name,
		const TextSpan(text: ' menyebutkan sesuatu tentang "'),
		word,
		const TextSpan(text: '"'),
	]);
	@override TextSpan userSaysSomethingSensitive({required InlineSpan name}) => TextSpan(children: [
		const TextSpan(text: 'Postingan oleh '),
		name,
		const TextSpan(text: ' mengandung konten sensitif'),
	]);
	@override String get webBrowser => 'Peramban web';
}

// Path: misskey
class _Translations$misskey$id_ID extends Translations$misskey$en_US {
	_Translations$misskey$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get lang__ => 'Bahasa Indonesia';
	@override String get headlineMisskey => 'Jaringan terhubung melalui catatan';
	@override String get introMisskey => 'Selamat datang! Misskey adalah perangkat mikroblog tercatu bersifat sumber terbuka.\nMulailah menuliskan catatan, bagikan peristiwa terkini, serta ceritakan segala tentangmu.📡\nTunjukkan juga reaksimu pada catatan pengguna lain.👍\nMari jelajahi dunia baru🚀';
	@override String poweredByMisskeyDescription({required Object name}) => '${name} adalah sebuah layanan (instance) yang menggunakan platform sumber terbuka <b>Misskey</b>.';
	@override String monthAndDay({required Object day, required Object month}) => '${day} ${month}';
	@override String get search => 'Cari';
	@override String get reset => 'Reset';
	@override String get notifications => 'Notifikasi';
	@override String get username => 'Nama Pengguna';
	@override String get password => 'Kata sandi';
	@override String get initialPasswordForSetup => 'Kata sandi untuk konfigurasi awal';
	@override String get initialPasswordIsIncorrect => 'Kata sandi untuk konfigurasi awal salah.';
	@override String get initialPasswordForSetupDescription => 'Jika Anda memasang Misskey sendiri, gunakan kata sandi yang Anda masukkan di berkas konfigurasi.\nJika Anda menggunakan layanan hosting Misskey, gunakan kata sandi yang diberikan.\nJika Anda belum mengatur kata sandi, biarkan kosong dan lanjutkan.';
	@override String get forgotPassword => 'Lupa Kata Sandi';
	@override String get fetchingAsApObject => 'Mengambil data dari Fediverse...';
	@override String get ok => 'Oke';
	@override String get gotIt => 'Mengerti';
	@override String get cancel => 'Batalkan';
	@override String get noThankYou => 'Tidak, terima kasih.';
	@override String get enterUsername => 'Masukkan nama pengguna';
	@override String renotedBy({required Object user}) => 'Direnote oleh ${user}';
	@override String get noNotes => 'Belum ada catatan';
	@override String get noNotifications => 'Belum ada notifikasi';
	@override String get instance => 'Server';
	@override String get settings => 'Pengaturan';
	@override String get notificationSettings => 'Atur Notifikasi';
	@override String get basicSettings => 'Pengaturan umum';
	@override String get otherSettings => 'Pengaturan lainnya';
	@override String get openInWindow => 'Buka di jendela';
	@override String get profile => 'Profil';
	@override String get timeline => 'Lini masa';
	@override String get noAccountDescription => 'Belum ada bio';
	@override String get login => 'Masuk';
	@override String get loggingIn => 'Sedang masuk';
	@override String get logout => 'Keluar';
	@override String get signup => 'Daftar';
	@override String get uploading => 'Mengunggah';
	@override String get save => 'Simpan';
	@override String get users => 'Pengguna';
	@override String get addUser => 'Tambah pengguna';
	@override String get favorite => 'Favorit';
	@override String get favorites => 'Favorit';
	@override String get unfavorite => 'Hapus dari favorit';
	@override String get favorited => 'Ditambahkan ke favorit';
	@override String get alreadyFavorited => 'Sudah ada di favorit';
	@override String get cantFavorite => 'Gagal menambahkan ke favorit';
	@override String get pin => 'Sematkan';
	@override String get unpin => 'Lepas sematan';
	@override String get copyContent => 'Salin isi';
	@override String get copyLink => 'Salin tautan';
	@override String get copyRemoteLink => 'Salin tautan renote';
	@override String get copyLinkRenote => 'Salin tautan renote';
	@override String get delete => 'Hapus';
	@override String get deleteAndEdit => 'Hapus dan sunting';
	@override String get deleteAndEditConfirm => 'Hapus catatan ini dan tulis ulang? Semua reaksi, renote, dan balasan pada catatan ini juga akan terhapus.';
	@override String get addToList => 'Tambah ke daftar';
	@override String get addToAntenna => 'Tambahkan ke antena';
	@override String get sendMessage => 'Kirim pesan';
	@override String get copyRSS => 'Salin RSS';
	@override String get copyUsername => 'Salin nama pengguna';
	@override String get copyUserId => 'Salin ID pengguna';
	@override String get copyNoteId => 'Salin ID catatan';
	@override String get copyFileId => 'Salin Berkas';
	@override String get copyFolderId => 'Salin Folder';
	@override String get copyProfileUrl => 'Salin Alamat Web Profil';
	@override String get searchUser => 'Cari pengguna';
	@override String get searchThisUsersNotes => 'Mencari catatan pengguna';
	@override String get reply => 'Balas';
	@override String get loadMore => 'Selebihnya';
	@override String get showMore => 'Selebihnya';
	@override String get showLess => 'Tutup';
	@override String get youGotNewFollower => 'Mengikuti kamu';
	@override String get receiveFollowRequest => 'Ingin mengikuti kamu';
	@override String get followRequestAccepted => 'Permintaan mengikuti telah disetujui';
	@override String get mention => 'Sebut';
	@override String get mentions => 'Sebutan';
	@override String get directNotes => 'Catatan langsung';
	@override String get importAndExport => 'Impor & Ekspor';
	@override String get import => 'Impor';
	@override String get export => 'Ekspor';
	@override String get files => 'Berkas';
	@override String get download => 'Unduh';
	@override String driveFileDeleteConfirm({required Object name}) => 'Hapus ${name}? Catatan dengan berkas terkait juga akan terhapus.';
	@override String unfollowConfirm({required Object name}) => 'Berhenti mengikuti ${name}?';
	@override String cancelFollowRequestConfirm({required Object name}) => 'Apa anda yakin ingin membatalkan permintaan mengikuti ke ${name}?';
	@override String rejectFollowRequestConfirm({required Object name}) => 'Apa anda yakin ingin menolak permintaan mengikuti dari ${name}?';
	@override String get exportRequested => 'Kamu telah meminta ekspor. Ini akan memakan waktu sesaat. Setelah ekspor selesai, berkas yang dihasilkan akan ditambahkan ke Drive';
	@override String get importRequested => 'Kamu telah meminta impor. Ini akan memakan waktu sesaat.';
	@override String get lists => 'Daftar';
	@override String get noLists => 'Kamu tidak memiliki daftar apapun';
	@override String get note => 'Catatan';
	@override String get notes => 'Catatan';
	@override String get following => 'Ikuti';
	@override String get followers => 'Pengikut';
	@override String get followsYou => 'Mengikuti kamu';
	@override String get createList => 'Buat daftar';
	@override String get manageLists => 'Sunting daftar';
	@override String get error => 'Galat';
	@override String get somethingHappened => 'Terjadi kesalahan';
	@override String get retry => 'Coba lagi';
	@override String get pageLoadError => 'Gagal memuat halaman.';
	@override String get pageLoadErrorDescription => 'Umumnya disebabkan jaringan atau tembolok peramban. Cobalah bersihkan tembolok peramban lalu tunggu sesaat sebelum mencoba kembali.';
	@override String get serverIsDead => 'Tidak ada respon dari peladen. Mohon tunggu dan coba beberapa saat lagi.';
	@override String get youShouldUpgradeClient => 'Untuk melihat halaman ini, mohon muat ulang untuk memutakhirkan klienmu.';
	@override String get enterListName => 'Masukkan nama daftar';
	@override String get privacy => 'Privasi';
	@override String get makeFollowManuallyApprove => 'Permintaan mengikuti butuh persetujuan';
	@override String get defaultNoteVisibility => 'Privasi bawaan catatan';
	@override String get follow => 'Ikuti';
	@override String get followRequest => 'Permintaan mengikuti';
	@override String get followRequests => 'Permintaan mengikuti';
	@override String get unfollow => 'Berhenti mengikuti';
	@override String get followRequestPending => 'Permintaan mengikuti yang menunggu';
	@override String get enterEmoji => 'Masukkan emoji';
	@override String get renote => 'Renote';
	@override String get unrenote => 'Hapus renote';
	@override String get renoted => 'Telah direnote';
	@override String renotedToX({required Object name}) => '${name} telah merenote.';
	@override String get cantRenote => 'Postingan ini tidak dapat direnote';
	@override String get cantReRenote => 'Renote tidak dapat direnote';
	@override String get quote => 'Kutip';
	@override String get inChannelRenote => 'Hanya renote dalam kanal';
	@override String get inChannelQuote => 'Hanya kutip dalam kanal';
	@override String get renoteToChannel => 'Renote ke kanal';
	@override String get renoteToOtherChannel => 'Renote ke kanal lainnya';
	@override String get pinnedNote => 'Catatan yang disematkan';
	@override String get pinned => 'Sematkan ke profil';
	@override String get you => 'Kamu';
	@override String get clickToShow => 'Klik untuk melihat';
	@override String get sensitive => 'Konten sensitif';
	@override String get add => 'Tambahkan';
	@override String get reaction => 'Reaksi';
	@override String get reactions => 'Reaksi';
	@override String get emojiPicker => 'Palet emoji';
	@override String get pinnedEmojisForReactionSettingDescription => 'Atur emoji yang akan disematkan dan ditampilkan saat memberi reaksi.';
	@override String get pinnedEmojisSettingDescription => 'Atur emoji yang akan disematkan dan ditampilkan saat melihat palet emoji';
	@override String get emojiPickerDisplay => 'Tampilan palet emoji';
	@override String get overwriteFromPinnedEmojisForReaction => 'Timpa dari pengaturan reaksi';
	@override String get overwriteFromPinnedEmojis => 'Timpa dari pengaturan umum';
	@override String get reactionSettingDescription2 => 'Geser untuk memindah urutan emoji, klik untuk menghapus, tekan "+" untuk menambahkan';
	@override String get rememberNoteVisibility => 'Ingat pengaturan visibilitas catatan';
	@override String get attachCancel => 'Hapus lampiran';
	@override String get deleteFile => 'Hapus berkas';
	@override String get markAsSensitive => 'Tandai sebagai konten sensitif';
	@override String get unmarkAsSensitive => 'Hapus tanda konten sensitif';
	@override String get enterFileName => 'Masukkan nama berkas';
	@override String get mute => 'Bisukan';
	@override String get unmute => 'Hapus bisukan';
	@override String get renoteMute => 'Matikan renote';
	@override String get renoteUnmute => 'Batal mematikan renote';
	@override String get block => 'Blokir';
	@override String get unblock => 'Buka blokir';
	@override String get suspend => 'Tangguhkan';
	@override String get unsuspend => 'Batalkan penangguhan';
	@override String get blockConfirm => 'Apakah kamu yakin ingin memblokir akun ini?';
	@override String get unblockConfirm => 'Apakah kamu yakin ingin membuka blokir akun ini?';
	@override String get suspendConfirm => 'Apakah kamu yakin ingin menangguhkan akun ini?';
	@override String get unsuspendConfirm => 'Apakah kamu yakin ingin membatalkan penangguhan akun ini?';
	@override String get selectList => 'Pilih daftar';
	@override String get editList => 'Sunting daftar';
	@override String get selectChannel => 'Pilih kanal';
	@override String get selectAntenna => 'Pilih Antena';
	@override String get selectClip => 'Pilih klip';
	@override String get editAntenna => 'Sunting antena';
	@override String get createAntenna => 'Membuat antena';
	@override String get selectWidget => 'Pilih gawit';
	@override String get editWidgets => 'Sunting gawit';
	@override String get editWidgetsExit => 'Selesai';
	@override String get customEmojis => 'Emoji kustom';
	@override String get emoji => 'Emoji';
	@override String get emojis => 'Emoji';
	@override String get emojiName => 'Nama emoji';
	@override String get emojiUrl => 'URL Emoji';
	@override String get addEmoji => 'Tambahkan emoji';
	@override String get settingGuide => 'Pengaturan rekomendasi';
	@override String get cacheRemoteFiles => 'Tembolokkan berkas dari instansi luar';
	@override String get cacheRemoteFilesDescription => 'Ketika pengaturan ini dinonaktifkan, berkas dari peladen luar akan dimuat secara langsung. Menonaktifkan ini akan mengurangi penggunaan penyimpanan peladen, namun dapat menyebabkan peningkatan lalu lintas bandwidth, karena keluku tidak dihasilkan.';
	@override String get youCanCleanRemoteFilesCache => 'Kamu dapat mengosongkan tembolok dengan mengeklik tombol 🗑️ pada layar manajemen berkas.';
	@override String get cacheRemoteSensitiveFiles => 'Tembolokkan berkas dari instansi luar';
	@override String get cacheRemoteSensitiveFilesDescription => 'Menonaktifkan pengaturan ini menyebabkan berkas sensitif dari instansi luar ditautkan secara langsung, bukan ditembolok.';
	@override String get flagAsBot => 'Atur akun ini sebagai Bot';
	@override String get flagAsBotDescription => 'Jika akun ini dikendalikan oleh program, tetapkanlah opsi ini. Jika diaktifkan, ini akan berfungsi sebagai tanda bagi pengembang lain untuk mencegah interaksi berantai dengan bot lain dan menyesuaikan sistem internal Misskey untuk memperlakukan akun ini sebagai bot.';
	@override String get flagAsCat => 'Atur akun ini sebagai kucing';
	@override String get flagAsCatDescription => 'Nyalakan tanda ini untuk menandai akun ini sebagai kucing.';
	@override String get flagShowTimelineReplies => 'Tampilkan balasan di lini masa';
	@override String get flagShowTimelineRepliesDescription => 'Menampilkan balasan pengguna dari catatan pengguna lain di lini masa apabila dinyalakan.';
	@override String get autoAcceptFollowed => 'Setujui otomatis permintaan mengikuti dari pengguna yang anda ikuti';
	@override String get addAccount => 'Tambahkan akun';
	@override String get reloadAccountsList => 'Muat ulang daftar akun';
	@override String get loginFailed => 'Gagal untuk masuk';
	@override String get showOnRemote => 'Lihat profil asli';
	@override String get continueOnRemote => 'Lihat di peladen asal';
	@override String get chooseServerOnMisskeyHub => 'Pilih peladen dari Misskey Hub';
	@override String get specifyServerHost => 'Tentukan domain peladen';
	@override String get inputHostName => 'Masukkan nama domain';
	@override String get general => 'Umum';
	@override String get wallpaper => 'Wallpaper';
	@override String get setWallpaper => 'Atur wallpaper';
	@override String get removeWallpaper => 'Hapus wallpaper';
	@override String searchWith({required Object q}) => 'Cari: ${q}';
	@override String get youHaveNoLists => 'Kamu tidak memiliki daftar apapun';
	@override String followConfirm({required Object name}) => 'Apakah kamu yakin ingin mengikuti ${name}?';
	@override String get proxyAccount => 'Akun proksi';
	@override String get proxyAccountDescription => 'Akun proksi merupakan sebuah akun yang bertindak sebagai pengikut instansi luar untuk pengguna dalam kondisi tertentu. Sebagai contoh, ketika pengguna menambahkan seorang pengguna instansi luar ke dalam daftar, aktivitas dari pengguna instansi luar tidak akan disampaikan ke instansi apabila tidak ada pengguna lokal yang mengikuti pengguna tersebut, dengan begitu akun proksilah yang akan mengikutinya.';
	@override String get host => 'Host';
	@override String get selectSelf => 'Pilih diri sendiri';
	@override String get selectUser => 'Pilih pengguna';
	@override String get recipient => 'Penerima';
	@override String get annotation => 'Keterangan konten';
	@override String get federation => 'Federasi';
	@override String get instances => 'Instansi';
	@override String get registeredAt => 'Terdaftar';
	@override String get latestRequestReceivedAt => 'Permintaan terakhir diterima pada';
	@override String get latestStatus => 'Status terakhir';
	@override String get storageUsage => 'Penggunaan penyimpanan';
	@override String get charts => 'Grafik';
	@override String get perHour => 'per Jam';
	@override String get perDay => 'per Hari';
	@override String get stopActivityDelivery => 'Berhenti mengirim aktivitas';
	@override String get blockThisInstance => 'Blokir instansi ini';
	@override String get silenceThisInstance => 'Senyapkan instansi ini';
	@override String get mediaSilenceThisInstance => 'Senyapkan media dari peladen ini';
	@override String get operations => 'Tindakan';
	@override String get software => 'Perangkat lunak';
	@override String get softwareName => 'Nama Perangkat Lunak';
	@override String get version => 'Versi';
	@override String get metadata => 'Metadata';
	@override String withNFiles({required Object n}) => '${n} berkas';
	@override String get monitor => 'Pantau';
	@override String get jobQueue => 'Antrian kerja';
	@override String get cpuAndMemory => 'CPU dan Memori';
	@override String get network => 'Jaringan';
	@override String get disk => 'Diska';
	@override String get instanceInfo => 'Informasi Instansi';
	@override String get statistics => 'Statistik';
	@override String get clearQueue => 'Bersihkan antrian';
	@override String get clearQueueConfirmTitle => 'Apakah kamu yakin ingin membersihkan antrian?';
	@override String get clearQueueConfirmText => 'Seluruh sisa catatan yang tidak tersampaikan di dalam antrian tidak akan difederasi. Biasanya operasi ini TIDAK dibutuhkan.';
	@override String get clearCachedFiles => 'Hapus tembolok';
	@override String get clearCachedFilesConfirm => 'Apakah kamu yakin ingin menghapus seluruh tembolok berkas instansi luar?';
	@override String get blockedInstances => 'Instansi terblokir';
	@override String get blockedInstancesDescription => 'Daftar nama host dari instansi yang diperlukan untuk diblokir. Instansi yang didaftarkan tidak akan dapat berkomunikasi dengan instansi ini.';
	@override String get silencedInstances => 'Instansi yang disenyapkan';
	@override String get silencedInstancesDescription => 'Daftar nama host dari peladen yang ingin anda senyapkan, dipisah dengan baris baru. Semua akun yang terdaftar di dalam peladen yang disebut akan dianggap disenyapkan, hanya dapat membuat permintaan mengikuti, dan didak dapat menyebut akun lokal jika tidak diikuti. Ini tidak akan mempengaruhi peladen terblokir.';
	@override String get mediaSilencedInstances => 'Peladen dengan media yang disenyapkan';
	@override String get mediaSilencedInstancesDescription => 'Masukkan nama host dari peladen yang ingin medianya dibisukan, dipisah dengan baris baru. Semua akun yang terdaftar di dalam peladen yang disebut akan dianggap sebagai akun sensitif, dan tidak dapat menggunakan emoji kustom. Ini tidak akan mempengaruhi peladen terblokir.';
	@override String get federationAllowedHosts => 'Peladen yang membolehkan federasi';
	@override String get federationAllowedHostsDescription => 'Cantumkan nama domain (hostname) peladen yang ingin anda perbolehkan untuk terdesentralisasi, dipisah dengan jeda baris.';
	@override String get muteAndBlock => 'Bisukan / Blokir';
	@override String get mutedUsers => 'Pengguna yang dibisukan';
	@override String get blockedUsers => 'Pengguna yang diblokir';
	@override String get noUsers => 'Tidak ada pengguna';
	@override String get editProfile => 'Sunting profil';
	@override String get noteDeleteConfirm => 'Apakah kamu yakin ingin menghapus catatan ini?';
	@override String get pinLimitExceeded => 'Kamu tidak dapat menyematkan catatan lagi';
	@override String get done => 'Selesai';
	@override String get processing => 'Memproses';
	@override String get preprocessing => 'Sedang mempersiapkan...';
	@override String get preview => 'Pratinjau';
	@override String get default_ => 'Bawaan';
	@override String defaultValueIs({required Object value}) => 'Bawaan: ${value}';
	@override String get noCustomEmojis => 'Tidak ada emoji kustom';
	@override String get noJobs => 'Tidak ada kerja';
	@override String get federating => 'memfederasi';
	@override String get blocked => 'Diblokir';
	@override String get suspended => 'Ditangguhkan';
	@override String get all => 'Semua';
	@override String get subscribing => 'Berlangganan';
	@override String get publishing => 'Sedang menyiarkan langsung';
	@override String get notResponding => 'Tidak ada respon';
	@override String get instanceFollowing => 'Mengikuti instansi';
	@override String get instanceFollowers => 'Pengikut instansi';
	@override String get instanceUsers => 'Pengguna pada instansi ini';
	@override String get changePassword => 'Ubah kata sandi';
	@override String get security => 'Keamanan';
	@override String get retypedNotMatch => 'Input tidak sama';
	@override String get currentPassword => 'Kata sandi saat ini';
	@override String get newPassword => 'Kata sandi baru';
	@override String get newPasswordRetype => 'Ulangi kata sandi baru';
	@override String get attachFile => 'Lampirkan berkas';
	@override String get more => 'Lainnya';
	@override String get featured => 'Sorotan';
	@override String get usernameOrUserId => 'Nama pengguna atau User ID';
	@override String get noSuchUser => 'Pengguna tidak ditemukan';
	@override String get lookup => 'Cari';
	@override String get announcements => 'Pengumuman';
	@override String get imageUrl => 'URL Gambar';
	@override String get remove => 'Hapus';
	@override String get removed => 'Telah dihapus';
	@override String removeAreYouSure({required Object x}) => 'Apakah kamu yakin ingin menghapus "${x}"?';
	@override String deleteAreYouSure({required Object x}) => 'Apakah kamu yakin ingin menghapus "${x}"?';
	@override String get resetAreYouSure => 'Yakin mau atur ulang?';
	@override String get areYouSure => 'Apakah kamu yakin?';
	@override String get saved => 'Telah disimpan';
	@override String get upload => 'Unggah';
	@override String get keepOriginalUploading => 'Simpan gambar asli';
	@override String get keepOriginalUploadingDescription => 'Simpan gambar yang diunggah sebagaimana gambar aslinya. Bila dimatikan, versi tampilan web akan dihasilkan pada saat diunggah.';
	@override String get fromDrive => 'Dari Drive';
	@override String get fromUrl => 'Dari URL';
	@override String get uploadFromUrl => 'Unggah dari URL';
	@override String get uploadFromUrlDescription => 'URL berkas yang ingin kamu unggah';
	@override String get uploadFromUrlRequested => 'Pengunggahan telah diminta';
	@override String get uploadFromUrlMayTakeTime => 'Membutuhkan beberapa waktu hingga pengunggahan selesai';
	@override String uploadNFiles({required Object n}) => 'Unggah berkas ${n}';
	@override String get explore => 'Jelajahi';
	@override String get messageRead => 'Telah dibaca';
	@override String get readAllChatMessages => 'Tandai semua pesan menjadi terbaca';
	@override String get noMoreHistory => 'Tidak ada sejarah lagi';
	@override String get startChat => 'Kirim pesan';
	@override String nUsersRead({required Object n}) => 'Dibaca oleh ${n}';
	@override String agreeTo({required Object x0}) => 'Saya setuju kepada ${x0}';
	@override String get agree => 'Setuju';
	@override String get agreeBelow => 'Saya setuju dengan di bawah ini';
	@override String get basicNotesBeforeCreateAccount => 'Catatan penting';
	@override String get termsOfService => 'Syarat dan ketentuan';
	@override String get start => 'Mulai';
	@override String get home => 'Beranda';
	@override String get remoteUserCaution => 'Informasi ini mungkin tidak mutakhir, karena pengguna ini berasal dari peladen instansi luar.';
	@override String get activity => 'Aktivitas';
	@override String get images => 'Gambar';
	@override String get image => 'Gambar';
	@override String get birthday => 'Tanggal lahir';
	@override String yearsOld({required Object age}) => '${age} tahun';
	@override String get registeredDate => 'Bergabung pada';
	@override String get location => 'Lokasi';
	@override String get theme => 'Tema';
	@override String get themeForLightMode => 'Tema untuk Mode Terang';
	@override String get themeForDarkMode => 'Tema untuk Mode Gelap';
	@override String get light => 'Terang';
	@override String get dark => 'Gelap';
	@override String get lightThemes => 'Tema Terang';
	@override String get darkThemes => 'Tema gelap';
	@override String get syncDeviceDarkMode => 'Sinkronkan mode gelap dengan pengaturan perangkat';
	@override String switchDarkModeManuallyWhenSyncEnabledConfirm({required Object x}) => '"${x}" sedang dinyalakan. Apa anda ingin untuk menghentikan sinkronisasi dan mengganti mode secara manual?';
	@override String get drive => 'Drive';
	@override String get fileName => 'Nama berkas';
	@override String get selectFile => 'Pilih berkas';
	@override String get selectFiles => 'Pilih berkas';
	@override String get selectFolder => 'Pilih folder';
	@override String get unselectFolder => 'Membatalkan seleksi folder';
	@override String get selectFolders => 'Pilih folder';
	@override String get fileNotSelected => 'Tidak ada berkas yang terpilih';
	@override String get renameFile => 'Ubah nama berkas';
	@override String get folderName => 'Nama folder';
	@override String get createFolder => 'Buat folder';
	@override String get renameFolder => 'Ubah nama folder';
	@override String get deleteFolder => 'Hapus folder';
	@override String get folder => 'Folder';
	@override String get addFile => 'Tambahkan berkas';
	@override String get showFile => 'Tampilkan berkas';
	@override String get emptyDrive => 'Drive kosong';
	@override String get emptyFolder => 'Folder kosong';
	@override String get dropHereToUpload => 'Lepas berkas di sini untuk diunggah';
	@override String get unableToDelete => 'Tidak dapat menghapus';
	@override String get inputNewFileName => 'Masukkan nama berkas yang baru';
	@override String get inputNewDescription => 'Masukkan keterangan disini';
	@override String get inputNewFolderName => 'Masukkan nama folder yang baru';
	@override String get circularReferenceFolder => 'Folder tujuan adalah subfolder dari folder yang ingin kamu pindahkan.';
	@override String get hasChildFilesOrFolders => 'Karena folder ini tidak kosong, maka tidak dapat dihapus.';
	@override String get uploadFolderDeletionConfirm => 'Folder ini ditujukan sebagai destinasi unggahan bawaan. Apabila dihapus, folder yang ditujukan akan dihapus dan berkas akan diunggah ke direktori root.';
	@override String get copyUrl => 'Salin tautan';
	@override String get rename => 'Ubah nama';
	@override String get avatar => 'Avatar';
	@override String get banner => 'Banner';
	@override String get displayOfSensitiveMedia => 'Tampilkan media NSFW';
	@override String get whenServerDisconnected => 'Ketika kehilangan koneksi dengan peladen';
	@override String get disconnectedFromServer => 'Terputus koneksi dari peladen';
	@override String get reload => 'Muat ulang';
	@override String get doNothing => 'Abaikan';
	@override String get reloadConfirm => 'Apakah kamu ingin memuat ulang lini masa?';
	@override String get watch => 'Tonton';
	@override String get unwatch => 'Batal tonton';
	@override String get accept => 'Terima';
	@override String get reject => 'Tolak';
	@override String get normal => 'Normal';
	@override String get instanceName => 'Nama instansi';
	@override String get instanceDescription => 'Tentang instansi';
	@override String get maintainerName => 'Pengelola';
	@override String get maintainerEmail => 'Surel pengelola';
	@override String get tosUrl => 'URL Syarat dan Ketentuan';
	@override String get thisYear => 'Tahun ini';
	@override String get thisMonth => 'Bulan ini';
	@override String get today => 'Hari ini';
	@override String dayX({required Object day}) => '${day}';
	@override String monthX({required Object month}) => '${month}';
	@override String yearX({required Object year}) => '${year}';
	@override String get pages => 'Halaman';
	@override String get integration => 'Integrasi';
	@override String get connectService => 'Sambungkan';
	@override String get disconnectService => 'Putuskan';
	@override String get enableLocalTimeline => 'Nyalakan lini masa lokal';
	@override String get enableGlobalTimeline => 'Nyalakan lini masa global';
	@override String get disablingTimelinesInfo => 'Admin dan Moderator akan selalu memiliki akses ke semua lini masa meskipun lini masa tersebut tidak diaktifkan.';
	@override String get registration => 'Pendaftaran';
	@override String get invite => 'Undang';
	@override String get driveCapacityPerLocalAccount => 'Kapasitas drive per pengguna lokal';
	@override String get driveCapacityPerRemoteAccount => 'Kapasitas drive per pengguna remote';
	@override String get inMb => 'dalam Megabytes';
	@override String get bannerUrl => 'URL Banner';
	@override String get backgroundImageUrl => 'URL Gambar latar';
	@override String get basicInfo => 'Informasi Umum';
	@override String get pinnedUsers => 'Pengguna yang disematkan';
	@override String get pinnedUsersDescription => 'Tuliskan satu nama pengguna dalam satu baris. Pengguna yang dituliskan disini akan disematkan dalam bilah "Jelajahi".';
	@override String get pinnedPages => 'Halaman yang disematkan';
	@override String get pinnedPagesDescription => 'Masukkan tautan dari halaman yang kamu ingin sematkan ke halaman utama dari instansi ini, dipisah dengan membuat baris baru.';
	@override String get pinnedClipId => 'ID dari klip yang disematkan';
	@override String get pinnedNotes => 'Catatan yang disematkan';
	@override String get hcaptcha => 'hCaptcha';
	@override String get enableHcaptcha => 'Nyalakan hCaptcha';
	@override String get hcaptchaSiteKey => 'Site Key';
	@override String get hcaptchaSecretKey => 'Secret Key';
	@override String get mcaptcha => 'mCaptcha';
	@override String get enableMcaptcha => 'Aktifkan mCaptcha';
	@override String get mcaptchaSiteKey => 'Site key';
	@override String get mcaptchaSecretKey => 'Secret Key';
	@override String get mcaptchaInstanceUrl => 'URL instansi mCaptcha';
	@override String get recaptcha => 'reCAPTCHA';
	@override String get enableRecaptcha => 'Nyalakan reCAPTCHA';
	@override String get recaptchaSiteKey => 'Site key';
	@override String get recaptchaSecretKey => 'Secret Key';
	@override String get turnstile => 'Turnstile';
	@override String get enableTurnstile => 'Nyalakan Turnstile';
	@override String get turnstileSiteKey => 'Site key';
	@override String get turnstileSecretKey => 'Secret Key';
	@override String get avoidMultiCaptchaConfirm => 'Menggunakan banyak Captcha dapat menyebabkan gangguan. Apakah kamu ingin untuk menonaktifkan Captcha yang lain? Kamu dapat membiarkan fitur ini tetap aktif dengan menekan tombol batal.';
	@override String get antennas => 'Antena';
	@override String get manageAntennas => 'Pengelola Antena';
	@override String get name => 'Nama';
	@override String get antennaSource => 'Sumber Antenna';
	@override String get antennaKeywords => 'Kata kunci yang diterima';
	@override String get antennaExcludeKeywords => 'Kata kunci yang dikecualikan';
	@override String get antennaExcludeBots => 'Kecualikan akun bot';
	@override String get antennaKeywordsDescription => 'Pisahkan dengan spasi untuk kondisi AND. Pisahkan dengan baris baru untuk kondisi OR.';
	@override String get notifyAntenna => 'Beritahu untuk catatan baru';
	@override String get withFileAntenna => 'Hanya tampilkan catatan dengan berkas yang dilampirkan';
	@override String get excludeNotesInSensitiveChannel => 'Kecualikan note dari kanal sensitif';
	@override String get enableServiceworker => 'Aktifkan ServiceWorker';
	@override String get antennaUsersDescription => 'Tuliskan satu nama pengguna per baris';
	@override String get caseSensitive => 'Peka huruf besar dan huruf kecil';
	@override String get withReplies => 'Termasuk balasan';
	@override String get connectedTo => 'Akun berikut terhubung';
	@override String get notesAndReplies => 'Catatan dan balasan';
	@override String get withFiles => 'Media';
	@override String get silence => 'Senyapkan';
	@override String get silenceConfirm => 'Apakah kamu yakin ingin menyenyapkan pengguna ini?';
	@override String get unsilence => 'Batalkan senyap';
	@override String get unsilenceConfirm => 'Apakah kamu ingin untuk batal menyenyapkan pengguna ini?';
	@override String get popularUsers => 'Pengguna populer';
	@override String get recentlyUpdatedUsers => 'Pengguna dengan aktivitas terkini';
	@override String get recentlyRegisteredUsers => 'Pengguna baru saja bergabung';
	@override String get recentlyDiscoveredUsers => 'Pengguna baru saja dilihat';
	@override String exploreUsersCount({required Object count}) => 'Terdapat ${count} pengguna';
	@override String get exploreFediverse => 'Jelajahi Fediverse';
	@override String get popularTags => 'Tag populer';
	@override String get userList => 'Daftar';
	@override String get about => 'Informasi';
	@override String get aboutMisskey => 'Tentang Misskey';
	@override String get administrator => 'Admin';
	@override String get token => 'Token';
	@override String get x2fa => 'Autentikasi 2-faktor';
	@override String get setupOf2fa => 'Atur autentikasi 2-faktor';
	@override String get totp => 'Aplikasi autentikator';
	@override String get totpDescription => 'Gunakan aplikasi autentikator untuk mendapatkan kata sandi sekali pakai';
	@override String get moderator => 'Moderator';
	@override String get moderation => 'Moderasi';
	@override String get moderationNote => 'Catatan moderasi';
	@override String get moderationNoteDescription => 'Anda dapat mengisi note yang hanya akan dibagikan diantara moderator.';
	@override String get addModerationNote => 'Tambahkan catatan moderasi';
	@override String get moderationLogs => 'Log moderasi';
	@override String nUsersMentioned({required Object n}) => '${n} pengguna disebut';
	@override String get securityKeyAndPasskey => 'Security key dan passkey';
	@override String get securityKey => 'Kunci keamanan';
	@override String get lastUsed => 'Terakhir digunakan';
	@override String lastUsedAt({required Object t}) => 'Penggunaan terakhir: ${t}';
	@override String get unregister => 'Batalkan pendaftaran';
	@override String get passwordLessLogin => 'Setel login tanpa kata sandi';
	@override String get passwordLessLoginDescription => 'Bolehkan masuk tanpa kata sandi dengan menggunakan hanya security-key atau passkey';
	@override String get resetPassword => 'Atur ulang kata sandi';
	@override String newPasswordIs({required Object password}) => 'Kata sandi baru adalah "${password}"';
	@override String get reduceUiAnimation => 'Kurangi animasi antarmuka';
	@override String get share => 'Bagikan';
	@override String get notFound => 'Tidak dapat ditemukan';
	@override String get notFoundDescription => 'Tidak ada halaman sesuai dengan URL yang ditentukan.';
	@override String get uploadFolder => 'Lokasi unggah folder bawaan';
	@override String get markAsReadAllNotifications => 'Tandai semua notifikasi telah dibaca';
	@override String get markAsReadAllUnreadNotes => 'Tandai semua catatan telah dibaca';
	@override String get markAsReadAllTalkMessages => 'Tandai semua pesan telah dibaca';
	@override String get help => 'Bantuan';
	@override String get inputMessageHere => 'Ketik pesan disini';
	@override String get close => 'Tutup';
	@override String get invites => 'Undangan';
	@override String get members => 'Anggota';
	@override String get transfer => 'Transfer';
	@override String get title => 'Judul';
	@override String get text => 'Teks';
	@override String get enable => 'Aktifkan';
	@override String get next => 'Selanjutnya';
	@override String get retype => 'Masukkan ulang';
	@override String noteOf({required Object user}) => 'Catatan milik ${user}';
	@override String get quoteAttached => 'Dikutip';
	@override String get quoteQuestion => 'Apakah kamu ingin menambahkan kutipan?';
	@override String get attachAsFileQuestion => 'Teks dalam papan klip terlalu panjang. Apakah kamu ingin melampirkannya sebagai berkas teks?';
	@override String get onlyOneFileCanBeAttached => 'Kamu hanya dapat melampirkan satu berkas ke dalam pesan';
	@override String get signinRequired => 'Silahkan mendaftar atau masuk sebelum melanjutkan';
	@override String get signinOrContinueOnRemote => 'Untuk melanjutkan, anda perlu berpindah peladen atau mendaftar / masuk ke peladen ini.';
	@override String get invitations => 'Undangan';
	@override String get invitationCode => 'Kode undangan';
	@override String get checking => 'Memeriksa';
	@override String get available => 'Tersedia';
	@override String get unavailable => 'Tidak tersedia';
	@override String get usernameInvalidFormat => 'Hanya dapat menerima karakter a-z, A-Z dan angka 0-9.';
	@override String get tooShort => 'Terlalu pendek';
	@override String get tooLong => 'Terlalu panjang';
	@override String get weakPassword => 'Kata sandi lemah';
	@override String get normalPassword => 'Kata sandi baik';
	@override String get strongPassword => 'Kata sandi kuat';
	@override String get passwordMatched => 'Kata sandi sama';
	@override String get passwordNotMatched => 'Kata sandi tidak sama';
	@override String signinWith({required Object x}) => 'Masuk dengan ${x}';
	@override String get signinFailed => 'Tidak dapat masuk. Nama pengguna atau kata sandi yang kamu masukkan salah.';
	@override String get or => 'atau';
	@override String get language => 'Bahasa';
	@override String get uiLanguage => 'Bahasa antarmuka pengguna';
	@override String aboutX({required Object x}) => 'Tentang ${x}';
	@override String get emojiStyle => 'Gaya emoji';
	@override String get native => 'Native';
	@override String get menuStyle => 'Gaya menu';
	@override String get style => 'Gaya';
	@override String get drawer => 'Drawer';
	@override String get popup => 'Pemunculan';
	@override String get showNoteActionsOnlyHover => 'Hanya tampilkan aksi catatan saat ditunjuk';
	@override String get showReactionsCount => 'Lihat jumlah reaksi dalam catatan';
	@override String get noHistory => 'Tidak ada riwayat';
	@override String get signinHistory => 'Riwayat masuk';
	@override String get enableAdvancedMfm => 'Nyalakan MFM tingkat lanjut';
	@override String get enableAnimatedMfm => 'Nyalakan animasi MFM';
	@override String get doing => 'Sedang berkerja...';
	@override String get category => 'Kategori';
	@override String get tags => 'Tandai';
	@override String get docSource => 'Sumber dari dokumen ini';
	@override String get createAccount => 'Buat akun';
	@override String get existingAccount => 'Akun yang ada';
	@override String get regenerate => 'Buat ulang';
	@override String get fontSize => 'Ukuran huruf';
	@override String get mediaListWithOneImageAppearance => 'Tinggi daftar media dengan satu gambar saja';
	@override String limitTo({required Object x}) => 'Batasi pada ${x}';
	@override String get showMediaListByGridInWideArea => 'Tampilkan daftar media berupa kisi-kisi ketika lebar tampilan menjadi luas';
	@override String get noFollowRequests => 'Kamu tidak memiliki permintaan mengikuti yang menunggu';
	@override String get openImageInNewTab => 'Buka gambar di tab baru';
	@override String get dashboard => 'Dasbor';
	@override String get local => 'Lokal';
	@override String get remote => 'Remote';
	@override String get total => 'Jumlah';
	@override String get weekOverWeekChanges => 'Mingguan';
	@override String get dayOverDayChanges => 'Harian';
	@override String get appearance => 'Tampilan';
	@override String get clientSettings => 'Pengaturan Klien';
	@override String get accountSettings => 'Pengaturan Akun';
	@override String get promotion => 'Promosi';
	@override String get promote => 'Promosikan';
	@override String get numberOfDays => 'Jumlah hari';
	@override String get hideThisNote => 'Sembunyikan catatan ini';
	@override String get showFeaturedNotesInTimeline => 'Tampilkan catatan yang diunggulkan di lini masa';
	@override String get objectStorage => 'Object Storage';
	@override String get useObjectStorage => 'Gunakan object storage';
	@override String get objectStorageBaseUrl => 'Base URL';
	@override String get objectStorageBaseUrlDesc => 'Prefix URL digunakan untuk mengonstruksi URL ke object (media) referencing. Tentukan URL jika kamu menggunakan CDN atau Proxy. Jika tidak, tentukan alamat yang dapat diakses secara publik sesuai dengan panduan dari layanan yang akan kamu gunakan. Contohnya: \'https://<bucket>.s3.amazonaws.com\' untuk AWS S3, dan \'https://storage.googleapis.com/<bucket>\' untuk GCS.';
	@override String get objectStorageBucket => 'Bucket';
	@override String get objectStorageBucketDesc => 'Mohon tentukan nama bucket yang digunakan pada layanan yang telah dikonfigurasi.';
	@override String get objectStoragePrefix => 'Prefix';
	@override String get objectStoragePrefixDesc => 'Berkas tidak akan disimpan dalam direktori dari prefix ini.';
	@override String get objectStorageEndpoint => 'Endpoint';
	@override String get objectStorageEndpointDesc => 'Kosongkan bagian ini jika kamu menggunakan AWS S3, jika tidak tentukan endpoint sebagai \'<host>\' atau \'<host>:<port>\' sesuai dengan panduan dari layanan yang akan kamu gunakan.';
	@override String get objectStorageRegion => 'Region';
	@override String get objectStorageRegionDesc => 'Tentukan region seperti \'xx-east-1\'. Jika layanan kamu tidak memiliki perbedaan mengenai region, kosongkan saja atau isi dengan \'us-east-1\'.';
	@override String get objectStorageUseSSL => 'Gunakan SSL';
	@override String get objectStorageUseSSLDesc => 'Matikan ini jika kamu tidak akan menggunakan HTTPS untuk koneksi API';
	@override String get objectStorageUseProxy => 'Hubungkan melalui Proxy';
	@override String get objectStorageUseProxyDesc => 'Matikan ini jika kamu tidak akan menggunakan Proxy untuk koneksi ObjectStorage';
	@override String get objectStorageSetPublicRead => 'Setel "public-read" disaat mengunggah';
	@override String get s3ForcePathStyleDesc => 'Jika s3ForcePathStyle dinyalakan, nama bucket harus dimasukkan dalam path URL dan bukan URL nama host tersebut. Kamu perlu menyalakan pengaturan ini jika menggunakan layanan seperti instansi Minio yang self-hosted.';
	@override String get serverLogs => 'Log Peladen';
	@override String get deleteAll => 'Hapus semua';
	@override String get showFixedPostForm => 'Tampilkan form posting di atas lini masa';
	@override String get showFixedPostFormInChannel => 'Tampilkan form posting di atas lini masa (Kanal)';
	@override String get withRepliesByDefaultForNewlyFollowed => 'Termasuk balasan dari pengguna baru yang diikuti pada lini masa secara bawaan';
	@override String get newNoteRecived => 'Kamu mendapat catatan baru';
	@override String get newNote => 'Note baru';
	@override String get sounds => 'Bunyi';
	@override String get sound => 'Bunyi';
	@override String get notificationSoundSettings => 'Pengaturan suara notifikasi';
	@override String get listen => 'Dengarkan';
	@override String get none => 'Tidak ada';
	@override String get showInPage => 'Tampilkan di halaman';
	@override String get popout => 'Pop-out';
	@override String get volume => 'Volume';
	@override String get masterVolume => 'Master volume';
	@override String get notUseSound => 'Tidak ada keluaran suara';
	@override String get useSoundOnlyWhenActive => 'Hanya keluarkan suara jika Misskey sedang aktif';
	@override String get details => 'Selengkapnya';
	@override String get renoteDetails => 'Rincian renote';
	@override String get chooseEmoji => 'Pilih emoji';
	@override String get unableToProcess => 'Operasi tersebut tidak dapat diselesaikan.';
	@override String get recentUsed => 'Baru saja digunakan';
	@override String get install => 'Pasang';
	@override String get uninstall => 'Copot pemasangan';
	@override String get installedApps => 'Aplikasi yang diijinkan';
	@override String get nothing => 'Tidak ada sama sekali disini';
	@override String get installedDate => 'Diijinkan';
	@override String get lastUsedDate => 'Terakhir digunakan';
	@override String get state => 'Kondisi';
	@override String get sort => 'Urutkan';
	@override String get ascendingOrder => 'Urutkan naik';
	@override String get descendingOrder => 'Urutkan menurun';
	@override String get scratchpad => 'Scratchpad';
	@override String get scratchpadDescription => 'Scratchpad menyediakan lingkungan eksperimen untuk AiScript. Kamu  bisa menulis, mengeksuksi, serta mengecek hasil yang berinteraksi dengan Misskey.';
	@override String get uiInspector => 'Inspektor UI';
	@override String get uiInspectorDescription => 'Anda dapat melihat peladen komponen UI di memori. Komponen UI akan dibuat oleh fungsi UI:C.';
	@override String get output => 'Keluaran';
	@override String get script => 'Script';
	@override String get disablePagesScript => 'Nonaktifkan script pada halaman';
	@override String get updateRemoteUser => 'Perbaharui informasi pengguna instansi luar';
	@override String get unsetMfa => 'Cabut autentikasi dua faktor';
	@override String get unsetMfaConfirm => 'Ingin mencabut autentikasi dua faktor? ';
	@override String get unsetUserAvatar => 'Hapus avatar';
	@override String get unsetUserAvatarConfirm => 'Apakah kamu yakin ingin menghapus avatar?';
	@override String get unsetUserBanner => 'Hapus banner';
	@override String get unsetUserBannerConfirm => 'Apakah kamu yakin ingin menghapus banner?';
	@override String get deleteAllFiles => 'Hapus semua berkas';
	@override String get deleteAllFilesConfirm => 'Apakah kamu yakin ingin menghapus semua berkas?';
	@override String get removeAllFollowing => 'Batalkan mengikuti semua pengguna';
	@override String removeAllFollowingDescription({required Object host}) => 'Batal mengikuti semua akun dari ${host}. Mohon jalankan ini ketika instansi sudah tidak ada lagi.';
	@override String get userSuspended => 'Pengguna ini telah ditangguhkan';
	@override String get userSilenced => 'Pengguna ini telah disenyapkan.';
	@override String get yourAccountSuspendedTitle => 'Akun ini ditangguhkan';
	@override String get yourAccountSuspendedDescription => 'Akun ini ditangguhkan karena melanggar ketentuan penggunaan layanan peladen atau semacamnya. Hubungi admin apabila ingin mengetahui alasan lebih lanjut. Mohon untuk tidak membuat akun baru.';
	@override String get tokenRevoked => 'Token tidak valid';
	@override String get tokenRevokedDescription => 'Token ini telah kedaluwarsa. Mohon masuk lagi.';
	@override String get accountDeleted => 'Akun telah dihapus';
	@override String get accountDeletedDescription => 'Akun ini telah dihapus.';
	@override String get menu => 'Menu';
	@override String get divider => 'Pembagi';
	@override String get addItem => 'Tambahkan item';
	@override String get rearrange => 'Tata ulang';
	@override String get relays => 'Relay';
	@override String get addRelay => 'Tambahkan relay';
	@override String get inboxUrl => 'URL Kotak masuk';
	@override String get addedRelays => 'Relay yang ditambahkan';
	@override String get serviceworkerInfo => 'Harus diaktifkan untuk notifikasi dorong.';
	@override String get deletedNote => 'Catatan yang dihapus';
	@override String get invisibleNote => 'Catatan yang disembunyikan';
	@override String get enableInfiniteScroll => 'Aktifkan gulir tak terbatas';
	@override String get visibility => 'Visibilitas';
	@override String get poll => 'Angket';
	@override String get useCw => 'Sembunyikan konten';
	@override String get enablePlayer => 'Buka pemutar video';
	@override String get disablePlayer => 'Tutup pemutar video';
	@override String get expandTweet => 'Perluas utas';
	@override String get themeEditor => 'Penyunting tema';
	@override String get description => 'Deskripsi';
	@override String get describeFile => 'Tambahkan keterangan';
	@override String get enterFileDescription => 'Masukkan keterangan';
	@override String get author => 'Pembuat';
	@override String get leaveConfirm => 'Ada perubahan yang belum disimpan. Apakah kamu ingin membuangnya?';
	@override String get manage => 'Manajemen';
	@override String get plugins => 'Plugin';
	@override String get preferencesBackups => 'Aturan pencadangan';
	@override String get deck => 'Dek';
	@override String get undeck => 'Keluar dari dek';
	@override String get useBlurEffectForModal => 'Gunakan efek buram untuk modal';
	@override String get useFullReactionPicker => 'Gunakan pemilih reaksi ukuran penuh';
	@override String get width => 'Lebar';
	@override String get height => 'Tinggi';
	@override String get large => 'Besar';
	@override String get medium => 'Sedang';
	@override String get small => 'Kecil';
	@override String get generateAccessToken => 'Buat token akses';
	@override String get permission => 'Izin';
	@override String get adminPermission => 'Wewenang Izin Admin';
	@override String get enableAll => 'Aktifkan semua';
	@override String get disableAll => 'Nonaktifkan semua';
	@override String get tokenRequested => 'Berikan ijin akses ke akun';
	@override String get pluginTokenRequestedDescription => 'Plugin ini dapat menggunakan setelan ijin disini.';
	@override String get notificationType => 'Jenis notifikasi';
	@override String get edit => 'Sunting';
	@override String get emailServer => 'Peladen surel';
	@override String get enableEmail => 'Nyalakan distribusi surel';
	@override String get emailConfigInfo => 'Digunakan untuk mengonfirmasi surel kamu disaat mendaftar dan lupa kata sandi';
	@override String get email => 'Surel';
	@override String get emailAddress => 'Alamat surel';
	@override String get smtpConfig => 'Konfigurasi peladen SMTP';
	@override String get smtpHost => 'Host';
	@override String get smtpPort => 'Port';
	@override String get smtpUser => 'Nama Pengguna';
	@override String get smtpPass => 'Kata sandi';
	@override String get emptyToDisableSmtpAuth => 'Kosongkan nama pengguna dan kata sandi untuk menonaktifkan verifikasi SMTP';
	@override String get smtpSecure => 'Gunakan SSL/TLS implisit untuk koneksi SMTP';
	@override String get smtpSecureInfo => 'Matikan ini ketika menggunakan STARTTLS';
	@override String get testEmail => 'Tes pengiriman surel';
	@override String get wordMute => 'Bisukan kata';
	@override String get wordMuteDescription => 'Minimalkan note yang mengandung kata atau frasa yang dicantumkan. Note yang terminimkan dapat ditampilkan setelah note tersebut diklik.';
	@override String get hardWordMute => 'Pembisuan kata keras';
	@override String get showMutedWord => 'Tampilkan kata yang dibisukan';
	@override String get hardWordMuteDescription => 'Sembunyikan note yang mengandung kata atau frasa yang dicantumkan. Berbeda dengan pembisuan kata, note tersebut akan disembunyikan sepenuhnya dari tampilan.';
	@override String get regexpError => 'Kesalahan ekspresi reguler';
	@override String regexpErrorDescription({required Object line, required Object tab}) => 'Galat terjadi pada baris ${line} ekspresi reguler dari ${tab} kata yang dibisukan:';
	@override String get instanceMute => 'Bisukan instansi';
	@override String userSaysSomething({required Object name}) => '${name} mengatakan sesuatu';
	@override String userSaysSomethingAbout({required Object name, required Object word}) => '${name} menyebutkan sesuatu tentang "${word}"';
	@override String get makeActive => 'Aktifkan';
	@override String get display => 'Tampilkan';
	@override String get copy => 'Salin';
	@override String get copiedToClipboard => 'Disalin ke papan klip';
	@override String get metrics => 'Metrik';
	@override String get overview => 'Ikhtisar';
	@override String get logs => 'Log';
	@override String get delayed => 'Terlambat';
	@override String get database => 'Basis data';
	@override String get channel => 'Kanal';
	@override String get create => 'Buat';
	@override String get notificationSetting => 'Pengaturan Notifikasi';
	@override String get notificationSettingDesc => 'Pilih tipe notifikasi untuk ditampilkan';
	@override String get useGlobalSetting => 'Gunakan setelan global';
	@override String get useGlobalSettingDesc => 'Jika dinyalakan, setelan notifikasi akun kamu akan digunakan. Jika dimatikan, pengaturan secara individu dapat dibuat.';
	@override String get other => 'Lainnya';
	@override String get regenerateLoginToken => 'Perbarui token login';
	@override String get regenerateLoginTokenDescription => 'Perbarui token yang digunakan secara internal saat login. Normalnya aksi ini tidak diperlukan. Jika diperbarui, semua perangkat akan dilogout.';
	@override String get theKeywordWhenSearchingForCustomEmoji => 'Kata kunci ini digunakan untuk mencari emoji kustom yang dicari.';
	@override String get setMultipleBySeparatingWithSpace => 'Kamu dapat menyetel banyak dengan memisahkannya menggunakan spasi.';
	@override String get fileIdOrUrl => 'File-ID atau URL';
	@override String get behavior => 'Perilaku';
	@override String get sample => 'Contoh';
	@override String get abuseReports => 'Laporkan';
	@override String get reportAbuse => 'Laporkan';
	@override String get reportAbuseRenote => 'Laporkan renote';
	@override String reportAbuseOf({required Object name}) => 'Laporkan ${name}';
	@override String get fillAbuseReportDescription => 'Mohon isi rincian laporan. Jika laporan ini mengenai catatan yang spesifik, mohon lampirkan serta URL catatan tersebut.';
	@override String get abuseReported => 'Laporan kamu telah dikirimkan. Terima kasih.';
	@override String get reporter => 'Pelapor';
	@override String get reporteeOrigin => 'Yang dilaporkan';
	@override String get reporterOrigin => 'Pelapor';
	@override String get send => 'Kirim';
	@override String get openInNewTab => 'Buka di tab baru';
	@override String get openInSideView => 'Buka di tampilan samping';
	@override String get defaultNavigationBehaviour => 'Navigasi bawaan';
	@override String get editTheseSettingsMayBreakAccount => 'Menyunting pengaturan ini memiliki kemungkinan untuk merusak akun kamu.';
	@override String get instanceTicker => 'Informasi pengguna pada instansi';
	@override String waitingFor({required Object x}) => 'Menunggu untuk ${x}';
	@override String get random => 'Acak';
	@override String get system => 'Sistem';
	@override String get switchUi => 'Ubah UI';
	@override String get desktop => 'Desktop';
	@override String get clip => 'Klip';
	@override String get createNew => 'Buat baru';
	@override String get optional => 'Opsional';
	@override String get createNewClip => 'Buat klip baru';
	@override String get unclip => 'Batalkan klip';
	@override String confirmToUnclipAlreadyClippedNote({required Object name}) => 'Catatan ini sudah disertakan di klip "${name}". Yakin ingin membatalkan catatan dari klip ini?';
	@override String get removeFromAntenna => 'Hapus dari antena ini';
	@override String removeNoteFromAntennaConfirm({required Object name}) => 'Apa anda yakin ingin menghapus note dari ${name} ini?';
	@override String get public => 'Publik';
	@override String get private => 'Tersembunyi';
	@override String i18nInfo({required Object link}) => 'Misskey diterjemahkan ke dalam banyak bahasa oleh sukarelawan. Kamu juga dapat ikut membantu menerjemahkannya di ${link}.';
	@override String get manageAccessTokens => 'Kelola token akses';
	@override String get accountInfo => 'Informasi akun';
	@override String get notesCount => 'Jumlah catatan';
	@override String get repliesCount => 'Jumlah balasan terkirim';
	@override String get renotesCount => 'Jumlah renote terkirim';
	@override String get repliedCount => 'Jumlah balasan diterima';
	@override String get renotedCount => 'Jumlah renote diterima';
	@override String get followingCount => 'Jumlah akun yang diikuti';
	@override String get followersCount => 'Jumlah pengikut';
	@override String get sentReactionsCount => 'Jumlah reaksi yang terkirim';
	@override String get receivedReactionsCount => 'Jumlah reaksi yang diterima';
	@override String get pollVotesCount => 'Jumlah suara yang terkirim';
	@override String get pollVotedCount => 'Jumlah suara yang diterima dalam angket';
	@override String get yes => 'Iya';
	@override String get no => 'Tidak';
	@override String get driveFilesCount => 'Jumlah berkas drive';
	@override String get driveUsage => 'Penggunaan ruang penyimpanan drive';
	@override String get noCrawle => 'Tolak pengindeksan perayap web';
	@override String get noCrawleDescription => 'Meminta mesin pencari untuk tidak mengindeks halaman profil kamu, catatan, Halaman, dll.';
	@override String get lockedAccountInfo => 'Kecuali kamu menyetel visibilitas catatan milikmu ke "Hanya pengikut", catatan milikmu akan dapat dilihat oleh siapa saja, bahkan jika kamu memerlukan pengikut untuk disetujui secara manual.';
	@override String get alwaysMarkSensitive => 'Tandai media dalam catatan sebagai media sensitif';
	@override String get loadRawImages => 'Tampilkan lampiran gambar secara penuh daripada thumbnail';
	@override String get disableShowingAnimatedImages => 'Jangan mainkan gambar bergerak';
	@override String get disableShowingAnimatedImages_caption => 'Jika gambar bergerak tidak terputar bahkan setelah pengaturan ini dinonaktifkan, bisa jadi ini karena pengaturan aksesibilitas dari peramban atau Sistem Operasi, pengaturan hemat daya, atau hal-hal terkait lainnya.';
	@override String get highlightSensitiveMedia => 'Sorot media sensitif';
	@override String get verificationEmailSent => 'Surel verifikasi telah dikirimkan. Mohon akses tautan yang telah disertakan untuk menyelesaikan verifikasi.';
	@override String get notSet => 'Tidak disetel';
	@override String get emailVerified => 'Surel telah diverifikasi';
	@override String get noteFavoritesCount => 'Jumlah catatan yang difavoritkan';
	@override String get pageLikesCount => 'Jumlah suka yang diterima Halaman';
	@override String get pageLikedCount => 'Jumlah Halaman yang disukai';
	@override String get contact => 'Kontak';
	@override String get useSystemFont => 'Gunakan font bawaan sistem operasi';
	@override String get clips => 'Klip';
	@override String get experimentalFeatures => 'Fitur eksperimental';
	@override String get experimental => 'Eksperimental';
	@override String get thisIsExperimentalFeature => 'Fitur ini eksperimental. Fungsionalitas dari fitur ini dapat berubah sewaktu-waktu dan mungkin tidak bekerja sesuai semestinya.';
	@override String get developer => 'Pengembang';
	@override String get makeExplorable => 'Buat akun tampil di "Jelajahi"';
	@override String get makeExplorableDescription => 'Jika kamu mematikan ini, akun kamu tidak akan muncul di menu "Jelajahi"';
	@override String get duplicate => 'Duplikat';
	@override String get left => 'Kiri';
	@override String get center => 'Tengah';
	@override String get wide => 'Lebar';
	@override String get narrow => 'Sempit';
	@override String get reloadToApplySetting => 'Pengaturan ini akan diterapkan saat memuat halaman kembali. Apakah kamu ingin memuat halaman kembali sekarang?';
	@override String get needReloadToApply => 'Pengaturan ini hanya akan diterapkan setelah memuat ulang halaman.';
	@override String get needToRestartServerToApply => 'Perlu memulai ulang Misskey untuk memunculkan pengubahan.';
	@override String get showTitlebar => 'Tampilkan bilah judul';
	@override String get clearCache => 'Hapus tembolok';
	@override String onlineUsersCount({required Object n}) => '${n} orang sedang daring';
	@override String nUsers({required Object n}) => '${n} Pengguna';
	@override String nNotes({required Object n}) => '${n} Catatan';
	@override String get sendErrorReports => 'Kirim laporan kesalahan';
	@override String get sendErrorReportsDescription => 'Ketika dinyalakan, informasi kesalahan rinci akan dibagikan dengan Misskey ketika masalah terjadi, hal ini untuk membantu kualitas Misskey. Fitur ini memungkinkan memuat informasi seperti sistem operasi yang kamu gunakan dan versinya, aplikasi peramban yang kamu gunakan, riwayat aktivitas kamu, dll.';
	@override String get myTheme => 'Tema saya';
	@override String get backgroundColor => 'Latar Belakang';
	@override String get accentColor => 'Aksen';
	@override String get textColor => 'Teks';
	@override String get saveAs => 'Simpan sebagai…';
	@override String get advanced => 'Tingkat lanjut';
	@override String get advancedSettings => 'Pengaturan Lanjut';
	@override String get value => 'Nilai';
	@override String get createdAt => 'Dibuat pada';
	@override String get updatedAt => 'Diperbarui pada';
	@override String get saveConfirm => 'Simpan perubahan?';
	@override String get deleteConfirm => 'Yakin hapus?';
	@override String get invalidValue => 'Nilai tidak valid.';
	@override String get registry => 'Registri';
	@override String get closeAccount => 'Tutup akun';
	@override String get currentVersion => 'Versi saat ini';
	@override String get latestVersion => 'Versi terkini';
	@override String get youAreRunningUpToDateClient => 'Kamu menggunakan versi terkini dari klienmu.';
	@override String get newVersionOfClientAvailable => 'Versi terbaru dari klien kamu telah tersedia.';
	@override String get usageAmount => 'Penggunaan';
	@override String get capacity => 'Kapasitas';
	@override String get inUse => 'Digunakan';
	@override String get editCode => 'Sunting kode';
	@override String get apply => 'Terapkan';
	@override String get receiveAnnouncementFromInstance => 'Terima pengumuman dari instansi ini';
	@override String get emailNotification => 'Notifikasi surel';
	@override String get publish => 'Terbitkan';
	@override String get inChannelSearch => 'Cari di kanal';
	@override String get useReactionPickerForContextMenu => 'Buka pemilih reaksi dengan klik-kanan';
	@override String typingUsers({required Object users}) => '${users} sedang mengetik...';
	@override String get jumpToSpecifiedDate => 'Loncat ke tanggal spesifik';
	@override String get showingPastTimeline => 'Sedang menampilkan lini masa lama';
	@override String get clear => 'Bersihkan';
	@override String get markAllAsRead => 'Tandai semua telah dibaca';
	@override String get goBack => 'Kembali';
	@override String get unlikeConfirm => 'Yakin ingin hapus sukamu?';
	@override String get fullView => 'Tampilan penuh';
	@override String get quitFullView => 'Keluar tampilan penuh';
	@override String get addDescription => 'Tambahkan deskripsi';
	@override String get userPagePinTip => 'Kamu dapat membuat catatan untuk ditampilkan disini dengan memilih "Sematkan ke profil" dari menu pada catatan individu.';
	@override String get notSpecifiedMentionWarning => 'Catatan ini mengandung sebutan dari pengguna yang tidak dimuat sebagai penerima';
	@override String get info => 'Informasi';
	@override String get userInfo => 'Informasi pengguna';
	@override String get unknown => 'Tidak diketahui';
	@override String get onlineStatus => 'Status daring';
	@override String get hideOnlineStatus => 'Sembunyikan status daring';
	@override String get hideOnlineStatusDescription => 'Menyembunyikan status daring kamu akan mengurangi kenyamanan untuk beberapa fungsi, seperti contohnya pencarian.';
	@override String get online => 'Daring';
	@override String get active => 'Aktif';
	@override String get offline => 'Luring';
	@override String get notRecommended => 'Tidak disarankan';
	@override String get botProtection => 'Perlindungan Bot';
	@override String get instanceBlocking => 'Instansi yang diblokir';
	@override String get selectAccount => 'Pilih akun';
	@override String get switchAccount => 'Ganti akun';
	@override String get enabled => 'Aktif';
	@override String get disabled => 'Nonaktif';
	@override String get quickAction => 'Aksi cepat';
	@override String get user => 'Pengguna';
	@override String get administration => 'Manajemen';
	@override String get accounts => 'Akun';
	@override String get switch_ => 'Beralih';
	@override String get noMaintainerInformationWarning => 'Informasi pengelola belum disetel.';
	@override String get noInquiryUrlWarning => 'URL kontak belum diatur';
	@override String get noBotProtectionWarning => 'Proteksi bot belum disetel.';
	@override String get configure => 'Setel';
	@override String get postToGallery => 'Posting ke galeri';
	@override String get postToHashtag => 'Catat ke tagar ini';
	@override String get gallery => 'Galeri';
	@override String get recentPosts => 'Postingan terbaru';
	@override String get popularPosts => 'Postingan populer';
	@override String get shareWithNote => 'Bagikan dengan catatan';
	@override String get ads => 'Iklan';
	@override String get expiration => 'Batas akhir';
	@override String get startingperiod => 'Mulai';
	@override String get memo => 'Memo';
	@override String get priority => 'Prioritas';
	@override String get high => 'Tinggi';
	@override String get middle => 'Sedang';
	@override String get low => 'Rendah';
	@override String get emailNotConfiguredWarning => 'Alamat surel tidak disetel.';
	@override String get ratio => 'Rasio';
	@override String get previewNoteText => 'Tampilkan pratinjau';
	@override String get customCss => 'Custom CSS';
	@override String get customCssWarn => 'Pengaturan ini seharusnya digunakan jika kamu tahu cara kerjanya. Memasukkan nilai yang tidak tepat dapat menyebabkan klien tidak berfungsi semestinya.';
	@override String get global => 'Global';
	@override String get squareAvatars => 'Tampilkan avatar sebagai persegi';
	@override String get sent => 'Kirim';
	@override String get received => 'Diterima';
	@override String get searchResult => 'Hasil Penelusuran';
	@override String get hashtags => 'Tagar';
	@override String get troubleshooting => 'Penyelesaian Masalah';
	@override String get useBlurEffect => 'Gunakan efek blur pada antarmuka';
	@override String get learnMore => 'Pelajari lebih lanjut';
	@override String get misskeyUpdated => 'Misskey telah dimutakhirkan!';
	@override String get whatIsNew => 'Lihat perubahan pemutakhiran';
	@override String get translate => 'Terjemahkan';
	@override String translatedFrom({required Object x}) => 'Terjemahkan dari ${x}';
	@override String get accountDeletionInProgress => 'Penghapusan akun sedang dalam proses';
	@override String get usernameInfo => 'Nama yang mengidentifikasikan akun kamu dari yang lain pada peladen ini. Kamu dapat menggunakan alfabet (a~z, A~Z), digit (0~9) atau garis bawah (_). Username tidak dapat diubah setelahnya.';
	@override String get aiChanMode => 'Mode Ai';
	@override String get devMode => 'Mode pengembang';
	@override String get keepCw => 'Biarkan peringatan konten';
	@override String get pubSub => 'Akun Pub/Sub';
	@override String get lastCommunication => 'Komunikasi terakhir';
	@override String get resolved => 'Selesai';
	@override String get unresolved => 'Belum selesai';
	@override String get breakFollow => 'Hapus pengikut';
	@override String get breakFollowConfirm => 'Yakin untuk menghapus pengikut ini?';
	@override String get itsOn => 'Aktif';
	@override String get itsOff => 'Nonaktif';
	@override String get on => 'Nyala';
	@override String get off => 'Mati';
	@override String get emailRequiredForSignup => 'Membutuhkan alamat surel untuk mendaftar';
	@override String get unread => 'Belum dibaca';
	@override String get filter => 'Saring';
	@override String get controlPanel => 'Panel kendali';
	@override String get manageAccounts => 'Kelola Akun';
	@override String get makeReactionsPublic => 'Tampilkan riwayat reaksi ke publik';
	@override String get makeReactionsPublicDescription => 'Pengaturan ini akan membuat daftar dari semua reaksi masa lalu kamu ditampilkan secara publik.';
	@override String get classic => 'Klasik';
	@override String get muteThread => 'Bisukan thread';
	@override String get unmuteThread => 'Suarakan thread';
	@override String get followingVisibility => 'Visibilitas mengikuti';
	@override String get followersVisibility => 'Visibilitas pengikut';
	@override String get continueThread => 'Lihat lanjutan thread';
	@override String get deleteAccountConfirm => 'Akun akan dihapus. Apakah kamu yakin?';
	@override String get incorrectPassword => 'Kata sandi salah.';
	@override String get incorrectTotp => 'Password sekali pakai salah dimasukkan atau sudah kadaluarsa.';
	@override String voteConfirm({required Object choice}) => 'Konfirmasi suara kamu untuk (${choice})？';
	@override String get hide => 'Sembunyikan';
	@override String get useDrawerReactionPickerForMobile => 'Tampilkan bilah reaksi sebagai laci di ponsel';
	@override String welcomeBackWithName({required Object name}) => 'Selamat datang kembali, ${name}.';
	@override String clickToFinishEmailVerification({required Object ok}) => 'Mohon klik [${ok}] untuk menyelesaikan verifikasi email.';
	@override String get overridedDeviceKind => 'Tipe perangkat';
	@override String get smartphone => 'Ponsel';
	@override String get tablet => 'Tablet';
	@override String get auto => 'Otomatis';
	@override String get themeColor => 'Warna Tema';
	@override String get size => 'Ukuran';
	@override String get numberOfColumn => 'Jumlah per kolom';
	@override String get searchByGoogle => 'Penelusuran';
	@override String get instanceDefaultLightTheme => 'Bawaan instan tema terang';
	@override String get instanceDefaultDarkTheme => 'Bawaan instan tema gelap';
	@override String get instanceDefaultThemeDescription => 'Masukkan kode tema di format obyek.';
	@override String get mutePeriod => 'Batas waktu bisu';
	@override String get period => 'Batas akhir';
	@override String get indefinitely => 'Selamanya';
	@override String get tenMinutes => '10 Menit';
	@override String get oneHour => '1 Jam';
	@override String get oneDay => '1 Hari';
	@override String get oneWeek => '1 Bulan';
	@override String get oneMonth => 'satu bulan';
	@override String get threeMonths => '3 bulan';
	@override String get oneYear => '1 tahun';
	@override String get threeDays => '3 hari';
	@override String get reflectMayTakeTime => 'Mungkin perlu beberapa saat untuk dicerminkan.';
	@override String get failedToFetchAccountInformation => 'Gagal untuk mendapatkan informasi akun';
	@override String get rateLimitExceeded => 'Batas sudah terlampaui';
	@override String get cropImage => 'potong gambar';
	@override String get cropImageAsk => 'Ingin memotong gambar?';
	@override String get cropYes => 'Potong';
	@override String get cropNo => 'Gunakan apa adanya';
	@override String get file => 'Berkas';
	@override String recentNHours({required Object n}) => '${n} jam terakhir';
	@override String recentNDays({required Object n}) => '${n} hari terakhir';
	@override String get noEmailServerWarning => 'Mail Server tidak disetel.';
	@override String get thereIsUnresolvedAbuseReportWarning => 'Ada laporan yang belum diselesaikan.';
	@override String get recommended => 'Disarankan';
	@override String get check => 'Cek';
	@override String get driveCapOverrideLabel => 'Ubah kapasitas drive untuk user ini';
	@override String get driveCapOverrideCaption => 'Setel ulang kapasitas ke bawaan dengan memasukkan nilai 0 atau lebih rendah.';
	@override String get requireAdminForView => 'Kamu harus login dengan akun administrator untuk melihat ini.';
	@override String get isSystemAccount => 'Akun yang dibuat dan otomatis dioperasikan oleh sistem.';
	@override String typeToConfirm({required Object x}) => 'Mohon masukkan ${x} untuk mengonfirmasi';
	@override String get deleteAccount => 'Hapus Akun';
	@override String get document => 'Dokumen';
	@override String get numberOfPageCache => 'Jumlah halaman ditembolokkan';
	@override String get numberOfPageCacheDescription => 'Menaikkan jumlah ini akan meningkatkan kenyamanan untuk pengguna, namun dapat menyebabkan lonjakan beban pada peladen dan juga memori yang digunakan.';
	@override String get logoutConfirm => 'Anda yakin ingin keluar?';
	@override String get logoutWillClearClientData => 'Pengaturan klien di browser akan terhapus jika anda keluar dari sesi. Untuk mengembalikan pengaturan saat masuk kembali, anda perlu mengaktifkan pencadangan otomatis di pengaturan anda.';
	@override String get lastActiveDate => 'Terakhir digunakan';
	@override String get statusbar => 'Bilah status';
	@override String get pleaseSelect => 'Pilih opsi...';
	@override String get reverse => 'Balik';
	@override String get colored => 'Diwarnai';
	@override String get refreshInterval => 'Jeda pembaharuan';
	@override String get label => 'Label';
	@override String get type => 'Tipe';
	@override String get speed => 'Kecepatan';
	@override String get slow => 'Lambat';
	@override String get fast => 'Cepat';
	@override String get sensitiveMediaDetection => 'Deteksi media NSFW';
	@override String get localOnly => 'Hanya lokal';
	@override String get remoteOnly => 'Hanya luar instansi';
	@override String get failedToUpload => 'Gagal mengunggah';
	@override String get cannotUploadBecauseInappropriate => 'Berkas ini tidak dapat diunggah karena sebagian dari berkas terdeteksi berpotensi NSFW.';
	@override String get cannotUploadBecauseNoFreeSpace => 'Gagal mengunggah karena kekurangan kapasitas Drive.';
	@override String get cannotUploadBecauseExceedsFileSizeLimit => 'Berkas ini tidak dapat diunggah karena melebihi batas ukuran berkas.';
	@override String get cannotUploadBecauseUnallowedFileType => 'Tidak dapat mengunggah karena tipe berkas yang tidak diijinkan.';
	@override String get cannotUploadBecauseNoSuchFolder => 'Folder tujuan unggahan tidak dapat ditemukan. Mohon cek pengaturan folder tujuan unggahan bawaan.';
	@override String get beta => 'Beta';
	@override String get enableAutoSensitive => 'Penandaan NSFW otomatis';
	@override String get enableAutoSensitiveDescription => 'Mendeteksi otomatis dan menandai media NSFW menggunakan Pembelajaran Mesin jika memungkinkan. Meskipun opsi ini dimatikan, ada kemungkinan dinyalakan secara menyeluruh pada instansi peladen.';
	@override String get activeEmailValidationDescription => 'Membolehkan validasi alamat surel ketat dengan mengecek apakah alamat surel tersebut temporer dan bisa berkomunikasi dengan surel tersebut. Ketidak tidak dicentang, hanya format surel yang divalidasi.';
	@override String get navbar => 'Bilah navigasi';
	@override String get shuffle => 'Acak';
	@override String get account => 'Akun';
	@override String get move => 'Pindah';
	@override String get pushNotification => 'Notifikasi dorong';
	@override String get subscribePushNotification => 'Nyalakan notifikasi dorong';
	@override String get unsubscribePushNotification => 'Matikan notifikasi dorong';
	@override String get pushNotificationAlreadySubscribed => 'Notifikasi dorong telah dinyalakan';
	@override String get pushNotificationNotSupported => 'Browser atau instansi kamu tidak mendukung notifikasi dorong';
	@override String get sendPushNotificationReadMessage => 'Hapus notifikasi dorong ketika notifikasi relevan atau pesan telah dibaca';
	@override String get sendPushNotificationReadMessageCaption => 'Notifikasi berisi teks「」akan ditampilkan dalam waktu pendek. Ini mungkin dapat menambah pemakaian baterai pada perangkat kamu.';
	@override String get pleaseAllowPushNotification => 'Mohon nyalakan notifikasi push di peramban anda';
	@override String get browserPushNotificationDisabled => 'Gagal mendapatkan ijin untuk mengirim notifikasi';
	@override String browserPushNotificationDisabledDescription({required Object serverName}) => 'Anda tidak memiliki ijin untuk mengirim notifikasi dari ${serverName}. Mohon ijinkan notifikasi di pengaturan peramban anda dan coba lagi.';
	@override String get windowMaximize => 'Maksimalkan';
	@override String get windowMinimize => 'Minimalkan';
	@override String get windowRestore => 'Kembalikan';
	@override String get caption => 'Keterangan';
	@override String get loggedInAsBot => 'Sedang login sebagai bot';
	@override String get tools => 'Alat';
	@override String get cannotLoad => 'Tidak dapat memuat';
	@override String get cannotPreview => 'Tidak dapat dipratinjau';
	@override String get numberOfProfileView => 'tayang profil';
	@override String get like => 'Suka';
	@override String get unlike => 'Tidak Suka';
	@override String get numberOfLikes => 'Jumlah yang disukai';
	@override String get show => 'Tampilkan';
	@override String get neverShow => 'Jangan tampilkan lagi';
	@override String get remindMeLater => 'Mungkin nanti';
	@override String get didYouLikeMisskey => 'Apakah kamu mulai menyukai Misskey?';
	@override String pleaseDonate({required Object host}) => '${host} menggunakan perangkat lunak bebas yaitu Misskey. Kami sangat mengapresiasi sekali donasi dari kamu agar pengembangan Misskey tetap dapat berlanjut!';
	@override String correspondingSourceIsAvailable({required Object anchor}) => 'Sumber kode terkait tersedia di ${anchor}';
	@override String get roles => 'Peran';
	@override String get role => 'Peran';
	@override String get noRole => 'Peran tidak temukan';
	@override String get normalUser => 'Pengguna umum';
	@override String get undefined => 'Tak terdefinisi';
	@override String get assign => 'Tetapkan\n';
	@override String get unassign => 'Batalkan penetapan';
	@override String get color => 'Warna';
	@override String get manageCustomEmojis => 'Kelola Emoji Kustom';
	@override String get manageAvatarDecorations => 'Kelola dekorasi avatar';
	@override String get youCannotCreateAnymore => 'Kamu melewati batas pembuatan.';
	@override String get cannotPerformTemporary => 'Sementara Tidak Tersedia';
	@override String get cannotPerformTemporaryDescription => 'Aksi ini tidak dapat dilakukan sementara karena melewati batas eksekusi. Mohon tunggu sejenak dan coba lagi.';
	@override String get invalidParamError => 'Parameter tidak valid';
	@override String get invalidParamErrorDescription => 'Parameter permintaan tidak valid. Hal ini biasanya disebabkan oleh bug, namun juga dapat terjadi karena input melebihi batas ukuran atau semacamnya.';
	@override String get permissionDeniedError => 'Operasi ditolak';
	@override String get permissionDeniedErrorDescription => 'Akun ini tidak memiliki izin untuk melakukan aksi ini.';
	@override String get preset => 'Prasetel';
	@override String get selectFromPresets => 'Pilih dari prasetel';
	@override String get custom => 'Penyesuaian';
	@override String get achievements => 'Pencapaian';
	@override String get gotInvalidResponseError => 'Respon peladen tidak valid';
	@override String get gotInvalidResponseErrorDescription => 'Peladen tidak dapat dijangkau atau sedang dalam perawatan. Mohon coba lagi nanti.';
	@override String get thisPostMayBeAnnoying => 'Catatan ini mungkin dapat mengganggu orang lain.';
	@override String get thisPostMayBeAnnoyingHome => 'Catat ke lini masa beranda';
	@override String get thisPostMayBeAnnoyingCancel => 'Batalkan';
	@override String get thisPostMayBeAnnoyingIgnore => 'Tetap catat';
	@override String get collapseRenotes => 'Tutup renote yang sudah kamu lihat';
	@override String get collapseRenotesDescription => 'Tutup note yang sudah kamu beri reaksi atau direnote sebelumnya.';
	@override String get internalServerError => 'Kesalahan internal peladen';
	@override String get internalServerErrorDescription => 'Peladen sedang mengalami galat tak terduga';
	@override String get copyErrorInfo => 'Salin detil galat';
	@override String get joinThisServer => 'Gabung peladen ini';
	@override String get exploreOtherServers => 'Cari peladen lain';
	@override String get letsLookAtTimeline => 'LIhat lini masa';
	@override String get disableFederationConfirm => 'Matikan federasi?';
	@override String get disableFederationConfirmWarn => 'Mematikan federasi tidak membuat kiriman menjadi privat. Umumnya, mematikan federasi tidak diperlukan.';
	@override String get disableFederationOk => 'Matikan federasi';
	@override String get invitationRequiredToRegister => 'Instansi ini dalam mode undangan-saja. Kamu harus memasukkan kode undangan yang valid untuk mendaftar.';
	@override String get emailNotSupported => 'Instansi ini tidak mendukung mengirim surel';
	@override String get postToTheChannel => 'Buat Catatan ke Kanal';
	@override String get cannotBeChangedLater => 'Hal ini nantinya tidak dapat diubah lagi.';
	@override String get reactionAcceptance => 'Penerimaan reaksi';
	@override String get likeOnly => 'Hanya suka';
	@override String get likeOnlyForRemote => 'Semua (Hanya suka dari instansi luar)';
	@override String get nonSensitiveOnly => 'Hanya non-sensitif';
	@override String get nonSensitiveOnlyForLocalLikeOnlyForRemote => 'Hanya non-sensitif (Hanya suka dari instansi luar)';
	@override String get rolesAssignedToMe => 'Peran yang ditugaskan ke saya';
	@override String get resetPasswordConfirm => 'Yakin untuk mereset kata sandimu?';
	@override String get sensitiveWords => 'Kata sensitif';
	@override String get sensitiveWordsDescription => 'Visibilitas dari semua catatan mengandung kata yang telah diatur akan dijadikan "Beranda" secara otomatis. Kamu dapat mendaftarkan kata tersebut lebih dari satu dengan menuliskannya di baris baru.';
	@override String get sensitiveWordsDescription2 => 'Menggunakan spasi akan membuat ekspresi AND dan kata kunci disekitarnya dengan garis miring akan mengubahnya menjadi ekspresi reguler.';
	@override String get prohibitedWords => 'Kata yang dilarang';
	@override String get prohibitedWordsDescription => 'Menyalakan kesalahan ketika mencoba untuk memposting catatan dengan set kata-kata yang termasuk. Beberapa kata dapat diatur dan dipisahkan dengan baris baru.';
	@override String get prohibitedWordsDescription2 => 'Menggunakan spasi akan membuat ekspresi AND dan kata kunci disekitarnya dengan garis miring akan mengubahnya menjadi ekspresi reguler.';
	@override String get hiddenTags => 'Tagar tersembunyi';
	@override String get hiddenTagsDescription => 'Pilih tanda yang mana akan tidak diperlihatkan dalam daftar tren.\nTanda lebih dari satu dapat didaftarkan dengan tiap baris.';
	@override String get notesSearchNotAvailable => 'Pencarian catatan tidak tersedia.';
	@override String get usersSearchNotAvailable => 'Pencarian pengguna tidak tersedia.';
	@override String get license => 'Lisensi';
	@override String get unfavoriteConfirm => 'Yakin ingin menghapusnya dari favorit?';
	@override String get myClips => 'Klip saya';
	@override String get drivecleaner => 'Pembersih Drive';
	@override String get retryAllQueuesNow => 'Coba jalankan lagi semua antrian';
	@override String get retryAllQueuesConfirmTitle => 'Yakin ingin mencoba lagi semuanya?';
	@override String get retryAllQueuesConfirmText => 'Hal ini akan meningkatkan beban sementara ke peladen.';
	@override String get enableChartsForRemoteUser => 'Buat bagan data pengguna instansi luar';
	@override String get enableChartsForFederatedInstances => 'Buat bagan data peladen instansi luar';
	@override String get enableStatsForFederatedInstances => 'Terima informasi peladen luar';
	@override String get showClipButtonInNoteFooter => 'Tambahkan "Klip" ke menu aksi catatan';
	@override String get reactionsDisplaySize => 'Ukuran tampilan reaksi';
	@override String get limitWidthOfReaction => 'Batasi lebar maksimum reaksi dan tampilkan dalam ukuran terbatasi.';
	@override String get noteIdOrUrl => 'ID catatan atau URL';
	@override String get video => 'Video';
	@override String get videos => 'Video';
	@override String get audio => 'Suara';
	@override String get audioFiles => 'Berkas Suara';
	@override String get dataSaver => 'Penghemat data';
	@override String get accountMigration => 'Pemindahan akun';
	@override String get accountMoved => 'Pengguna ini telah berpindah ke akun baru:';
	@override String get accountMovedShort => 'Akun ini telah dipindahkan.';
	@override String get operationForbidden => 'Operasi dilarang';
	@override String get forceShowAds => 'Selalu tampilkan iklan';
	@override String get addMemo => 'Tambahkan memo';
	@override String get editMemo => 'Sunting memo';
	@override String get reactionsList => 'Reaksi';
	@override String get renotesList => 'Renote';
	@override String get notificationDisplay => 'Notifikasi';
	@override String get leftTop => 'Kiri atas';
	@override String get rightTop => 'Kanan atas';
	@override String get leftBottom => 'Kiri bawah';
	@override String get rightBottom => 'Kanan bawah';
	@override String get stackAxis => 'Arah tumpukan';
	@override String get vertical => 'Vertikal';
	@override String get horizontal => 'Horisontal';
	@override String get position => 'Posisi';
	@override String get serverRules => 'Aturan peladen';
	@override String get pleaseConfirmBelowBeforeSignup => 'Mohon konfirmasi di bawah ini sebelum mendaftar.';
	@override String get pleaseAgreeAllToContinue => 'Kamu harus menyetujui semua kolom di atas untuk melanjutkan.';
	@override String get continue_ => 'Lanjutkan';
	@override String get preservedUsernames => 'Nama pengguna tercadangkan';
	@override String get preservedUsernamesDescription => 'Daftar nama pengguna yang dicadangkan dipisah dengan baris baru. Nama pengguna berikut akan tidak dapat dipakai pada pembuatan akun normal, namun dapat digunakan oleh admin untuk membuat akun baru. Akun yang sudah ada dengan menggunakan nama pengguna ini tidak akan terpengaruh.';
	@override String get createNoteFromTheFile => 'Buat catatan dari berkas ini';
	@override String get archive => 'Arsipkan';
	@override String get archived => 'Diarsipkan';
	@override String get unarchive => 'Batalkan pengarsipan';
	@override String channelArchiveConfirmTitle({required Object name}) => 'Yakin untuk mengarsipkan ${name}?';
	@override String get channelArchiveConfirmDescription => 'Kanal yang diarsipkan tidak akan muncul pada daftar kanal atau hasil pencarian. Postingan baru juga tidak dapat ditambahkan lagi.';
	@override String get thisChannelArchived => 'Kanal ini telah diarsipkan.';
	@override String get displayOfNote => 'Tampilan catatan';
	@override String get initialAccountSetting => 'Atur profil';
	@override String get youFollowing => 'Mengikuti';
	@override String get preventAiLearning => 'Tolak penggunaan Pembelajaran Mesin (AI Generatif)';
	@override String get preventAiLearningDescription => 'Minta perayap web untuk tidak menggunakan materi teks atau gambar yang telah diposting ke dalam set data Pembelajaran Mesin (Prediktif / Generatif). Hal ini dicapai dengan menambahkan flag HTML-Response "noai" ke masing-masing konten. Pencegahan penuh mungkin tidak dapat dicapai dengan flag ini, karena juga dapat diabaikan begitu saja.';
	@override String get options => 'Opsi peran';
	@override String get specifyUser => 'Pengguna spesifik';
	@override String get lookupConfirm => 'Cari?';
	@override String get openTagPageConfirm => 'Apakah ingin membuka laman tagar?';
	@override String get specifyHost => 'Tentukan host';
	@override String get failedToPreviewUrl => 'Tidak dapat dipratinjau';
	@override String get update => 'Perbarui';
	@override String get rolesThatCanBeUsedThisEmojiAsReaction => 'Peran yang dapat menggunakan emoji ini sebagai reaksi';
	@override String get rolesThatCanBeUsedThisEmojiAsReactionEmptyDescription => 'Jika peran tidak ditentukan, semua pengguna dapat menggunakan emoji ini sebagai reaksi.';
	@override String get rolesThatCanBeUsedThisEmojiAsReactionPublicRoleWarn => 'Peran ini harus publik.';
	@override String get cancelReactionConfirm => 'Yakin untuk menghapus reaksimu?';
	@override String get changeReactionConfirm => 'Yakin untuk mengganti reaksimu?';
	@override String get later => 'Nanti saja';
	@override String get goToMisskey => 'Ke Misskey';
	@override String get additionalEmojiDictionary => 'Kamus emoji tambahan';
	@override String get installed => 'Terpasang';
	@override String get branding => 'Merek';
	@override String get enableServerMachineStats => 'Tampilkan informasi mesin peladen menjadi publik';
	@override String get enableIdenticonGeneration => 'Nyalakan pembuatan Identicon per pengguna';
	@override String get showRoleBadgesOfRemoteUsers => 'Tampilkan lencana peran untuk pengguna jarak jauh';
	@override String get turnOffToImprovePerformance => 'Matikan untuk tingkatkan performa.';
	@override String get createInviteCode => 'Buat kode undangan';
	@override String get createWithOptions => 'Buat dengan opsi';
	@override String get createCount => 'Jumlah undangan';
	@override String get inviteCodeCreated => 'Kode undangan dibuat';
	@override String get inviteLimitExceeded => 'Kamu telah mencapai jumlah maksimum kode undangan yang dapat dibuat.';
	@override String createLimitRemaining({required Object limit}) => 'Kode undangan yang dapat dibuat: tersisa ${limit}';
	@override String inviteLimitResetCycle({required Object limit, required Object time}) => 'Kamu dapat membuat hingga ${limit} kode undangan dalam ${time}.';
	@override String get expirationDate => 'Tanggal kedaluwarsa';
	@override String get noExpirationDate => 'tidak ada tanggal kedaluwarsa';
	@override String get inviteCodeUsedAt => 'Kode undangan digunakan pada';
	@override String get registeredUserUsingInviteCode => 'Undangan digunakan oleh';
	@override String get waitingForMailAuth => 'Menunggu verifikasi surel';
	@override String get inviteCodeCreator => 'Undangan dibuat oleh';
	@override String get usedAt => 'Digunakan pada';
	@override String get unused => 'Tidak digunakan';
	@override String get used => 'Digunakan';
	@override String get expired => 'Kedaluwarsa';
	@override String get doYouAgree => 'Apa kamu setuju?';
	@override String get beSureToReadThisAsItIsImportant => 'Mohon baca informasi penting berikut.';
	@override String iHaveReadXCarefullyAndAgree({required Object x}) => 'Saya telah membaca "${x}" dan menyetujui.';
	@override String get dialog => 'Dialog';
	@override String get icon => 'Avatar';
	@override String get forYou => 'Untuk Anda';
	@override String get currentAnnouncements => 'Pengumuman Saat Ini';
	@override String get pastAnnouncements => 'Pengumuman Terdahulu';
	@override String get youHaveUnreadAnnouncements => 'Terdapat pengumuman yang belum dibaca';
	@override String get useSecurityKey => 'Mohon ikuti instruksi peramban atau perangkat kamu untuk menggunakan kunci pengaman atau passkey.';
	@override String get replies => 'Balas';
	@override String get renotes => 'Renote';
	@override String get loadReplies => 'Tampilkan balasan';
	@override String get loadConversation => 'Tampilkan percakapan';
	@override String get pinnedList => 'Daftar yang dipin';
	@override String get keepScreenOn => 'Biarkan layar tetap menyala';
	@override String get verifiedLink => 'Tautan kepemilikan telah diverifikasi';
	@override String get notifyNotes => 'Beritahu mengenai catatan baru';
	@override String get unnotifyNotes => 'Berhenti memberitahu mengenai catatan baru';
	@override String get notifyUsers => 'Pengguna dengan notifikasi pos yang dinyalakan';
	@override String get authentication => 'Autentikasi';
	@override String get authenticationRequiredToContinue => 'Mohon autentikasikan terlebih dahulu sebelum melanjutkan';
	@override String get dateAndTime => 'Tanggal dan Waktu';
	@override String get showRenotes => 'Tampilkan renote';
	@override String get edited => 'Telah disunting';
	@override String get notificationRecieveConfig => 'Pengaturan notifikasi';
	@override String get mutualFollow => 'Saling mengikuti';
	@override String get followingOrFollower => 'Mengikuti atau pengikut';
	@override String get fileAttachedOnly => 'Hanya catatan dengan berkas';
	@override String get showRepliesToOthersInTimeline => 'Tampilkan balasan ke pengguna lain dalam lini masa';
	@override String get hideRepliesToOthersInTimeline => 'Sembunyikan balasan ke orang lain dari lini masa';
	@override String get showRepliesToOthersInTimelineAll => 'Tampilkan balasan ke lainnya dari semua orang yang kamu ikuti di lini masa';
	@override String get hideRepliesToOthersInTimelineAll => 'Sembuyikan balasan ke lainnya dari semua orang yang kamu ikuti di lini masa';
	@override String get confirmShowRepliesAll => 'Operasi ini tidak dapat diubah. Apakah kamu yakin untuk menampilkan balasan ke lainnya dari semua orang yang kamu ikuti di lini masa?';
	@override String get confirmHideRepliesAll => 'Operasi ini tidak dapat diubah. Apakah kamu yakin untuk menyembunyikan balasan ke lainnya dari semua orang yang kamu ikuti di lini masa?';
	@override String get externalServices => 'Layanan eksternal';
	@override String get sourceCode => 'Sumber kode';
	@override String get sourceCodeIsNotYetProvided => 'Sumber kode belum tersedia. Hubungi admin untuk memperbaiki masalah ini.';
	@override String get repositoryUrl => 'URL Repositori';
	@override String get repositoryUrlDescription => 'Jika kamu menggunakan Misskey begitu saja (tanpa ada perubahan dalam kode sumber), masukkan https://github.com/misskey-dev/misskey';
	@override String get repositoryUrlOrTarballRequired => 'Apabila kamu masih mempublikasikan repositori, kamu setidaknya harus menyediakan berkas tarball. Lihat .config/example.yml untuk informasi lebih lanjut.';
	@override String get feedback => 'Umpan balik';
	@override String get feedbackUrl => 'URL Umpan balik';
	@override String get impressum => 'Impressum';
	@override String get impressumUrl => 'Tautan Impressum';
	@override String get impressumDescription => 'Pada beberapa negara seperti Jerman, inklusi dari informasi kontak operator (sebuah Impressum) diperlukan secara legal untuk situs web komersil.';
	@override String get privacyPolicy => 'Kebijakan Privasi';
	@override String get privacyPolicyUrl => 'Tautan Kebijakan Privasi';
	@override String get tosAndPrivacyPolicy => 'Syarat dan Ketentuan serta Kebijakan Privasi';
	@override String get avatarDecorations => 'Dekorasi avatar';
	@override String get attach => 'Lampirkan';
	@override String get detach => 'Hapus';
	@override String get detachAll => 'Lepas Semua';
	@override String get angle => 'Sudut';
	@override String get flip => 'Balik';
	@override String get showAvatarDecorations => 'Tampilkan dekorasi avatar';
	@override String get releaseToRefresh => 'Lepaskan untuk memuat ulang';
	@override String get refreshing => 'Sedang memuat ulang...';
	@override String get pullDownToRefresh => 'Tarik ke bawah untuk memuat ulang';
	@override String get useGroupedNotifications => 'Tampilkan notifikasi secara dikelompokkan';
	@override String get emailVerificationFailedError => 'Ada masalah saat memverifikasi alamat surel anda. Tautannya mungkin sudah kadaluarsa.';
	@override String get cwNotationRequired => 'Jika "Sembunyikan konten" diaktifkan, deskripsi harus disediakan.';
	@override String get doReaction => 'Tambahkan reaksi';
	@override String get code => 'Kode';
	@override String get reloadRequiredToApplySettings => 'Muat ulang diperlukan untuk menerapkan pengaturan.';
	@override String remainingN({required Object n}) => 'Sisa : ${n}';
	@override String get overwriteContentConfirm => 'Apakah kamu yakin untuk menimpa konten saat ini?';
	@override String get seasonalScreenEffect => 'Efek layar musiman';
	@override String get decorate => 'Dekor';
	@override String get addMfmFunction => 'Tambahkan dekorasi';
	@override String get enableQuickAddMfmFunction => 'Tampilkan pemilih MFM tingkat lanjut';
	@override String get bubbleGame => 'Bubble Game';
	@override String get sfx => 'Efek Suara';
	@override String get soundWillBePlayed => 'Suara yang akan dimainkan';
	@override String get showReplay => 'Lihat tayangan ulang';
	@override String get replay => 'Tayangan ulang';
	@override String get replaying => 'Menayangkan Ulang';
	@override String get endReplay => 'Keluat dari tayangan ulang';
	@override String get copyReplayData => 'Salin data tayangan ulang';
	@override String get ranking => 'Peringkat';
	@override String lastNDays({required Object n}) => '${n} hari terakhir';
	@override String get backToTitle => 'Ke Judul';
	@override String get hemisphere => 'Letak kamu tinggal';
	@override String get withSensitive => 'Lampirkan catatan dengan berkas sensitif';
	@override String userSaysSomethingSensitive({required Object name}) => 'Postingan oleh ${name} mengandung konten sensitif';
	@override String get enableHorizontalSwipe => 'Geser untuk mengganti tab';
	@override String get loading => 'Memuat...';
	@override String get surrender => 'Batalkan';
	@override String get gameRetry => 'Coba lagi';
	@override String get notUsePleaseLeaveBlank => 'Kosongi bila tidak digunakan';
	@override String get useTotp => 'Gunakan TOTP';
	@override String get useBackupCode => 'Gunakan kode cadangan';
	@override String get launchApp => 'Luncurkan Aplikasi';
	@override String get useNativeUIForVideoAudioPlayer => 'Gunakan antarmuka peramban ketika memainkan video dan audio';
	@override String get keepOriginalFilename => 'Gunakan nama asli berkas';
	@override String get keepOriginalFilenameDescription => 'Apabila pengaturan ini dimatikan, nama berkas akan diganti dengan string acak secara otomatis ketika kamu mengunggah berkas.';
	@override String get cannotSelectSensitiveMedia => 'Kamu tidak dapat memilih media sensitif.';
	@override String get noDescription => 'Tidak ada deskripsi';
	@override String get alwaysConfirmFollow => 'Selalu konfirmasi ketika mengikuti';
	@override String get inquiry => 'Hubungi kami';
	@override String get tryAgain => 'Silahkan coba lagi.';
	@override String get confirmWhenRevealingSensitiveMedia => 'Konfirmasi saat membuka media sensitif';
	@override String get sensitiveMediaRevealConfirm => 'Media sensitif. Apakah ingin melihat?';
	@override String get createdLists => 'Senarai yang dibuat';
	@override String get createdAntennas => 'Antena yang dibuat';
	@override String fromX({required Object x}) => 'Dari ${x}';
	@override String get genEmbedCode => 'Buat kode sematan';
	@override String get noteOfThisUser => 'Catatan oleh pengguna ini';
	@override String get clipNoteLimitExceeded => 'Klip ini tak bisa ditambahi lagi catatan.';
	@override String get performance => 'Kinerja';
	@override String get modified => 'Diubah';
	@override String get discard => 'Buang';
	@override String thereAreNChanges({required Object n}) => 'Ada ${n} perubahan';
	@override String get signinWithPasskey => 'Masuk dengan kunci sandi';
	@override String get unknownWebAuthnKey => 'Kunci sandi tidak terdaftar.';
	@override String get passkeyVerificationFailed => 'Verifikasi kunci sandi gagal.';
	@override String get passkeyVerificationSucceededButPasswordlessLoginDisabled => 'Verifikasi kunci sandi berhasil, namun pemasukan tanpa sandi dinonaktifkan.';
	@override String get messageToFollower => 'Pesan kepada pengikut';
	@override String get target => 'Target';
	@override String get testCaptchaWarning => 'Fitur ini untuk menguji CAPTCHA. <strong>Jangan dipakai di lingkungan produksi.</strong>';
	@override String get prohibitedWordsForNameOfUser => 'Kata yang dilarang untuk nama pengguna';
	@override String get prohibitedWordsForNameOfUserDescription => 'Jika nama pengguna memuat kata dalam daftar ini, perubahan nama ditolak. Moderator tidak terkena pembatasan ini. Nama pengguna (username) juga diperiksa dalam huruf kecil.';
	@override String get yourNameContainsProhibitedWords => 'Nama yang ingin dipakai memuat kata terlarang';
	@override String get yourNameContainsProhibitedWordsDescription => 'Jika anda ingin menggunakan nama ini, mohon hubungi admin peladen.';
	@override String get thisContentsAreMarkedAsSigninRequiredByAuthor => 'Penulis mengatur konten ini hanya bisa dilihat setelah masuk';
	@override String get lockdown => 'Kuncitara';
	@override String get pleaseSelectAccount => 'Pilih akun';
	@override String get availableRoles => 'Peran tersedia';
	@override String get acknowledgeNotesAndEnable => 'Aktifkan setelah memahami catatan penting.';
	@override String get federationSpecified => 'Peladen ini dioperasikan dalam federasi daftar putih. Interaksi dengan peladen selain yang telah dikelola oleh admin tidak diperbolehkan.';
	@override String get federationDisabled => 'Federasi dimatikan di peladen ini. Anda tidak dapat berinteraksi dengan pengguna di peladen lain.';
	@override String get draft => 'Draf';
	@override String get draftsAndScheduledNotes => 'Draf dan note terjadwal';
	@override String get confirmOnReact => 'Konfirmasi saat memberi reaksi';
	@override String reactAreYouSure({required Object emoji}) => 'Apakah kamu ingin menambahkan reaksi " ${emoji}" ？';
	@override String get markAsSensitiveConfirm => 'Apakah kamu ingin mengatur media ini menjadi sensitif?';
	@override String get unmarkAsSensitiveConfirm => 'Apakah kamu ingin menghapus penunjukan sensitif untuk media ini?';
	@override String get preferences => 'Preferensi';
	@override String get accessibility => 'Aksesibilitas';
	@override String get preferencesProfile => 'Pengaturan profil';
	@override String get copyPreferenceId => 'Salin ID Preferensi';
	@override String get resetToDefaultValue => 'Atur ulang ke pengaturan bawaan';
	@override String get overrideByAccount => 'Ganti dengan yang ada di akun';
	@override String get untitled => 'Tanpa judul';
	@override String get noName => 'Tidak ada nama';
	@override String get skip => 'Lewati';
	@override String get restore => 'Kembalikan';
	@override String get syncBetweenDevices => 'Selaraskan antar perangkat';
	@override String get preferenceSyncConflictTitle => 'Nilai yang diatur sudah ada di dalam peladen.';
	@override String get preferenceSyncConflictText => 'Pengaturan penyelarasan yang diaktifkan akan menyimpan data ke peladen. Akan tetapi, terdapat data yang sudah tersedia pada peladen. Mohon pilih data yang ingin kamu timpa.';
	@override String get preferenceSyncConflictChoiceMerge => 'Gabungkan';
	@override String get preferenceSyncConflictChoiceServer => 'Data yang diatur pada peladen';
	@override String get preferenceSyncConflictChoiceDevice => 'Data yang diatur pada perangkat';
	@override String get preferenceSyncConflictChoiceCancel => 'Batalkan pengaktifan penyelarasan';
	@override String get paste => 'Tempel';
	@override String get emojiPalette => 'Palet emoji';
	@override String get postForm => 'Buat catatan';
	@override String get textCount => 'Jumlah karakter';
	@override String get information => 'Informasi';
	@override String get chat => 'Obrolan';
	@override String get directMessage => 'Obrolan pengguna';
	@override String get directMessage_short => 'Pesan';
	@override String get compress => 'Kompres';
	@override String get right => 'Kanan';
	@override String get bottom => 'Bawah';
	@override String get top => 'Atas';
	@override String get embed => 'Sematkan';
	@override String get readonly => 'Baca saja';
	@override String get goToDeck => 'Kembali ke Dek';
	@override String get federationJobs => 'Tugas Federasi';
	@override String get driveAboutTip => 'Dalam Drive, daftar berkas yang telah anda unggah sebelumnya akan ditampilkan. <br>\nAnda dapat menggunakan kembali berkas-berkas tersebut dalam lampiran note, atau mengunggah berkas sekarang untuk dipublikasikan nanti. <br>\n<b>Harap berhati-hati ketika menghapus berkas, karena berkas tersebut akan tidak bisa diakses di semua tempat yang menggunakan berkas tersebut (seperti note, halaman, avatar, banner, dll.)</b><br>\nAnda juga dapat membuat folder untuk menata berkas-berkas anda.';
	@override String get scrollToClose => 'Gulir untuk menutup';
	@override String get advice => 'Saran';
	@override String get realtimeMode => 'Mode Real-time';
	@override String get turnItOn => 'Nyalakan';
	@override String get turnItOff => 'Matikan';
	@override String get emojiMute => 'Bisukan emoji';
	@override String get emojiUnmute => 'Batal bisukan emoji';
	@override String muteX({required Object x}) => 'Bisukan ${x}';
	@override String unmuteX({required Object x}) => 'Batal bisukan ${x}';
	@override String get abort => 'Batalkan';
	@override String get tip => 'Tips & Trik';
	@override String get redisplayAllTips => 'Tampilkan semua "Tips & Trik" kembali';
	@override String get hideAllTips => 'Sembunyikan semua "Tips & Trik"';
	@override String get defaultImageCompressionLevel => 'Tingkat kompresi gambar bawaan';
	@override String get defaultImageCompressionLevel_description => 'Level yang rendah akan menjaga kualitas gambar namun memperbesar ukuran berkas.<br>Level yang tinggi akan mengurangi ukuran berkas, namun mengurangi kualitas gambar.';
	@override String get defaultCompressionLevel => 'Tingkat kompresi bawaan';
	@override String get defaultCompressionLevel_description => 'Kompresi yang rendah akan menjaga kualitas namun memperbesar ukuran berkas. Kompresi yang tinggi akan mengurangi ukuran berkas namun mengurangi kualitas.';
	@override String get inMinutes => 'menit';
	@override String get inDays => 'hari';
	@override String get safeModeEnabled => 'Mode aman dinyalakan';
	@override String get pluginsAreDisabledBecauseSafeMode => 'Semua plugin dimatikan karena mode aman dinyalakan.';
	@override String get customCssIsDisabledBecauseSafeMode => 'CSS ubah suai tidak dapat diterapkan karena mode aman dinyalakan.';
	@override String get themeIsDefaultBecauseSafeMode => 'Saat mode aman dinyalakan, tema bawaan akan digunakan. Menonaktifkan mode aman akan membalikkan perubahan ini.';
	@override String get thankYouForTestingBeta => 'Terima kasih telah membantu kami untuk menguji versi beta!';
	@override String get createUserSpecifiedNote => 'Buat note langsung';
	@override String get schedulePost => 'Jadwalkan note';
	@override String scheduleToPostOnX({required Object x}) => 'Dijadwalkan untuk note pada ${x}';
	@override String scheduledToPostOnX({required Object x}) => 'Note dijadwalkan untuk ${x}';
	@override String get widgets => 'Widget';
	@override String get presets => 'Prasetel';
	@override String get previewingThemeRestore => 'Kembalikan';
	@override late final _Translations$misskey$imageEditing_$id_ID imageEditing_ = _Translations$misskey$imageEditing_$id_ID._(_root);
	@override late final _Translations$misskey$imageFrameEditor_$id_ID imageFrameEditor_ = _Translations$misskey$imageFrameEditor_$id_ID._(_root);
	@override late final _Translations$misskey$compression_$id_ID compression_ = _Translations$misskey$compression_$id_ID._(_root);
	@override late final _Translations$misskey$order_$id_ID order_ = _Translations$misskey$order_$id_ID._(_root);
	@override late final _Translations$misskey$chat_$id_ID chat_ = _Translations$misskey$chat_$id_ID._(_root);
	@override late final _Translations$misskey$emojiPalette_$id_ID emojiPalette_ = _Translations$misskey$emojiPalette_$id_ID._(_root);
	@override late final _Translations$misskey$settings_$id_ID settings_ = _Translations$misskey$settings_$id_ID._(_root);
	@override late final _Translations$misskey$preferencesProfile_$id_ID preferencesProfile_ = _Translations$misskey$preferencesProfile_$id_ID._(_root);
	@override late final _Translations$misskey$preferencesBackup_$id_ID preferencesBackup_ = _Translations$misskey$preferencesBackup_$id_ID._(_root);
	@override late final _Translations$misskey$followApproval_$id_ID followApproval_ = _Translations$misskey$followApproval_$id_ID._(_root);
	@override late final _Translations$misskey$accountSettings_$id_ID accountSettings_ = _Translations$misskey$accountSettings_$id_ID._(_root);
	@override late final _Translations$misskey$abuseUserReport_$id_ID abuseUserReport_ = _Translations$misskey$abuseUserReport_$id_ID._(_root);
	@override late final _Translations$misskey$delivery_$id_ID delivery_ = _Translations$misskey$delivery_$id_ID._(_root);
	@override late final _Translations$misskey$bubbleGame_$id_ID bubbleGame_ = _Translations$misskey$bubbleGame_$id_ID._(_root);
	@override late final _Translations$misskey$announcement_$id_ID announcement_ = _Translations$misskey$announcement_$id_ID._(_root);
	@override late final _Translations$misskey$initialAccountSetting_$id_ID initialAccountSetting_ = _Translations$misskey$initialAccountSetting_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$id_ID initialTutorial_ = _Translations$misskey$initialTutorial_$id_ID._(_root);
	@override late final _Translations$misskey$timelineDescription_$id_ID timelineDescription_ = _Translations$misskey$timelineDescription_$id_ID._(_root);
	@override late final _Translations$misskey$serverRules_$id_ID serverRules_ = _Translations$misskey$serverRules_$id_ID._(_root);
	@override late final _Translations$misskey$serverSettings_$id_ID serverSettings_ = _Translations$misskey$serverSettings_$id_ID._(_root);
	@override late final _Translations$misskey$accountMigration_$id_ID accountMigration_ = _Translations$misskey$accountMigration_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$id_ID achievements_ = _Translations$misskey$achievements_$id_ID._(_root);
	@override late final _Translations$misskey$role_$id_ID role_ = _Translations$misskey$role_$id_ID._(_root);
	@override late final _Translations$misskey$sensitiveMediaDetection_$id_ID sensitiveMediaDetection_ = _Translations$misskey$sensitiveMediaDetection_$id_ID._(_root);
	@override late final _Translations$misskey$emailUnavailable_$id_ID emailUnavailable_ = _Translations$misskey$emailUnavailable_$id_ID._(_root);
	@override late final _Translations$misskey$ffVisibility_$id_ID ffVisibility_ = _Translations$misskey$ffVisibility_$id_ID._(_root);
	@override late final _Translations$misskey$signup_$id_ID signup_ = _Translations$misskey$signup_$id_ID._(_root);
	@override late final _Translations$misskey$accountDelete_$id_ID accountDelete_ = _Translations$misskey$accountDelete_$id_ID._(_root);
	@override late final _Translations$misskey$ad_$id_ID ad_ = _Translations$misskey$ad_$id_ID._(_root);
	@override late final _Translations$misskey$forgotPassword_$id_ID forgotPassword_ = _Translations$misskey$forgotPassword_$id_ID._(_root);
	@override late final _Translations$misskey$gallery_$id_ID gallery_ = _Translations$misskey$gallery_$id_ID._(_root);
	@override late final _Translations$misskey$email_$id_ID email_ = _Translations$misskey$email_$id_ID._(_root);
	@override late final _Translations$misskey$plugin_$id_ID plugin_ = _Translations$misskey$plugin_$id_ID._(_root);
	@override late final _Translations$misskey$preferencesBackups_$id_ID preferencesBackups_ = _Translations$misskey$preferencesBackups_$id_ID._(_root);
	@override late final _Translations$misskey$registry_$id_ID registry_ = _Translations$misskey$registry_$id_ID._(_root);
	@override late final _Translations$misskey$aboutMisskey_$id_ID aboutMisskey_ = _Translations$misskey$aboutMisskey_$id_ID._(_root);
	@override late final _Translations$misskey$displayOfSensitiveMedia_$id_ID displayOfSensitiveMedia_ = _Translations$misskey$displayOfSensitiveMedia_$id_ID._(_root);
	@override late final _Translations$misskey$instanceTicker_$id_ID instanceTicker_ = _Translations$misskey$instanceTicker_$id_ID._(_root);
	@override late final _Translations$misskey$serverDisconnectedBehavior_$id_ID serverDisconnectedBehavior_ = _Translations$misskey$serverDisconnectedBehavior_$id_ID._(_root);
	@override late final _Translations$misskey$channel_$id_ID channel_ = _Translations$misskey$channel_$id_ID._(_root);
	@override late final _Translations$misskey$menuDisplay_$id_ID menuDisplay_ = _Translations$misskey$menuDisplay_$id_ID._(_root);
	@override late final _Translations$misskey$wordMute_$id_ID wordMute_ = _Translations$misskey$wordMute_$id_ID._(_root);
	@override late final _Translations$misskey$instanceMute_$id_ID instanceMute_ = _Translations$misskey$instanceMute_$id_ID._(_root);
	@override late final _Translations$misskey$theme_$id_ID theme_ = _Translations$misskey$theme_$id_ID._(_root);
	@override late final _Translations$misskey$sfx_$id_ID sfx_ = _Translations$misskey$sfx_$id_ID._(_root);
	@override late final _Translations$misskey$soundSettings_$id_ID soundSettings_ = _Translations$misskey$soundSettings_$id_ID._(_root);
	@override late final _Translations$misskey$ago_$id_ID ago_ = _Translations$misskey$ago_$id_ID._(_root);
	@override late final _Translations$misskey$timeIn_$id_ID timeIn_ = _Translations$misskey$timeIn_$id_ID._(_root);
	@override late final _Translations$misskey$time_$id_ID time_ = _Translations$misskey$time_$id_ID._(_root);
	@override late final _Translations$misskey$x2fa_$id_ID x2fa_ = _Translations$misskey$x2fa_$id_ID._(_root);
	@override late final _Translations$misskey$permissions_$id_ID permissions_ = _Translations$misskey$permissions_$id_ID._(_root);
	@override late final _Translations$misskey$auth_$id_ID auth_ = _Translations$misskey$auth_$id_ID._(_root);
	@override late final _Translations$misskey$antennaSources_$id_ID antennaSources_ = _Translations$misskey$antennaSources_$id_ID._(_root);
	@override late final _Translations$misskey$weekday_$id_ID weekday_ = _Translations$misskey$weekday_$id_ID._(_root);
	@override late final _Translations$misskey$widgets_$id_ID widgets_ = _Translations$misskey$widgets_$id_ID._(_root);
	@override late final _Translations$misskey$widgetOptions_$id_ID widgetOptions_ = _Translations$misskey$widgetOptions_$id_ID._(_root);
	@override late final _Translations$misskey$cw_$id_ID cw_ = _Translations$misskey$cw_$id_ID._(_root);
	@override late final _Translations$misskey$poll_$id_ID poll_ = _Translations$misskey$poll_$id_ID._(_root);
	@override late final _Translations$misskey$visibility_$id_ID visibility_ = _Translations$misskey$visibility_$id_ID._(_root);
	@override late final _Translations$misskey$postForm_$id_ID postForm_ = _Translations$misskey$postForm_$id_ID._(_root);
	@override late final _Translations$misskey$profile_$id_ID profile_ = _Translations$misskey$profile_$id_ID._(_root);
	@override late final _Translations$misskey$exportOrImport_$id_ID exportOrImport_ = _Translations$misskey$exportOrImport_$id_ID._(_root);
	@override late final _Translations$misskey$charts_$id_ID charts_ = _Translations$misskey$charts_$id_ID._(_root);
	@override late final _Translations$misskey$instanceCharts_$id_ID instanceCharts_ = _Translations$misskey$instanceCharts_$id_ID._(_root);
	@override late final _Translations$misskey$timelines_$id_ID timelines_ = _Translations$misskey$timelines_$id_ID._(_root);
	@override late final _Translations$misskey$play_$id_ID play_ = _Translations$misskey$play_$id_ID._(_root);
	@override late final _Translations$misskey$pages_$id_ID pages_ = _Translations$misskey$pages_$id_ID._(_root);
	@override late final _Translations$misskey$relayStatus_$id_ID relayStatus_ = _Translations$misskey$relayStatus_$id_ID._(_root);
	@override late final _Translations$misskey$notification_$id_ID notification_ = _Translations$misskey$notification_$id_ID._(_root);
	@override late final _Translations$misskey$deck_$id_ID deck_ = _Translations$misskey$deck_$id_ID._(_root);
	@override late final _Translations$misskey$dialog_$id_ID dialog_ = _Translations$misskey$dialog_$id_ID._(_root);
	@override late final _Translations$misskey$disabledTimeline_$id_ID disabledTimeline_ = _Translations$misskey$disabledTimeline_$id_ID._(_root);
	@override late final _Translations$misskey$drivecleaner_$id_ID drivecleaner_ = _Translations$misskey$drivecleaner_$id_ID._(_root);
	@override late final _Translations$misskey$webhookSettings_$id_ID webhookSettings_ = _Translations$misskey$webhookSettings_$id_ID._(_root);
	@override late final _Translations$misskey$abuseReport_$id_ID abuseReport_ = _Translations$misskey$abuseReport_$id_ID._(_root);
	@override late final _Translations$misskey$moderationLogTypes_$id_ID moderationLogTypes_ = _Translations$misskey$moderationLogTypes_$id_ID._(_root);
	@override late final _Translations$misskey$fileViewer_$id_ID fileViewer_ = _Translations$misskey$fileViewer_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$id_ID externalResourceInstaller_ = _Translations$misskey$externalResourceInstaller_$id_ID._(_root);
	@override late final _Translations$misskey$dataSaver_$id_ID dataSaver_ = _Translations$misskey$dataSaver_$id_ID._(_root);
	@override late final _Translations$misskey$hemisphere_$id_ID hemisphere_ = _Translations$misskey$hemisphere_$id_ID._(_root);
	@override late final _Translations$misskey$reversi_$id_ID reversi_ = _Translations$misskey$reversi_$id_ID._(_root);
	@override late final _Translations$misskey$offlineScreen_$id_ID offlineScreen_ = _Translations$misskey$offlineScreen_$id_ID._(_root);
	@override late final _Translations$misskey$urlPreviewSetting_$id_ID urlPreviewSetting_ = _Translations$misskey$urlPreviewSetting_$id_ID._(_root);
	@override late final _Translations$misskey$mediaControls_$id_ID mediaControls_ = _Translations$misskey$mediaControls_$id_ID._(_root);
	@override late final _Translations$misskey$remoteLookupErrors_$id_ID remoteLookupErrors_ = _Translations$misskey$remoteLookupErrors_$id_ID._(_root);
	@override late final _Translations$misskey$search_$id_ID search_ = _Translations$misskey$search_$id_ID._(_root);
	@override late final _Translations$misskey$uploader_$id_ID uploader_ = _Translations$misskey$uploader_$id_ID._(_root);
	@override late final _Translations$misskey$watermarkEditor_$id_ID watermarkEditor_ = _Translations$misskey$watermarkEditor_$id_ID._(_root);
	@override late final _Translations$misskey$imageEffector_$id_ID imageEffector_ = _Translations$misskey$imageEffector_$id_ID._(_root);
	@override String get drafts => 'Draf';
	@override late final _Translations$misskey$drafts_$id_ID drafts_ = _Translations$misskey$drafts_$id_ID._(_root);
	@override late final _Translations$misskey$qr_$id_ID qr_ = _Translations$misskey$qr_$id_ID._(_root);
}

// Path: misskey.imageEditing_
class _Translations$misskey$imageEditing_$id_ID extends Translations$misskey$imageEditing_$en_US {
	_Translations$misskey$imageEditing_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$imageEditing_$vars_$id_ID vars_ = _Translations$misskey$imageEditing_$vars_$id_ID._(_root);
}

// Path: misskey.imageFrameEditor_
class _Translations$misskey$imageFrameEditor_$id_ID extends Translations$misskey$imageFrameEditor_$en_US {
	_Translations$misskey$imageFrameEditor_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get header => 'Header';
	@override String get withQrCode => 'QR Code';
	@override String get backgroundColor => 'Warna latar belakang';
	@override String get font => 'Font';
	@override String get fontSerif => 'Serif';
	@override String get fontSansSerif => 'Sans-serif';
}

// Path: misskey.compression_
class _Translations$misskey$compression_$id_ID extends Translations$misskey$compression_$en_US {
	_Translations$misskey$compression_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$compression_$quality_$id_ID quality_ = _Translations$misskey$compression_$quality_$id_ID._(_root);
	@override late final _Translations$misskey$compression_$size_$id_ID size_ = _Translations$misskey$compression_$size_$id_ID._(_root);
}

// Path: misskey.order_
class _Translations$misskey$order_$id_ID extends Translations$misskey$order_$en_US {
	_Translations$misskey$order_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get newest => 'Paling terbaru';
	@override String get oldest => 'Paling terlama';
}

// Path: misskey.chat_
class _Translations$misskey$chat_$id_ID extends Translations$misskey$chat_$en_US {
	_Translations$misskey$chat_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get messages => 'Pesan';
	@override String get noMessagesYet => 'Belum ada pesan';
	@override String get newMessage => 'Pesan baru';
	@override String get individualChat => 'Obrolan pribadi';
	@override String get individualChat_description => 'Lakukan obrolan pribadi dengan orang lain.';
	@override String get roomChat => 'Obrolan grup';
	@override String get roomChat_description => 'Obrolan grup dapat menampung banyak orang.\nKamu juga dapat mengundang orang yang tidak mengijinkan obrolan pribadi apabila mereka menerima undangan.';
	@override String get createRoom => 'Buat grup';
	@override String get inviteUserToChat => 'Undang pengguna untuk memulai obrolan';
	@override String get yourRooms => 'Grup yang dibuat';
	@override String get joiningRooms => 'Grup yang tergabung';
	@override String get invitations => 'Undang';
	@override String get noInvitations => 'Tidak ada undangan';
	@override String get history => 'Riwayat obrolan';
	@override String get noHistory => 'Tidak ada riwayat';
	@override String get noRooms => 'Tidak ada grup';
	@override String get inviteUser => 'Undang pengguna';
	@override String get sentInvitations => 'Undangan yang terkirim';
	@override String get join => 'Gabung';
	@override String get ignore => 'Abaikan';
	@override String get leave => 'Keluar dari grup';
	@override String get members => 'Anggota';
	@override String get searchMessages => 'Cari pesan';
	@override String get home => 'Beranda';
	@override String get send => 'Kirim';
	@override String get newline => 'Baris baru';
	@override String get muteThisRoom => 'Bisukan grup';
	@override String get deleteRoom => 'Hapus grup';
	@override String get chatNotAvailableForThisAccountOrServer => 'Obrolan tidak dinyalakan pada server ini atau untuk akun ini.';
	@override String get chatIsReadOnlyForThisAccountOrServer => 'Obrolan hanya dapat baca saja pada server atau akun ini. Kamu tidak dapat menulis pesan baru, membuat ataupun bergabung pada obrolan grup.';
	@override String get chatNotAvailableInOtherAccount => 'Fungsi obrolan dimatikan untuk akun yang dituju.';
	@override String get cannotChatWithTheUser => 'Tidak dapat memulai obrolan dengan pengguna ini';
	@override String get cannotChatWithTheUser_description => 'Obrolan tidak tersedia atau pihak yang dituju tidak menyalakan fitur obrolan.';
	@override String get youAreNotAMemberOfThisRoomButInvited => 'Kamu bukan partisipan pada grup ini, namun kamu menerima undangan. Mohon terima undangan tersebut untuk bergabung.';
	@override String get doYouAcceptInvitation => 'Apakah kamu menerima undangan ini?';
	@override String get chatWithThisUser => 'Obrolan pengguna';
	@override String get thisUserAllowsChatOnlyFromFollowers => 'Pengguna ini hanya menerima obrolan dari pengikut.';
	@override String get thisUserAllowsChatOnlyFromFollowing => 'Pengguna ini menerima obrolan hanya dari pengguna yang mereka ikuti.';
	@override String get thisUserAllowsChatOnlyFromMutualFollowing => 'Pengguna ini hanya menerima obrolan dari pengguna yang saling mengikuti.';
	@override String get thisUserNotAllowedChatAnyone => 'Pengguna ini tidak menerima obrolan dari siapapun.';
	@override String get chatAllowedUsers => 'Siapa yang kamu bolehkan untuk mengobrol?';
	@override String get chatAllowedUsers_note => 'Kamu dapat mengobrol dengan siapapun yang pernah kamu kirimi pesan obrolan, terlepas dari pengaturan ini.';
	@override late final _Translations$misskey$chat_$chatAllowedUsers_$id_ID chatAllowedUsers_ = _Translations$misskey$chat_$chatAllowedUsers_$id_ID._(_root);
}

// Path: misskey.emojiPalette_
class _Translations$misskey$emojiPalette_$id_ID extends Translations$misskey$emojiPalette_$en_US {
	_Translations$misskey$emojiPalette_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get palettes => 'Palet';
	@override String get enableSyncBetweenDevicesForPalettes => 'Nyalakan penyelarasan palet antar perangkat';
	@override String get paletteForMain => 'Palet utama';
	@override String get paletteForReaction => 'Palet reaksi';
}

// Path: misskey.settings_
class _Translations$misskey$settings_$id_ID extends Translations$misskey$settings_$en_US {
	_Translations$misskey$settings_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get driveBanner => 'Anda dapat mengelola dan mengatur drive, melihat penggunaan, dan mengatur pengaturan unggahan berkas.';
	@override String get pluginBanner => 'Kamu dapat menambahkan fitur klien dengan plugin. Kamu dapat memasang, mengatur dan mengelola plugin masing-masing.';
	@override String get notificationsBanner => 'Anda dapat mengatur tipe dan rentang notifikasi dari peladen dan notifikasi push.';
	@override String get api => 'API';
	@override String get webhook => 'Webhook';
	@override String get contentsUpdateFrequency => 'Frekuensi pembaruan konten';
}

// Path: misskey.preferencesProfile_
class _Translations$misskey$preferencesProfile_$id_ID extends Translations$misskey$preferencesProfile_$en_US {
	_Translations$misskey$preferencesProfile_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get profileName => 'Nama profil';
	@override String get profileNameDescription => 'Tulis nama untuk mengidentifikasi perangkat ini.';
	@override String get profileNameDescription2 => 'Contoh: "PC Utama", "Smartphone"';
	@override String get manageProfiles => 'Kelola Profil';
	@override String get shareSameProfileBetweenDevicesIsNotRecommended => 'Kami tidak menyarankan menggunakan profil yang sama diantara beberapa perangkat yang berbeda.';
	@override String get useSyncBetweenDevicesOptionIfYouWantToSyncSetting => 'Jika terdapat pengaturan yang ingin anda sinkronkan diantara beberapa perangkat yang berbeda, nyalakan opsi "Sinkronisasi pada perangkat yang berbeda" satu per satu untuk setiap perangkat.';
}

// Path: misskey.preferencesBackup_
class _Translations$misskey$preferencesBackup_$id_ID extends Translations$misskey$preferencesBackup_$en_US {
	_Translations$misskey$preferencesBackup_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get autoBackup => 'Pencadangan otomatis';
	@override String get restoreFromBackup => 'Kembalikan dari pencadangan';
	@override String get noBackupsFoundDescription => 'Tidak ada pencadangan otomatis yang ditemukan, namun jika anda pernah membuat cadangan secara manual, anda bisa mengimpor dan mengembalikan pencadangan tersebut.';
	@override String get selectBackupToRestore => 'Pilih pencadangan untuk dikembalikan';
	@override String get youNeedToNameYourProfileToEnableAutoBackup => 'Nama profil harus dibuat untuk menyalakan cadangan otomatis.';
}

// Path: misskey.followApproval_
class _Translations$misskey$followApproval_$id_ID extends Translations$misskey$followApproval_$en_US {
	_Translations$misskey$followApproval_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get remoteDescription => 'Umur dari akun ditentukan dari lamanya waktu sejak peladen mengenalinya pertama kali. Bukan dari tanggal dan jam ketika dibuat oleh peladen aslinya.';
	@override String get useDefault => 'Gunakan pengaturan bawaan (saat ini dinonaktifkan)';
	@override String get custom => 'Jangka waktu yang ditentukan';
	@override String get period => 'Umur akun yang dibutuhkan untuk disetujui';
	@override String get unit => 'Satuan';
	@override String get invalidPeriod => 'Jangka waktu tidak valid. Masukkan durasi 1 detik atau lebih, dalam rentang yang diperbolehkan.';
}

// Path: misskey.accountSettings_
class _Translations$misskey$accountSettings_$id_ID extends Translations$misskey$accountSettings_$en_US {
	_Translations$misskey$accountSettings_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get requireSigninToViewContents => 'Wajib masuk untuk melihat konten';
	@override String get requireSigninToViewContentsDescription1 => 'Mewajibkan masuk untuk melihat semua note dan konten lainnya yang sudah kamu buat. Pengaturan ini akan berdampak mencegah crawler untuk mengumpulkan informasi dari akun kamu.';
	@override String get requireSigninToViewContentsDescription2 => 'Konten tidak akan ditampilkan pada pratinjau URL (OGP), tersematkan di halaman web, atau pada peladen yang tidak mendukung kutipan note.';
	@override String get requireSigninToViewContentsDescription3 => 'Pembatasan ini tidak berlaku pada konten terfederasi dari peladen remot lain.';
	@override String get makeNotesFollowersOnlyBefore => 'Buat note masa lampau ditampilkan hanya untuk pengikut.';
	@override String get makeNotesFollowersOnlyBeforeDescription => 'Ketika fitur ini diaktifkan, hanya pengikut yang dapat melihat note sebelum tanggal dan waktu yang ditentukan atau telah terlihat untuk waktu tertentu. Setelah dinonaktifkan, status publikasi note juga akan dikembalikan seperti semula.';
	@override String get makeNotesHiddenBefore => 'Buat note masa lampau privat.';
	@override String get makeNotesHiddenBeforeDescription => 'Saat fitur ini diaktifkan, note sebelum tanggal dan waktu tertentu hanya akan terlihat oleh anda. Setelah dinonaktifkan, status publikasi note juga akan dikembalikan seperti semula.';
	@override String get mayNotEffectForFederatedNotes => 'Note yang terfederasi pada peladen remote tidak akan berdampak.';
	@override String get mayNotEffectSomeSituations => 'Batasan ini disederhanakan. Kemungkinan tidak berlaku pada situasi tertentu, seperti ketika melihat dari peladen remot atau disaat moderasi.';
	@override String get notesHavePassedSpecifiedPeriod => 'Note setelah waktu yang ditentukan';
	@override String get notesOlderThanSpecifiedDateAndTime => 'Note sebelum waktu yang ditentukan';
}

// Path: misskey.abuseUserReport_
class _Translations$misskey$abuseUserReport_$id_ID extends Translations$misskey$abuseUserReport_$en_US {
	_Translations$misskey$abuseUserReport_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get forward => 'Teruskan';
	@override String get forwardDescription => 'Teruskan laporan ke peladen remot sebagai akun anonim sistem.';
	@override String get resolve => 'Selesai';
	@override String get accept => 'Setuju';
	@override String get reject => 'Tolak';
	@override String get resolveTutorial => 'Jika laporan konten adalah benar/sah, pilih "Terima" untuk menandainya sebagai terselesaikan.\nJika laporan konten adalah tidak benar, pilih "Tolak" untuk mengabaikannya.';
}

// Path: misskey.delivery_
class _Translations$misskey$delivery_$id_ID extends Translations$misskey$delivery_$en_US {
	_Translations$misskey$delivery_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get status => 'Status pengiriman';
	@override String get stop => 'Ditangguhkan';
	@override String get resume => 'Lanjutkan pengiriman';
	@override late final _Translations$misskey$delivery_$type_$id_ID type_ = _Translations$misskey$delivery_$type_$id_ID._(_root);
}

// Path: misskey.bubbleGame_
class _Translations$misskey$bubbleGame_$id_ID extends Translations$misskey$bubbleGame_$en_US {
	_Translations$misskey$bubbleGame_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get howToPlay => 'Cara bermain';
	@override String get hold => 'Tahan';
	@override late final _Translations$misskey$bubbleGame_$score_$id_ID score_ = _Translations$misskey$bubbleGame_$score_$id_ID._(_root);
	@override late final _Translations$misskey$bubbleGame_$howToPlay_$id_ID howToPlay_ = _Translations$misskey$bubbleGame_$howToPlay_$id_ID._(_root);
}

// Path: misskey.announcement_
class _Translations$misskey$announcement_$id_ID extends Translations$misskey$announcement_$en_US {
	_Translations$misskey$announcement_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get forExistingUsers => 'Hanya pengguna yang telah ada';
	@override String get forExistingUsersDescription => 'Pengumuman ini akan dimunculkan ke pengguna yang sudah ada dari titik waktu publikasi jika dinyalakan. Apabila dimatikan, mereka yang baru mendaftar setelah publikasi ini akan juga melihatnya.';
	@override String get needConfirmationToRead => 'Membutuhkan konfirmasi terpisah bahwa telah dibaca';
	@override String get needConfirmationToReadDescription => 'Permintaan terpisah untuk mengonfirmasi menandai pengumuman ini telah dibaca akan ditampilkan apabila fitur ini dinyalakan. Pengumuman ini juga akan dikecualikan dari fungsi "Tandai semua telah dibaca".';
	@override String get autoArchiveAt => 'Tanggal untuk pengarsipan otomatis';
	@override String get autoArchiveAtDescription => 'Pengumuman ini akan otomatis diarsipkan setelah waktu yang telah ditentukan. Jika dikosongkan, maka tidak akan diarsipkan otomatis.';
	@override String get autoArchiveAtMustBeInFuture => 'Tanggal harus diatur pada titik waktu yang akan datang.';
	@override String get end => 'Arsipkan pengumuman';
	@override String get tooManyActiveAnnouncementDescription => 'Terlalu banyak pengumuman dapat memperburuk pengalaman pengguna. Mohon pertimbangkan untuk mengarsipkan pengumuman yang sudah usang/tidak relevan.';
	@override String get readConfirmTitle => 'Tandai telah dibaca?';
	@override String readConfirmText({required Object title}) => 'Aksi ini akan menandai konten dari "${title}" telah dibaca.';
	@override String get shouldNotBeUsedToPresentPermanentInfo => 'Karena dapat berdampak pada pengalaman pengguna untuk pengguna baru, sangat direkomendasikan untuk menggunakan notifikasi secara mengalir daripada tetap.';
	@override String get dialogAnnouncementUxWarn => 'Memiliki dua atau lebih gaya dialog notifikasi secara bersamaan dapat berdampak signifikan pada pengalaman pengguna, mohon untuk menggunakannya dengan hati-hati.';
	@override String get silence => 'Tiada notifikasi';
	@override String get silenceDescription => 'Apabila diaktifkan, notifikasi dari pengumuman ini akan dilewatkan dan pengguna tidak perlu membacanya.';
}

// Path: misskey.initialAccountSetting_
class _Translations$misskey$initialAccountSetting_$id_ID extends Translations$misskey$initialAccountSetting_$en_US {
	_Translations$misskey$initialAccountSetting_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get accountCreated => 'Akun kamu telah sukses dibuat!';
	@override String get letsStartAccountSetup => 'Pertama-tama, ayo atur profilmu dulu.';
	@override String get letsFillYourProfile => 'Pertama, ayo atur profilmu dulu.';
	@override String get profileSetting => 'Pengaturan profil';
	@override String get privacySetting => 'Pengaturan privasi';
	@override String get theseSettingsCanEditLater => 'Kamu selalu bisa mengganti pengaturan ini lain kali.';
	@override String get youCanEditMoreSettingsInSettingsPageLater => 'Ada banyak pengaturan yang dapat kamu atur dari halaman "Pengaturan". Pastikan untuk mengunjungi halaman tersebut nanti.';
	@override String get followUsers => 'Coba ikuti beberapa pengguna yang menarik bagimu untuk membangun lini masa akunmu.';
	@override String pushNotificationDescription({required Object name}) => 'Menyalakan notifikasi dorong akan membuatmu menerima notifikasi dari ${name} secara langsung ke perangkatmu.';
	@override String get initialAccountSettingCompleted => 'Pengaturan profil selesai!';
	@override String haveFun({required Object name}) => 'Selamat menikmati, ${name}!';
	@override String youCanContinueTutorial({required Object name}) => 'Kamu dapat menjutkan ke tutorial dalam bagaimana menggunakan ${name} (Misskey) atau kamu dapat keluar dari pemasangan ini dan langsung menggunakannya segera.';
	@override String get startTutorial => 'Mulai Tutorial';
	@override String get skipAreYouSure => 'Yakin melewati atur profil?';
	@override String get laterAreYouSure => 'Yakin banget untuk atur profil nanti?';
}

// Path: misskey.initialTutorial_
class _Translations$misskey$initialTutorial_$id_ID extends Translations$misskey$initialTutorial_$en_US {
	_Translations$misskey$initialTutorial_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get launchTutorial => 'Lihat Tutorial';
	@override String get title => 'Tutorial';
	@override String get wellDone => 'Kerja bagus!';
	@override String get skipAreYouSure => 'Berhenti dari Tutorial?';
	@override late final _Translations$misskey$initialTutorial_$landing_$id_ID landing_ = _Translations$misskey$initialTutorial_$landing_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$note_$id_ID note_ = _Translations$misskey$initialTutorial_$note_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$reaction_$id_ID reaction_ = _Translations$misskey$initialTutorial_$reaction_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$timeline_$id_ID timeline_ = _Translations$misskey$initialTutorial_$timeline_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$postNote_$id_ID postNote_ = _Translations$misskey$initialTutorial_$postNote_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$id_ID howToMakeAttachmentsSensitive_ = _Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$done_$id_ID done_ = _Translations$misskey$initialTutorial_$done_$id_ID._(_root);
}

// Path: misskey.timelineDescription_
class _Translations$misskey$timelineDescription_$id_ID extends Translations$misskey$timelineDescription_$en_US {
	_Translations$misskey$timelineDescription_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get home => 'Pada linimasa Beranda, kamu dapat melihat catatan dari akun yang kamu ikuti.';
	@override String get local => 'Pada linimasa Lokal, kamu dapat melihat catatan dari semua pengguna yang ada pada peladen ini.';
	@override String get social => 'Linimasa sosial menampilkan catatan dari kedua linimasa Beranda dan Lokal.';
	@override String get global => 'Pada linimasa Global, kamu dapat melihat catatan dari semua peladen yang terhubung.';
}

// Path: misskey.serverRules_
class _Translations$misskey$serverRules_$id_ID extends Translations$misskey$serverRules_$en_US {
	_Translations$misskey$serverRules_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get description => 'Daftar peraturan akan ditampilkan sebelum pendaftaran. Mengatur ringkasan dari Syarat dan Ketentuan sangat direkomendasikan.';
}

// Path: misskey.serverSettings_
class _Translations$misskey$serverSettings_$id_ID extends Translations$misskey$serverSettings_$en_US {
	_Translations$misskey$serverSettings_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get iconUrl => 'URL ikon';
	@override String appIconDescription({required Object host}) => 'Tentukan ikon yang digunakan ketika ${host} ditampilkan sebagai aplikasi.';
	@override String get appIconUsageExample => 'Contoh: Sebagai PWA, atau ketika ditampilkan sebagai markah layar beranda pada ponsel';
	@override String get appIconStyleRecommendation => 'Karena ikon berkemungkinan dipotong menjadi persegi atau lingkaran, ikon dengan margin terwanai di sekeliling konten sangat direkomendasikan.';
	@override String appIconResolutionMustBe({required Object resolution}) => 'Minimum resolusi adalah ${resolution}.';
	@override String get manifestJsonOverride => 'Ambil alih manifest.json';
	@override String get shortName => 'Nama pendek';
	@override String get shortNameDescription => 'Inisial untuk nama instansi yang dapat ditampilkan apabila nama lengkap resmi terlalu panjang.';
	@override String get fanoutTimelineDescription => 'Dapat meningkatkan performa dalam pengambilan data linimasa dan mengurangi beban pada database ketika dinyalakan. Sebagai gantinya, penggunaan memory pada Redis akan meningkan. Pertimbangkan untuk menonaktifkan fitur ini jika mengalami kekurangan memori pada server atau menyebabkan server tidak stabil.';
	@override String get fanoutTimelineDbFallback => 'Fallback ke database';
	@override String get fanoutTimelineDbFallbackDescription => 'Ketika diaktifkan, lini masa akan fallback ke database untuk melakukan kueri tambahan apabila linimasa tidak disimpan dalam cache. Menonaktifkan ini dapat mengurangi beban server dengan mengeliminasi proses fallback, namun dapat berakibat membatasi jarak data dari lini masa yang dapat diambil.';
	@override String get reactionsBufferingDescription => 'Ketika diaktifkan, performa saat membuat reaksi akan meningkat drastis, mengurangi beban database. Namun, penggunaan memori Redis akan meningkat.';
	@override String get remoteNotesCleaning => 'Pembersihan note remote otomatis';
	@override String get remoteNotesCleaning_description => 'Ketika diaktifkan, note yang tidak terpakai dan kadaluarsa dari instansi luar akan dibersihkan secara berkala untuk mencegah membengkaknya database.';
	@override String get remoteNotesCleaningMaxProcessingDuration => 'Waktu maksimum proses pembersihan';
	@override String get remoteNotesCleaningExpiryDaysForEachNotes => 'Hari minimum untuk mempertahankan note';
	@override String get inquiryUrl => 'URL Narahubung';
	@override String get inquiryUrlDescription => 'Cantumkan URL untuk menghubungi pengelola peladen atau laman web berisikan informasi kontak.';
	@override String get openRegistration => 'Buat pendaftaran akun terbuka';
	@override String get openRegistrationWarning => 'Membuka pendaftaran adalah hal yang beresiko. Sangat disarankan untuk memiliki sistem yang sudah ada untuk memantau peladen secara terus menerus dan dapat merespon segera apabila terdapat masalah sebelum menyalakan pengaturan ini.';
	@override String get thisSettingWillAutomaticallyOffWhenModeratorsInactive => 'Jika tidak ada aktivitas moderator tedeteksi selama beberapa waktu, pengaturan ini akan secara otomatis dinonaktifkan untuk mencegah spam.';
	@override String get deliverSuspendedSoftware => 'Software yang ditangguhkan';
	@override String get deliverSuspendedSoftwareDescription => 'Kamu dapat menentukan berbagai nama dan versi dari perangkat lunak peladen untuk menghentikan pengiriman karena kerentanan ataupun alasan lain. Informasi versi ini disediakan oleh peladen dan tidak dijamin keandalannya. Spesifikasi rentang semver dapat digunakan untuk menentukan versi, namun menentukan >=2024.3.1 tidak akan mencakup versi kustom seperti 2024.3.1-custom.0, maka disarankan untuk menggunakan spesifikasi prerelease seperti >=2024.3.1-0';
	@override String get singleUserMode => 'Mode pengguna tunggal';
	@override String get singleUserMode_description => 'Jika kamu hanyalah pengguna satu-satunya pada peladen ini, menyalakan mode ini akan mengoptimalkan performa.';
	@override String get signToActivityPubGet => 'Tanda tangani permintaan GET ActivityPub';
	@override String get signToActivityPubGet_description => 'Pada umumnya, ini harus diaktifkan. Menonaktifkannya dapat mengatasi masalah terkait federasi, namun di sisi lain juga dapat menonaktifkan federasi ke beberapa peladen lainnya.';
	@override String get proxyRemoteFiles => 'Berkas proksi remote';
	@override String get proxyRemoteFiles_description => 'Ketika dinyalakan, peladen akan berperan sebagai proksi menyajikan berkas secara remote. Ini dapat berguna untuk membuat keluku gambar dan melindungi privasi pengguna.';
	@override String get allowExternalApRedirect => 'Bolehkan redirect untuk kueri via ActivityPub';
	@override String get allowExternalApRedirect_description => 'Bila dinyalakan, peladen lain dapat melakukan kueri konten pihak ketiga melalui peladen ini. Namun ini akan mengakibatkan pemalsuan konten.';
	@override String get userGeneratedContentsVisibilityForVisitor => 'Visibilitas konten yang dibuat pengguna untuk pengunjung';
	@override String get userGeneratedContentsVisibilityForVisitor_description => 'Pengaturan ini berguna untuk mencegah masalah yang disebabkan oleh konten tidak pantas tidak sengaja dipublikasi dari peladen remot yang tidak dimoderasi dengan baik melalui peladen kamu.';
	@override String get restartServerSetupWizardConfirm_title => 'Ulangi wisaya pengaturan peladen?';
	@override String get restartServerSetupWizardConfirm_text => 'Beberapa pengaturan saat ini akan diatur ulang.';
	@override String get entrancePageStyle => 'Gaya halaman masuk';
	@override String get showTimelineForVisitor => 'Tampilkan linimasa';
	@override String get showActivitiesForVisitor => 'Tampilkan aktivitas';
	@override late final _Translations$misskey$serverSettings_$userGeneratedContentsVisibilityForVisitor_$id_ID userGeneratedContentsVisibilityForVisitor_ = _Translations$misskey$serverSettings_$userGeneratedContentsVisibilityForVisitor_$id_ID._(_root);
}

// Path: misskey.accountMigration_
class _Translations$misskey$accountMigration_$id_ID extends Translations$misskey$accountMigration_$en_US {
	_Translations$misskey$accountMigration_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get moveFrom => 'Pindahkan akun lain ke akun ini';
	@override String get moveFromSub => 'Buat alias ke akun lain';
	@override String moveFromLabel({required Object n}) => 'Akun asli #${n}';
	@override String get moveFromDescription => 'Kamu harus membuat alias untuk akun asal kamu berpindah ke akun ini\nMasukkan alias akun asal kamu berpindah ke dalam format berikut: @namapengguna@nama.server.com\nUntuk menghapus alias, kosongkan kolom ini (tidak direkomendasikan).';
	@override String get moveTo => 'Pindahkan akun ini ke akun lain';
	@override String get moveToLabel => 'Akun tujuan pindah:';
	@override String get moveCannotBeUndone => 'Pemindahan akun tidak dapat diurungkan.';
	@override String get moveAccountDescription => 'Hal ini akan memindahkan akun kamu ke akun lain.\n　・Pengikut dari akun ini akan secara otomatis dipindahkan ke akun baru\n　・Akun ini akan berhenti mengikuti dari semua pengguna yang sedang kamu ikuti\n　・Kamu akan tidak dapat membuat catatan baru dan lain-lain pada akun ini\n\nMeskipun pemindahan pengikut dilakukan secara otomatis, kamu harus mempersiapkan beberapa langkah secara manual untuk memindahkan daftar pengguna yang sedang kamu ikuti. Untuk melakukan tersebut, lakukan ekspor daftar ikuti yang nantinya dapat kamu impor pada menu pengaturan di akun baru kamu. Prosedur yang sama juga dapat diterapkan pada daftar seperti pengguna yang kamu bisukan atau blokir.\n\n(Penjelasan ini hanya berlaku pada Misskey versi 13.12.0 dan setelahnya. Perangkat lunak ActivityPub lainnya seperti Mastodon berkemungkinan befungsi berbeda.)';
	@override String get moveAccountHowTo => 'Untuk pindah, pertama buat alias untuk akun ini pada akun tujuan kamu berpindah.\nSetelah kamu membuat alias, masukkan akun tujuan kamu berpindah ke dalam format berikut:\n@namapengguna@nama.server.com';
	@override String get startMigration => 'Pindahkan';
	@override String migrationConfirm({required Object account}) => 'Yakin untuk memindahkan akun ini ke ${account}? Sekali dimulai, proses ini tidak dapat dihentikan atau ditarik kembali, dan kamu tidak dapat menggunakan akun ini lagi dalam keadaan asli semula.';
	@override String get movedAndCannotBeUndone => '\nAkun ini telah dipindahkan.\nPemindahan tidak dapat diurungkan.';
	@override String get postMigrationNote => '24 jam setelah pemindahan akun selesai, akun ini akan berhenti mengikuti semua akun yang sedang diikuti. Angka mengikut dan pengikut akan menjadi nol. Untuk menghindari pengikut kamu tidak dapat melihat postingan hanya pengikut saja dalam postingan ini, mereka akan tetap mengikuti akun ini.';
	@override String get movedTo => 'Akun baru tujuan pindah:';
}

// Path: misskey.achievements_
class _Translations$misskey$achievements_$id_ID extends Translations$misskey$achievements_$en_US {
	_Translations$misskey$achievements_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get earnedAt => 'Terbuka pada';
	@override late final _Translations$misskey$achievements_$types_$id_ID types_ = _Translations$misskey$achievements_$types_$id_ID._(_root);
}

// Path: misskey.role_
class _Translations$misskey$role_$id_ID extends Translations$misskey$role_$en_US {
	_Translations$misskey$role_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get new_ => 'Buat peran';
	@override String get edit => 'Sunting peran';
	@override String get name => 'Nama peran';
	@override String get description => 'Deskripsi peran';
	@override String get permission => 'Perijinan peran';
	@override String get descriptionOfPermission => '<b>Moderator</b> dapat melakukan operasi moderasi dasar.\n<b>Administrator</b> dapat mengubah seluruh pengaturan instansi.';
	@override String get assignTarget => 'Tipe tugas';
	@override String get descriptionOfAssignTarget => '<b>Manual</b> untuk mengganti secara manual siapa yang mendapatkan peran ini dan siapa yang tidak.\n<b>Kondisional</b> untuk pengguna secara otomatis dimasukkan atau dihapus dari peran berdasarkan kondisi yang ditentukan.';
	@override String get manual => 'Manual';
	@override String get manualRoles => 'Peran manual';
	@override String get conditional => 'Kondisional';
	@override String get conditionalRoles => 'Peran kondisional';
	@override String get condition => 'Kondisi';
	@override String get isConditionalRole => 'Ini adalah peran kondisional';
	@override String get isPublic => 'Publikkan Peran';
	@override String get descriptionOfIsPublic => 'Siapapun dapat melihat daftar pengguna yang ditugaskan pada peran ini. Tambahan juga peran ini akan ditampilkan ke dalam profil pengguna tentang peran yang ditugaskan.';
	@override String get options => 'Opsi peran';
	@override String get policies => 'Kebijakan';
	@override String get baseRole => 'Templat peran';
	@override String get useBaseValue => 'Gunakan nilai templat peran';
	@override String get chooseRoleToAssign => 'Pilih peran yang ditugaskan';
	@override String get iconUrl => 'URL ikon';
	@override String get asBadge => 'Tampilkan sebagai lencana';
	@override String get descriptionOfAsBadge => 'Ikon peran ini akan ditampilkan bersebelahan dengan username pengguna yang memiliki peran ini jika dinyalakan.';
	@override String get isExplorable => 'Buat peran dapat terjelajahi';
	@override String get descriptionOfIsExplorable => 'Lini masa peran ini dan daftar pengguna dengan peran ini akan dibuat publik apabila dinyalakan.';
	@override String get displayOrder => 'Urutan';
	@override String get descriptionOfDisplayOrder => 'Semakin tinggi angka, semakin tinggi posisi antarmukanya.';
	@override String get canEditMembersByModerator => 'Perbolehkan moderator untuk menyunting daftar anggota untuk peran ini';
	@override String get descriptionOfCanEditMembersByModerator => 'Ketika dinyalakan, moderator beserta administrator dapat menugaskan ataupun mencabut pengguna ke peran ini. Ketika dimatikan, hanya administrator saja yang dapat menugaskan pengguna ke peran ini.';
	@override String get priority => 'Prioritas';
	@override late final _Translations$misskey$role_$priority_$id_ID priority_ = _Translations$misskey$role_$priority_$id_ID._(_root);
	@override late final _Translations$misskey$role_$options_$id_ID options_ = _Translations$misskey$role_$options_$id_ID._(_root);
	@override late final _Translations$misskey$role_$condition_$id_ID condition_ = _Translations$misskey$role_$condition_$id_ID._(_root);
}

// Path: misskey.sensitiveMediaDetection_
class _Translations$misskey$sensitiveMediaDetection_$id_ID extends Translations$misskey$sensitiveMediaDetection_$en_US {
	_Translations$misskey$sensitiveMediaDetection_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get description => 'Mengurangi usaha moderasi peladen dengan mengenali media NSFW secara otomatis menggunakan Pembelajaran Mesin. Fungsi ini akan sedikit menaikkan beban peladen.';
	@override String get sensitivity => 'Sensitivitas deteksi';
	@override String get sensitivityDescription => 'Mengurangi sensitivitas akan mengurangi misdeteksi (false positive) sedangkan meningkatkannya akan menambah misdeteksi (false positive).';
	@override String get setSensitiveFlagAutomatically => 'Tandai sebagai NSFW';
	@override String get setSensitiveFlagAutomaticallyDescription => 'Hasil dari deteksi internal akan dipertahankan meskipun fungsi ini dimatikan.';
	@override String get analyzeVideos => 'Nyalakan analisis terhadap video';
	@override String get analyzeVideosDescription => 'Analisa video sebagai tambahan dari gambar. Ini akan sedikit meningkatkan beban ke peladen.';
}

// Path: misskey.emailUnavailable_
class _Translations$misskey$emailUnavailable_$id_ID extends Translations$misskey$emailUnavailable_$en_US {
	_Translations$misskey$emailUnavailable_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get used => 'Alamat surel ini telah digunakan';
	@override String get format => 'Format tidak valid.';
	@override String get disposable => 'Alamat surel temporer tidak dapat digunakan';
	@override String get mx => 'Peladen alamat surel ini tidak valid';
	@override String get smtp => 'Peladen alamat surel ini tidak merespon';
	@override String get banned => 'Kamu tidak dapat mendaftar dengan alamat surel ini';
}

// Path: misskey.ffVisibility_
class _Translations$misskey$ffVisibility_$id_ID extends Translations$misskey$ffVisibility_$en_US {
	_Translations$misskey$ffVisibility_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get public => 'Publik';
	@override String get followers => 'Tampil untuk pengikut saja';
	@override String get private => 'Tersembunyi';
}

// Path: misskey.signup_
class _Translations$misskey$signup_$id_ID extends Translations$misskey$signup_$en_US {
	_Translations$misskey$signup_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get almostThere => 'Hampir selesai';
	@override String get emailAddressInfo => 'Mohon masukkan alamat surel kamu.';
	@override String emailSent({required Object email}) => 'Konfirmasi surel telah dikirimkan ke alamat surel kamu (${email}). Mohon klik tautan yang tercantum di dalamnya untuk menyelesaikan pembuatan akun.';
}

// Path: misskey.accountDelete_
class _Translations$misskey$accountDelete_$id_ID extends Translations$misskey$accountDelete_$en_US {
	_Translations$misskey$accountDelete_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get accountDelete => 'Hapus akun';
	@override String get mayTakeTime => 'Karena penghapusan akun merupakan proses yang berat dan intensif, kemungkinan dapat membutuhkan waktu untuk menyelesaikan tergantung daripada berapa banyak konten yang kamu buat dan berapa banyak berkas yang telah kamu unggah.';
	@override String get sendEmail => 'Setelah penghapusan akun selesai, pemberitahuan akan dikirimkan ke alamat surel yang terdaftarkan pada akun ini.';
	@override String get requestAccountDelete => 'Minta penghapusan akun';
	@override String get started => 'Penghapusan telah dimulai';
	@override String get inProgress => 'Penghapusan sedang dalam proses';
}

// Path: misskey.ad_
class _Translations$misskey$ad_$id_ID extends Translations$misskey$ad_$en_US {
	_Translations$misskey$ad_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get back => 'Kembali';
	@override String get reduceFrequencyOfThisAd => 'Tampilkan iklan ini lebih sedikit';
	@override String get hide => 'Jangan tampilkan';
	@override String get timezoneinfo => 'Hari dalam satu minggu ditentukan dari zona waktu peladen.';
	@override String get adsSettings => 'Pengaturan iklan';
	@override String get notesPerOneAd => 'Interval penempatan pemutakhiran iklan secara real-time (catatan per iklan)';
	@override String get setZeroToDisable => 'Atur nilai ini ke 0 untuk menonaktifkan pemutakhiran iklan secara real-time';
	@override String get adsTooClose => 'Interval iklan saat ini kemungkinan memperburuk pengalaman pengguna secara signifikan karena diatur pada nilai yang terlalu rendah.';
}

// Path: misskey.forgotPassword_
class _Translations$misskey$forgotPassword_$id_ID extends Translations$misskey$forgotPassword_$en_US {
	_Translations$misskey$forgotPassword_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get enterEmail => 'Masukkan alamat surel yang kamu gunakan pada saat mendaftar. Sebuah tautan untuk mengatur ulang kata sandi kamu akan dikirimkan ke alamat surel tersebut.';
	@override String get ifNoEmail => 'Apabila kamu tidak menggunakan surel pada saat pendaftaran, mohon hubungi admin segera.';
	@override String get contactAdmin => 'Instansi ini tidak mendukung menggunakan alamat surel, mohon kontak admin untuk mengatur ulang password kamu.';
}

// Path: misskey.gallery_
class _Translations$misskey$gallery_$id_ID extends Translations$misskey$gallery_$en_US {
	_Translations$misskey$gallery_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get my => 'Postingan saya';
	@override String get liked => 'Postingan yang disukai';
	@override String get like => 'Suka';
	@override String get unlike => 'Hapus suka';
}

// Path: misskey.email_
class _Translations$misskey$email_$id_ID extends Translations$misskey$email_$en_US {
	_Translations$misskey$email_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$email_$follow_$id_ID follow_ = _Translations$misskey$email_$follow_$id_ID._(_root);
	@override late final _Translations$misskey$email_$receiveFollowRequest_$id_ID receiveFollowRequest_ = _Translations$misskey$email_$receiveFollowRequest_$id_ID._(_root);
}

// Path: misskey.plugin_
class _Translations$misskey$plugin_$id_ID extends Translations$misskey$plugin_$en_US {
	_Translations$misskey$plugin_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get install => 'Memasang plugin';
	@override String get installWarn => 'Mohon jangan memasang plugin yang tidak dapat dipercayai.';
	@override String get manage => 'Manajemen plugin';
	@override String get viewSource => 'Lihat sumber';
	@override String get viewLog => 'Tampilkan log';
}

// Path: misskey.preferencesBackups_
class _Translations$misskey$preferencesBackups_$id_ID extends Translations$misskey$preferencesBackups_$en_US {
	_Translations$misskey$preferencesBackups_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get list => 'Cadangan yang dibuat';
	@override String get saveNew => 'Simpan cadangan baru';
	@override String get loadFile => 'Muat dari berkas';
	@override String get apply => 'Terapkan pada perangkat ini';
	@override String get save => 'Simpan perubahan';
	@override String get inputName => 'Mohon masukkan nama untuk cadangan ini';
	@override String get cannotSave => 'Gagal menyimpan';
	@override String nameAlreadyExists({required Object name}) => 'Cadangan bernama "${name}" sudah ada. Mohon gunakan nama lain.';
	@override String applyConfirm({required Object name}) => 'Apakah kamu yakin untuk menerapkan cadangan "${name}" ke perangkat ini? Pengaturan yang sudah ada di perangkat ini nantinya akan ditimpa.';
	@override String saveConfirm({required Object name}) => 'Simpan cadangan sebagai ${name}?';
	@override String deleteConfirm({required Object name}) => 'Hapus cadangan ${name}?';
	@override String renameConfirm({required Object old, required Object new_}) => 'Ganti cadangan ini dari "${old}" ke "${new_}"?';
	@override String get noBackups => 'Tidak ada cadangan. Kamu dapat mencadangkan pengaturanmu di peladen ini dengan menggunakan "Buat cadangan baru".';
	@override String createdAt({required Object date, required Object time}) => 'Dibuat pada: ${date} ${time}';
	@override String updatedAt({required Object date, required Object time}) => 'Diperbarui pada: ${date} ${time}';
	@override String get cannotLoad => 'Gagal memuat';
	@override String get invalidFile => 'Format berkas tidak valid';
}

// Path: misskey.registry_
class _Translations$misskey$registry_$id_ID extends Translations$misskey$registry_$en_US {
	_Translations$misskey$registry_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get scope => 'Lingkup';
	@override String get key => 'Kunci';
	@override String get keys => 'Kunci';
	@override String get domain => 'Domain';
	@override String get createKey => 'Buat kunci';
}

// Path: misskey.aboutMisskey_
class _Translations$misskey$aboutMisskey_$id_ID extends Translations$misskey$aboutMisskey_$en_US {
	_Translations$misskey$aboutMisskey_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get about => 'Misskey adalah perangkat lunak sumber terbuka yang sedang dikembangkan oleh syuilo sejak 2014.';
	@override String get contributors => 'Kontributor utama';
	@override String get allContributors => 'Seluruh kontributor';
	@override String get source => 'Sumber kode';
	@override String get original => 'Asli';
	@override String thisIsModifiedVersion({required Object name}) => '${name} menggunakan versi modifikasi dari Misskey yang asli.';
	@override String get translation => 'Terjemahkan Misskey';
	@override String get donate => 'Donasi ke Misskey';
	@override String get morePatrons => 'Kami sangat mengapresiasi dukungan dari banyak penolong lain yang tidak tercantum disini. Terima kasih! 🥰';
	@override String get patrons => 'Pendukung';
	@override String get projectMembers => 'Anggota proyek';
}

// Path: misskey.displayOfSensitiveMedia_
class _Translations$misskey$displayOfSensitiveMedia_$id_ID extends Translations$misskey$displayOfSensitiveMedia_$en_US {
	_Translations$misskey$displayOfSensitiveMedia_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get respect => 'Sembunyikan media yang ditandai sensitif';
	@override String get ignore => 'Tampilkan media yang ditandai sensitif';
	@override String get force => 'Sembunyikan semua media';
}

// Path: misskey.instanceTicker_
class _Translations$misskey$instanceTicker_$id_ID extends Translations$misskey$instanceTicker_$en_US {
	_Translations$misskey$instanceTicker_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get none => 'Jangan tampilkan';
	@override String get remote => 'Tampilkan untuk pengguna instansi luar';
	@override String get always => 'Selalu tampilkan';
}

// Path: misskey.serverDisconnectedBehavior_
class _Translations$misskey$serverDisconnectedBehavior_$id_ID extends Translations$misskey$serverDisconnectedBehavior_$en_US {
	_Translations$misskey$serverDisconnectedBehavior_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get reload => 'Muat ulang otomatis';
	@override String get dialog => 'Tampilkan dialog peringatan';
	@override String get quiet => 'Tampilkan peringatan tidak mengganggu';
}

// Path: misskey.channel_
class _Translations$misskey$channel_$id_ID extends Translations$misskey$channel_$en_US {
	_Translations$misskey$channel_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get create => 'Buat Kanal';
	@override String get edit => 'Sunting Kanal';
	@override String get setBanner => 'Setel banner';
	@override String get removeBanner => 'Hapus banner';
	@override String get featured => 'Tren';
	@override String get owned => 'Dimiliki';
	@override String get following => 'Mengikuti';
	@override String usersCount({required Object n}) => '${n} Partisipan';
	@override String notesCount({required Object n}) => 'terdapat ${n} catatan';
	@override String get nameAndDescription => 'Nama dan deskripsi';
	@override String get nameOnly => 'Hanya nama';
	@override String get allowRenoteToExternal => 'Perbolehkan catat ulang dan kutipan di luar dari kanal';
}

// Path: misskey.menuDisplay_
class _Translations$misskey$menuDisplay_$id_ID extends Translations$misskey$menuDisplay_$en_US {
	_Translations$misskey$menuDisplay_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get sideFull => 'Horisontal';
	@override String get sideIcon => 'Horisontal (Ikon)';
	@override String get top => 'Atas';
	@override String get hide => 'Sembunyikan';
}

// Path: misskey.wordMute_
class _Translations$misskey$wordMute_$id_ID extends Translations$misskey$wordMute_$en_US {
	_Translations$misskey$wordMute_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get muteWords => 'Kata yang dibisukan';
	@override String get muteWordsDescription => 'Pisahkan dengan spasi untuk kondisi AND. Pisahkan dengan baris baru untuk kondisi OR.';
	@override String get muteWordsDescription2 => 'Kurung kata kunci dengan garis miring untuk menggunakan ekspresi reguler.';
}

// Path: misskey.instanceMute_
class _Translations$misskey$instanceMute_$id_ID extends Translations$misskey$instanceMute_$en_US {
	_Translations$misskey$instanceMute_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get instanceMuteDescription => 'Pengaturan ini akan membisukan note/renote apa saja dari instansi yang terdaftar, termasuk pengguna yang membalas pengguna lain dalam instansi yang dibisukan.';
	@override String get instanceMuteDescription2 => 'Pisah dengan baris baru';
	@override String get title => 'Sembunyikan note dari instansi terdaftar.';
	@override String get heading => 'Daftar instansi yang akan dibisukan';
}

// Path: misskey.theme_
class _Translations$misskey$theme_$id_ID extends Translations$misskey$theme_$en_US {
	_Translations$misskey$theme_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get explore => 'Jelajahi tema';
	@override String get install => 'Pasang tema';
	@override String get manage => 'Manajer tema';
	@override String get code => 'Kode tema';
	@override String get description => 'Deskripsi';
	@override String installed({required Object name}) => '${name} telah dipasang';
	@override String get installedThemes => 'Tema yang dipasang';
	@override String get builtinThemes => 'Tema bawaan';
	@override String get alreadyInstalled => 'Tema telah dipasang';
	@override String get invalid => 'Format tema tidak valid';
	@override String get make => 'Buat tema';
	@override String get base => 'Dasar';
	@override String get addConstant => 'Tambah konstanta';
	@override String get constant => 'Konstanta';
	@override String get defaultValue => 'Nilai bawaan';
	@override String get color => 'Warna';
	@override String get refProp => 'Referensikan properti';
	@override String get refConst => 'Referensikan konstanta';
	@override String get key => 'Kunci';
	@override String get func => 'Fungsi';
	@override String get funcKind => 'Tipe fungsi';
	@override String get argument => 'Argumen';
	@override String get basedProp => 'Mereferensikan properti';
	@override String get alpha => 'Opasitas';
	@override String get darken => 'Mengelamkan';
	@override String get lighten => 'Menerangkan';
	@override String get inputConstantName => 'Masukkan nama untuk konstanta';
	@override String get importInfo => 'Jika kamu memasukkan kode tema disini, kamu dapat mengimpornya ke penyunting tema';
	@override String deleteConstantConfirm({required Object const_}) => 'apakah kamu ingin menghapus konstanta ${const_}?';
	@override late final _Translations$misskey$theme_$keys$id_ID keys = _Translations$misskey$theme_$keys$id_ID._(_root);
}

// Path: misskey.sfx_
class _Translations$misskey$sfx_$id_ID extends Translations$misskey$sfx_$en_US {
	_Translations$misskey$sfx_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get note => 'Catatan';
	@override String get noteMy => 'Catatan (Saya)';
	@override String get notification => 'Notifikasi';
	@override String get reaction => 'Ketika memilih reaksi';
	@override String get chatMessage => 'Obrolan pengguna';
}

// Path: misskey.soundSettings_
class _Translations$misskey$soundSettings_$id_ID extends Translations$misskey$soundSettings_$en_US {
	_Translations$misskey$soundSettings_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get driveFile => 'Menggunakan berkas audio dalam Drive';
	@override String get driveFileWarn => 'Pilih berkas audio dari Drive';
	@override String get driveFileTypeWarn => 'Berkas ini tidak didukung';
	@override String get driveFileTypeWarnDescription => 'Pilih berkas audio';
	@override String get driveFileDurationWarn => 'Audio ini terlalu panjang';
	@override String get driveFileDurationWarnDescription => 'Audio panjang dapat mengganggu penggunaan Misskey. Masih ingin melanjutkan?';
	@override String get driveFileError => 'Tak bisa memuat audio. Mohon ubah pengaturan';
}

// Path: misskey.ago_
class _Translations$misskey$ago_$id_ID extends Translations$misskey$ago_$en_US {
	_Translations$misskey$ago_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get future => 'Masa depan';
	@override String get justNow => 'Baru saja';
	@override String secondsAgo({required Object n}) => '${n} detik lalu';
	@override String minutesAgo({required Object n}) => '${n} menit lalu';
	@override String hoursAgo({required Object n}) => '${n} jam lalu';
	@override String daysAgo({required Object n}) => '${n} hari lalu';
	@override String weeksAgo({required Object n}) => '${n} minggu lalu';
	@override String monthsAgo({required Object n}) => '${n} bulan lalu';
	@override String yearsAgo({required Object n}) => '${n} tahun lalu';
	@override String get invalid => 'Tidak ada sama sekali disini';
}

// Path: misskey.timeIn_
class _Translations$misskey$timeIn_$id_ID extends Translations$misskey$timeIn_$en_US {
	_Translations$misskey$timeIn_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String seconds({required Object n}) => 'dalam ${n} detik';
	@override String minutes({required Object n}) => 'dalam ${n} menit';
	@override String hours({required Object n}) => 'dalam ${n} jam';
	@override String days({required Object n}) => 'dalam ${n} hari';
	@override String weeks({required Object n}) => 'dalam ${n} minggu';
	@override String months({required Object n}) => 'dalam ${n} bulan';
	@override String years({required Object n}) => 'dalam ${n} tahun';
}

// Path: misskey.time_
class _Translations$misskey$time_$id_ID extends Translations$misskey$time_$en_US {
	_Translations$misskey$time_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get second => 'detik';
	@override String get minute => 'menit';
	@override String get hour => 'jam';
	@override String get day => 'hari';
}

// Path: misskey.x2fa_
class _Translations$misskey$x2fa_$id_ID extends Translations$misskey$x2fa_$en_US {
	_Translations$misskey$x2fa_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get alreadyRegistered => 'Kamu telah mendaftarkan perangkat autentikasi 2-faktor.';
	@override String get registerTOTP => 'Daftarkan aplikasi autentikator';
	@override String step1({required Object a, required Object b}) => 'Pertama, pasang aplikasi autentikasi (seperti ${a} atau ${b}) di perangkat kamu.';
	@override String get step2 => 'Lalu, pindai kode QR yang ada di layar.';
	@override String get step2Uri => 'Masukkan URI berikut jika kamu menggunakan program desktop';
	@override String get step3Title => 'Masukkan kode autentikasi';
	@override String get step3 => 'Masukkan token yang telah disediakan oleh aplikasimu untuk menyelesaikan pemasangan.';
	@override String get setupCompleted => 'Penyetelan autentikasi 2-faktor selesai';
	@override String get step4 => 'Mulai sekarang, upaya login apapun akan meminta token login dari aplikasi autentikasi kamu.';
	@override String get securityKeyNotSupported => 'Peramban kamu tidak mendukung security key.';
	@override String get registerTOTPBeforeKey => 'Mohon atur aplikasi autentikator untuk mendaftarkan security key atau passkey.';
	@override String get securityKeyInfo => 'Kamu dapat memasang autentikasi WebAuthN untuk mengamankan proses login lebih lanjut dengan tidak hanya perangkat keras kunci keamanan yang mendukung FIDO2, namun juga sidik jari atau autentikasi PIN pada perangkatmu.';
	@override String get registerSecurityKey => 'Daftarkan security key atau passkey.';
	@override String get securityKeyName => 'Masukkan nama key.';
	@override String get tapSecurityKey => 'Mohon ikuti peramban kamu untuk mendaftarkan security key atau passkey';
	@override String get removeKey => 'Hapus security key';
	@override String removeKeyConfirm({required Object name}) => 'Hapus cadangan ${name}?';
	@override String get whyTOTPOnlyRenew => 'Aplikasi autentikator tidak dapat dihapus selama security key masih terdaftar.';
	@override String get renewTOTP => 'Atur ulang aplikasi autentikator';
	@override String get renewTOTPConfirm => 'Hal ini akan menyebabkan kode verifikasi dari aplikasi autentikator sebelumnya berhenti bekerja';
	@override String get renewTOTPOk => 'Atur ulang';
	@override String get renewTOTPCancel => 'Tidak sekarang.';
	@override String get checkBackupCodesBeforeCloseThisWizard => 'Sebelum kamu menutup jendela ini, pastikan untuk memperhatikan dan mencadangkan kode cadangan berikut.';
	@override String get backupCodes => 'Kode Pencadangan';
	@override String get backupCodesDescription => 'Kamu dapat menggunakan kode ini untuk mendapatkan akses ke akun kamu apabila berada dalam situasi tidak dapat menggunakan aplikasi autentikasi 2-faktor yang kamu miliki. Setiap kode hanya dapat digunakan satu kali. Mohon simpan kode ini di tempat yang aman.';
	@override String get backupCodeUsedWarning => 'Kode cadangan telah digunakan. Mohon mengatur ulang autentikasi 2-faktor secepatnya apabila kamu sudah tidak dapat menggunakannya lagi.';
	@override String get backupCodesExhaustedWarning => 'Semua kode cadangan telah digunakan. Apabila kamu kehilangan akses pada aplikasi autentikasi 2-faktor milikmu, kamu tidak dapat mengakses akun ini lagi. Mohon atur ulang autentikasi 2-faktor kamu.';
	@override String get moreDetailedGuideHere => 'Berikut panduan detilnya';
}

// Path: misskey.permissions_
class _Translations$misskey$permissions_$id_ID extends Translations$misskey$permissions_$en_US {
	_Translations$misskey$permissions_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get readAccount => 'Lihat informasi akun';
	@override String get writeAccount => 'Sunting informasi akun';
	@override String get readBlocks => 'Lihat daftar orang yang diblokir';
	@override String get writeBlocks => 'Sunting daftar orang yang diblokir';
	@override String get readDrive => 'Akses berkas dan folder drive';
	@override String get writeDrive => 'Sunting atau hapus berkas dan folder drive';
	@override String get readFavorites => 'Lihat daftar favorit';
	@override String get writeFavorites => 'Sunting daftar favorit';
	@override String get readFollowing => 'Lihat informasi mengikuti';
	@override String get writeFollowing => 'Ikuti atau Stop Ikuti akun lain';
	@override String get readMessaging => 'Lihat obrolan';
	@override String get writeMessaging => 'Buat atau hapus obrolan';
	@override String get readMutes => 'Lihat daftar orang yang dibisukan';
	@override String get writeMutes => 'Sunting daftar orang yang dibisukan';
	@override String get writeNotes => 'Buat atau hapus catatan';
	@override String get readNotifications => 'Lihat notifikasi';
	@override String get writeNotifications => 'Sunting notifikasi';
	@override String get readReactions => 'Lihat reaksi';
	@override String get writeReactions => 'Sunting reaksi';
	@override String get writeVotes => 'Beri suara';
	@override String get readPages => 'Lihat halaman';
	@override String get writePages => 'Sunting atau hapus halaman';
	@override String get readPageLikes => 'Lihat suka pada halaman';
	@override String get writePageLikes => 'Sunting suka pada Halaman';
	@override String get readUserGroups => 'Lihat grup pengguna';
	@override String get writeUserGroups => 'Sunting atau hapus grup pengguna';
	@override String get readChannels => 'Lihat Kanal';
	@override String get writeChannels => 'Sunting Kanal';
	@override String get readGallery => 'Lihat galeri';
	@override String get writeGallery => 'Sunting galeri';
	@override String get readGalleryLikes => 'Lihat daftar postingan galeri yang disukai';
	@override String get writeGalleryLikes => 'Sunting daftar postingan galeri yang disukai';
	@override String get readFlash => 'Lihat Play';
	@override String get writeFlash => 'Sunting Play';
	@override String get readFlashLikes => 'Lihat daftar Play yang disukai';
	@override String get writeFlashLikes => 'Sunting daftar Play yang disukai';
	@override String get readAdminAbuseUserReports => 'Lihat laporan pengguna';
	@override String get writeAdminDeleteAccount => 'Hapus akun pengguna';
	@override String get writeAdminDeleteAllFilesOfAUser => 'Hapus semua berkas dari seorang pengguna';
	@override String get readAdminIndexStats => 'Lihat statistik indeks basis data';
	@override String get readAdminTableStats => 'Lihat statistik tabel basis data';
	@override String get readAdminUserIps => 'Lihat alamat IP pengguna';
	@override String get readAdminMeta => 'Lihat metadata instansi';
	@override String get writeAdminResetPassword => 'Atur ulang kata sandi pengguna';
	@override String get writeAdminResolveAbuseUserReport => 'Selesaikan laporan pengguna';
	@override String get writeAdminSendEmail => 'Mengirim surel';
	@override String get readAdminServerInfo => 'Lihat informasi peladen';
	@override String get readAdminShowModerationLog => 'Lihat log moderasi';
	@override String get readAdminShowUser => 'Lihat informasi pengguna privat';
	@override String get writeAdminSuspendUser => 'Tangguhkan pengguna';
	@override String get writeAdminUnsetUserAvatar => 'Hapus avatar pengguna';
	@override String get writeAdminUnsetUserBanner => 'Hapus banner pengguna';
	@override String get writeAdminUnsuspendUser => 'Batalkan penangguhan pengguna';
	@override String get writeAdminMeta => 'Kelola metadata instansi';
	@override String get writeAdminUserNote => 'Kelola moderasi catatan';
	@override String get writeAdminRoles => 'Kelola peran';
	@override String get readAdminRoles => 'Lihat peran';
	@override String get writeAdminRelays => 'Kelola relay';
	@override String get readAdminRelays => 'Lihat relay';
	@override String get writeAdminInviteCodes => 'Kelola kode undangan';
	@override String get readAdminInviteCodes => 'Lihat kode undangan';
	@override String get writeAdminAnnouncements => 'Kelola pengumuman';
	@override String get readAdminAnnouncements => 'Lihat Pengumuman';
	@override String get writeAdminAvatarDecorations => 'Kelola dekorasi avatar';
	@override String get readAdminAvatarDecorations => 'Lihat dekorasi avatar';
	@override String get writeAdminFederation => 'Kelola data federasi';
	@override String get writeAdminAccount => 'Kelola akun pengguna';
	@override String get readAdminAccount => 'Lihat akun pengguna';
	@override String get writeAdminEmoji => 'Kelola emoji';
	@override String get readAdminEmoji => 'Lihat emoji';
	@override String get writeAdminQueue => 'Kelola antrian kerja';
	@override String get readAdminQueue => 'Lihat informasi antrian kerja';
	@override String get writeAdminPromo => 'Kelola catatan promosi';
	@override String get writeAdminDrive => 'Kelola drive pengguna';
	@override String get readAdminDrive => 'Kelola informasi drive pengguna';
	@override String get readAdminStream => 'Gunakan API WebSocket untuk Admin';
	@override String get writeAdminAd => 'Kelola iklan';
	@override String get readAdminAd => 'Lihat iklan';
	@override String get writeInviteCodes => 'Membuat kode undangan';
	@override String get readInviteCodes => 'Mendapatkan kode undangan';
	@override String get writeClipFavorite => 'Kelola klip yang difavoritkan';
	@override String get readClipFavorite => 'Lihat klip yang difavoritkan';
	@override String get readFederation => 'Mendapatkan data federasi';
	@override String get writeReportAbuse => 'Melaporkan pelanggaran';
	@override String get writeChat => 'Buat atau hapus obrolan';
}

// Path: misskey.auth_
class _Translations$misskey$auth_$id_ID extends Translations$misskey$auth_$en_US {
	_Translations$misskey$auth_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get shareAccessTitle => 'Mendapatkan ijin akses aplikasi';
	@override String shareAccess({required Object name}) => 'Apakah kamu ingin mengijinkan "${name}" untuk mengakses akun ini?';
	@override String get shareAccessAsk => 'Apakah kamu ingin mengijinkan aplikasi ini untuk mengakses akun kamu?';
	@override String permission({required Object name}) => '${name} meminta ijin berikut';
	@override String get permissionAsk => 'Aplikasi ini membutuhkan beberapa ijin, yaitu:';
	@override String get pleaseGoBack => 'Mohon kembali ke aplikasi kamu';
	@override String get callback => 'Mengembalikan kamu ke aplikasi';
	@override String get denied => 'Akses ditolak';
	@override String get pleaseLogin => 'Mohon masuk untuk otorisasi aplikasi.';
	@override String get alreadyAuthorized => 'Aplikasi ini sudah memiliki ijin akses.';
}

// Path: misskey.antennaSources_
class _Translations$misskey$antennaSources_$id_ID extends Translations$misskey$antennaSources_$en_US {
	_Translations$misskey$antennaSources_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get all => 'Semua catatan';
	@override String get homeTimeline => 'Catatan dari pengguna yang diikuti';
	@override String get users => 'Catatan dari pengguna tertentu';
	@override String get userList => 'Catatan dari daftar tertentu';
	@override String get userBlacklist => 'Semua catatan kecuali untuk satu pengguna atau lebih yang telah ditentukan';
}

// Path: misskey.weekday_
class _Translations$misskey$weekday_$id_ID extends Translations$misskey$weekday_$en_US {
	_Translations$misskey$weekday_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get sunday => 'Minggu';
	@override String get monday => 'Senin';
	@override String get tuesday => 'Selasa';
	@override String get wednesday => 'Rabu';
	@override String get thursday => 'Kamis';
	@override String get friday => 'Jumat';
	@override String get saturday => 'Sabtu';
}

// Path: misskey.widgets_
class _Translations$misskey$widgets_$id_ID extends Translations$misskey$widgets_$en_US {
	_Translations$misskey$widgets_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get instanceInfo => 'Informasi Instansi';
	@override String get memo => 'Catatan memo';
	@override String get notifications => 'Notifikasi';
	@override String get timeline => 'Lini masa';
	@override String get calendar => 'Kalender';
	@override String get trends => 'Tren';
	@override String get clock => 'Jam';
	@override String get rss => 'Pembaca RSS';
	@override String get rssTicker => 'RSS-Ticker';
	@override String get activity => 'Aktivitas';
	@override String get photos => 'Foto';
	@override String get digitalClock => 'Jam digital';
	@override String get unixClock => 'Jam UNIX';
	@override String get federation => 'Federasi';
	@override String get instanceCloud => 'Instansi awan';
	@override String get postForm => 'Buat catatan';
	@override String get slideshow => 'Slideshow';
	@override String get button => 'Tombol';
	@override String get onlineUsers => 'Pengguna online';
	@override String get jobQueue => 'Antrian kerja';
	@override String get serverMetric => 'Statistik peladen';
	@override String get aiscript => 'Konsol AiScript';
	@override String get aiscriptApp => 'Aplikasi AiScript';
	@override String get aichan => 'Ai';
	@override String get userList => 'Daftar pengguna';
	@override late final _Translations$misskey$widgets_$userList_$id_ID userList_ = _Translations$misskey$widgets_$userList_$id_ID._(_root);
	@override String get clicker => 'Pengeklik';
	@override String get birthdayFollowings => 'Pengguna yang merayakan hari ulang tahunnya hari ini';
	@override String get chat => 'Obrolan pengguna';
}

// Path: misskey.widgetOptions_
class _Translations$misskey$widgetOptions_$id_ID extends Translations$misskey$widgetOptions_$en_US {
	_Translations$misskey$widgetOptions_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get height => 'Tinggi';
	@override late final _Translations$misskey$widgetOptions_$button_$id_ID button_ = _Translations$misskey$widgetOptions_$button_$id_ID._(_root);
	@override late final _Translations$misskey$widgetOptions_$clock_$id_ID clock_ = _Translations$misskey$widgetOptions_$clock_$id_ID._(_root);
	@override late final _Translations$misskey$widgetOptions_$jobQueue_$id_ID jobQueue_ = _Translations$misskey$widgetOptions_$jobQueue_$id_ID._(_root);
	@override late final _Translations$misskey$widgetOptions_$rss_$id_ID rss_ = _Translations$misskey$widgetOptions_$rss_$id_ID._(_root);
	@override late final _Translations$misskey$widgetOptions_$rssTicker_$id_ID rssTicker_ = _Translations$misskey$widgetOptions_$rssTicker_$id_ID._(_root);
	@override late final _Translations$misskey$widgetOptions_$birthdayFollowings_$id_ID birthdayFollowings_ = _Translations$misskey$widgetOptions_$birthdayFollowings_$id_ID._(_root);
}

// Path: misskey.cw_
class _Translations$misskey$cw_$id_ID extends Translations$misskey$cw_$en_US {
	_Translations$misskey$cw_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get hide => 'Sembunyikan';
	@override String get show => 'Lihat konten';
	@override String chars({required Object count}) => '${count} karakter';
	@override String files({required Object count}) => '${count} berkas';
}

// Path: misskey.poll_
class _Translations$misskey$poll_$id_ID extends Translations$misskey$poll_$en_US {
	_Translations$misskey$poll_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get noOnlyOneChoice => 'Dibutuhkan sedikitnya dua pilihan';
	@override String choiceN({required Object n}) => 'Pilihan ${n}';
	@override String get noMore => 'Kamu tidak dapat menambahkan pilihan lagi';
	@override String get canMultipleVote => 'Bolehkan memilih banyak';
	@override String get expiration => 'Batas akhir';
	@override String get infinite => 'Selamanya';
	@override String get at => 'Berakhir pada...';
	@override String get after => 'Berakhir setelah...';
	@override String get deadlineDate => 'Tanggal batas akhir';
	@override String get deadlineTime => 'jam';
	@override String get duration => 'Durasi';
	@override String votesCount({required Object n}) => '${n} suara';
	@override String totalVotes({required Object n}) => 'Total ${n} suara';
	@override String get vote => 'Beri suara';
	@override String get showResult => 'Lihat hasil';
	@override String get voted => 'Telah memilih';
	@override String get closed => 'Telah berakhir';
	@override String remainingDays({required Object d, required Object h}) => 'Berakhir dalam ${d} hari ${h} jam';
	@override String remainingHours({required Object h, required Object m}) => 'Berakhir dalam ${h} jam ${m} menit';
	@override String remainingMinutes({required Object m, required Object s}) => 'Berakhir dalam ${m} menit ${s} detik';
	@override String remainingSeconds({required Object s}) => 'Berakhir dalam ${s} detik';
}

// Path: misskey.visibility_
class _Translations$misskey$visibility_$id_ID extends Translations$misskey$visibility_$en_US {
	_Translations$misskey$visibility_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get public => 'Publik';
	@override String get publicDescription => 'Catat ke lini masa global';
	@override String get home => 'Beranda';
	@override String get homeDescription => 'Catat ke lini masa beranda saja';
	@override String get followers => 'Pengikut';
	@override String get followersDescription => 'Catat ke pengikut saja';
	@override String get specified => 'Langsung';
	@override String get specifiedDescription => 'Catat ke pengguna yang ditentukan saja';
	@override String get disableFederation => 'Matikan federasi';
	@override String get disableFederationDescription => 'Jangan kirimkan ke instansi lain';
}

// Path: misskey.postForm_
class _Translations$misskey$postForm_$id_ID extends Translations$misskey$postForm_$en_US {
	_Translations$misskey$postForm_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get quitInspiteOfThereAreUnuploadedFilesConfirm => 'Terdapat berkas yang masih belum diunggah, apakah kamu ingin membuangnya dan menutup form ini?';
	@override String get uploaderTip => 'Berkas belum selesai diunggah. Dari menu berkas, kamu dapat mengubah nama, memotong gambar, memberi tanda air, dan mengompres berkas. Berkas akan diunggah otomatis ketika kamu menerbitkan note.';
	@override String get replyPlaceholder => 'Balas ke catatan ini...';
	@override String get quotePlaceholder => 'Kutip catatan ini...';
	@override String get channelPlaceholder => 'Posting ke kanal';
	@override String get showHowToUse => 'Tampilkan cara untuk menggunakan form ini';
	@override late final _Translations$misskey$postForm_$howToUse_$id_ID howToUse_ = _Translations$misskey$postForm_$howToUse_$id_ID._(_root);
	@override late final _Translations$misskey$postForm_$placeholders_$id_ID placeholders_ = _Translations$misskey$postForm_$placeholders_$id_ID._(_root);
}

// Path: misskey.profile_
class _Translations$misskey$profile_$id_ID extends Translations$misskey$profile_$en_US {
	_Translations$misskey$profile_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nama';
	@override String get username => 'Nama Pengguna';
	@override String get description => 'Bio';
	@override String get youCanIncludeHashtags => 'Kamu juga dapat menambahkan tagar ke dalam bio.';
	@override String get metadata => 'Informasi tambahan';
	@override String get metadataEdit => 'Sunting informasi tambahan';
	@override String get metadataDescription => 'Kamu dapat menampilkan hingga 4 bagian informasi tambahan ke dalam profilmu.';
	@override String get metadataLabel => 'Label';
	@override String get metadataContent => 'Isi';
	@override String get changeAvatar => 'Ubah avatar';
	@override String get changeBanner => 'Ubah header';
	@override String get verifiedLinkDescription => 'Dengan memasukkan URL yang mengandung tautan ke profil kamu di sini, ikon verifikasi kepemilikan dapat ditampilkan di sebelah kolom ini.';
	@override String avatarDecorationMax({required Object max}) => 'Dapat ditambahkan hingga ${max} dekorasi.';
}

// Path: misskey.exportOrImport_
class _Translations$misskey$exportOrImport_$id_ID extends Translations$misskey$exportOrImport_$en_US {
	_Translations$misskey$exportOrImport_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get allNotes => 'Semua catatan';
	@override String get favoritedNotes => 'Catatan favorit';
	@override String get clips => 'Klip';
	@override String get followingList => 'Ikuti';
	@override String get muteList => 'Bisukan';
	@override String get blockingList => 'Blokir';
	@override String get userLists => 'Daftar';
	@override String get excludeMutingUsers => 'Kecualikan pengguna yang dibisukan';
	@override String get excludeInactiveUsers => 'Kecualikan pengguna tidak aktif';
	@override String get withReplies => 'Termasuk balasan dari pengguna yang diimpor ke dalam lini masa';
}

// Path: misskey.charts_
class _Translations$misskey$charts_$id_ID extends Translations$misskey$charts_$en_US {
	_Translations$misskey$charts_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get federation => 'Federasi';
	@override String get apRequest => 'Permintaan';
	@override String get usersIncDec => 'Perbedaan dalam # pengguna';
	@override String get usersTotal => 'Jumlah # pengguna';
	@override String get activeUsers => 'Pengguna aktif';
	@override String get notesIncDec => 'Perbedaan # dalam catatan';
	@override String get localNotesIncDec => 'Perbedaan # dalam catatan lokal';
	@override String get remoteNotesIncDec => 'Perbedaan # dalam catatan instansi luar';
	@override String get notesTotal => 'Total # catatan';
	@override String get filesIncDec => 'Perbedaan # dalam berkas';
	@override String get filesTotal => 'Jumlah # berkas';
	@override String get storageUsageIncDec => 'Perbedaan dalam penggunaan penyimpanan';
	@override String get storageUsageTotal => 'Jumlah penggunaan penyimpanan';
}

// Path: misskey.instanceCharts_
class _Translations$misskey$instanceCharts_$id_ID extends Translations$misskey$instanceCharts_$en_US {
	_Translations$misskey$instanceCharts_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get requests => 'Permintaan';
	@override String get users => 'Perbedaan dalam # pengguna';
	@override String get usersTotal => 'Jumlah # pengguna kumulatif';
	@override String get notes => 'Perbedaan # dalam catatan';
	@override String get notesTotal => 'Jumlah # catatan kumulatif';
	@override String get ff => 'Perbedaan jumlah # dalam pengikut';
	@override String get ffTotal => 'Jumlah # pengikut kumulatif';
	@override String get cacheSize => 'Perbedaan dalam ukuran tembolok';
	@override String get cacheSizeTotal => 'Total ukuran tembolok kumulatif';
	@override String get files => 'Perbedaan dalam # berkas';
	@override String get filesTotal => 'Jumlah # berkas kumulatif';
}

// Path: misskey.timelines_
class _Translations$misskey$timelines_$id_ID extends Translations$misskey$timelines_$en_US {
	_Translations$misskey$timelines_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get home => 'Beranda';
	@override String get local => 'Lokal';
	@override String get social => 'Sosial';
	@override String get global => 'Global';
}

// Path: misskey.play_
class _Translations$misskey$play_$id_ID extends Translations$misskey$play_$en_US {
	_Translations$misskey$play_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get new_ => 'Membuat Permainan';
	@override String get edit => 'Menyunting Permainan';
	@override String get created => 'Permainan sudah dibuat';
	@override String get updated => 'Permainan sudah diperbaharui';
	@override String get deleted => 'Hapus permainan';
	@override String get pageSetting => 'Pengaturan permainan';
	@override String get editThisPage => 'Sunting Permainan ini';
	@override String get viewSource => 'Lihat sumber';
	@override String get my => 'Permainan saya';
	@override String get liked => 'Permainan Disukai';
	@override String get featured => 'Populer';
	@override String get title => 'Judul';
	@override String get script => 'Script';
	@override String get summary => 'Deskripsi';
	@override String get visibilityDescription => 'Membuat catatan ini privat berarti tidak akan terlihat pada profil kamu, namun siapapun yang memiliki URL dari catatan ini akan dapat mengaksesnya.';
}

// Path: misskey.pages_
class _Translations$misskey$pages_$id_ID extends Translations$misskey$pages_$en_US {
	_Translations$misskey$pages_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get newPage => 'Buat halaman baru';
	@override String get editPage => 'Sunting halaman';
	@override String get readPage => 'Lihat sumber kode aktif';
	@override String get pageSetting => 'Pengaturan Halaman';
	@override String get nameAlreadyExists => 'URL Halaman yang ditentukan sudah ada';
	@override String get invalidNameTitle => 'URL Halaman yang ditentukan tidak valid';
	@override String get invalidNameText => 'Cek apabila Halaman tidak kosong';
	@override String get editThisPage => 'Sunting Halaman ini';
	@override String get viewSource => 'Lihat sumber';
	@override String get viewPage => 'Lihat Halaman';
	@override String get like => 'Suka';
	@override String get unlike => 'Hapus suka';
	@override String get my => 'Halaman saya';
	@override String get liked => 'Halaman yang disukai';
	@override String get featured => 'Populer';
	@override String get inspector => 'Inspektor';
	@override String get contents => 'Konten';
	@override String get content => 'Blokir Halaman';
	@override String get variables => 'Variabel';
	@override String get title => 'Judul';
	@override String get url => 'URL Halaman';
	@override String get summary => 'Ringkasan Halaman';
	@override String get alignCenter => 'Tengah';
	@override String get hideTitleWhenPinned => 'Sembunyikan judul halaman saat disematkan ke profil';
	@override String get font => 'Font';
	@override String get fontSerif => 'Serif';
	@override String get fontSansSerif => 'Sans-serif';
	@override String get eyeCatchingImageSet => 'Setel gambar yang menarik';
	@override String get eyeCatchingImageRemove => 'Hapus gambar yang menarik';
	@override String get chooseBlock => 'Tambahkan blokir';
	@override String get selectType => 'Pilih jenis';
	@override String get contentBlocks => 'Konten';
	@override String get inputBlocks => 'Masukan';
	@override String get specialBlocks => 'Khusus';
	@override late final _Translations$misskey$pages_$blocks$id_ID blocks = _Translations$misskey$pages_$blocks$id_ID._(_root);
}

// Path: misskey.relayStatus_
class _Translations$misskey$relayStatus_$id_ID extends Translations$misskey$relayStatus_$en_US {
	_Translations$misskey$relayStatus_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get requesting => 'Menunggu';
	@override String get accepted => 'Disetujui';
	@override String get rejected => 'Ditolak';
}

// Path: misskey.notification_
class _Translations$misskey$notification_$id_ID extends Translations$misskey$notification_$en_US {
	_Translations$misskey$notification_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get fileUploaded => 'Berkas telah berhasil diunggah';
	@override String youGotMention({required Object name}) => '${name} meyebut kamu';
	@override String youGotReply({required Object name}) => '${name} membalas kamu';
	@override String youGotQuote({required Object name}) => '${name} mengutip kamu';
	@override String youRenoted({required Object name}) => '${name} me-renote kamu';
	@override String get youWereFollowed => 'Mengikuti kamu';
	@override String get youReceivedFollowRequest => 'Kamu menerima permintaan mengikuti';
	@override String get yourFollowRequestAccepted => 'Permintaan mengikuti kamu telah diterima';
	@override String get pollEnded => 'Hasil Kuesioner telah keluar';
	@override String get scheduledNotePosted => 'Note terjadwal sudah diunggah';
	@override String get scheduledNotePostFailed => 'Gagal mengunggah note terjadwal';
	@override String get newNote => 'Catatan baru';
	@override String unreadAntennaNote({required Object name}) => 'Antena ${name}';
	@override String get roleAssigned => 'Peran Diberikan';
	@override String get chatRoomInvitationReceived => 'Kamu telah diundang ke dalam ruang chat';
	@override String get emptyPushNotificationMessage => 'Pembaruan notifikasi dorong';
	@override String get achievementEarned => 'Pencapaian didapatkan';
	@override String get testNotification => 'Tes notifikasi';
	@override String get checkNotificationBehavior => 'Cek tampilan notifikasi';
	@override String get sendTestNotification => 'Kirim tes notifikasi';
	@override String get notificationWillBeDisplayedLikeThis => 'Notifikasi akan terlihat seperti ini';
	@override String reactedBySomeUsers({required Object n}) => '${n} orang memberikan reaksi';
	@override String likedBySomeUsers({required Object n}) => '${n} pengguna menyukai catatan kamu';
	@override String renotedBySomeUsers({required Object n}) => '${n} orang telah merenote';
	@override String followedBySomeUsers({required Object n}) => '${n} orang telah mengikuti';
	@override String get flushNotification => 'Bersihkan notifikasi';
	@override String exportOfXCompleted({required Object x}) => 'Berhasil mengekspor ${x}';
	@override String get login => 'Seseorang telah masuk';
	@override String get createToken => 'Token akses berhasil dibuat';
	@override String createTokenDescription({required Object text}) => 'Jika anda tidak tahu apa-apa, hapus token akses melalui "${text}".';
	@override late final _Translations$misskey$notification_$types_$id_ID types_ = _Translations$misskey$notification_$types_$id_ID._(_root);
	@override late final _Translations$misskey$notification_$actions_$id_ID actions_ = _Translations$misskey$notification_$actions_$id_ID._(_root);
}

// Path: misskey.deck_
class _Translations$misskey$deck_$id_ID extends Translations$misskey$deck_$en_US {
	_Translations$misskey$deck_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get alwaysShowMainColumn => 'Selalu tampilkan kolom utama';
	@override String get columnAlign => 'Luruskan kolom';
	@override String get addColumn => 'Tambahkan kolom';
	@override String get newNoteNotificationSettings => 'Pengaturan notifikasi untuk note baru';
	@override String get configureColumn => 'Atur kolom';
	@override String get swapLeft => 'Pindah ke kiri';
	@override String get swapRight => 'Pindah ke kanan';
	@override String get swapUp => 'Pindah ke atas';
	@override String get swapDown => 'Pindah ke bawah';
	@override String get stackLeft => 'Tumpukkan di kolom kiri';
	@override String get popRight => 'Keluarkan di kanan';
	@override String get profile => 'Profil';
	@override String get newProfile => 'Profil baru';
	@override String get deleteProfile => 'Hapus profil';
	@override String get introduction => 'Buat antarmuka sempurna untukmu dengan menata kolom secara bebas!';
	@override String get introduction2 => 'Klik "+" pada kanan layar untuk menambahkan kolom baru kapanpun yang kamu mau.';
	@override String get widgetsIntroduction => 'Mohon pilih "Sunting gawit" pada menu kolom dan tambahkan gawit.';
	@override String get useSimpleUiForNonRootPages => 'Gunakan antarmuka sederhana ke halaman yang dituju';
	@override String get usedAsMinWidthWhenFlexible => 'Lebar minimum akan digunakan untuk ini ketika opsi "Atur-otomatis lebar" dinyalakan';
	@override String get flexible => 'Atur-otomatis lebar';
	@override late final _Translations$misskey$deck_$howToUse_$id_ID howToUse_ = _Translations$misskey$deck_$howToUse_$id_ID._(_root);
	@override late final _Translations$misskey$deck_$columns_$id_ID columns_ = _Translations$misskey$deck_$columns_$id_ID._(_root);
}

// Path: misskey.dialog_
class _Translations$misskey$dialog_$id_ID extends Translations$misskey$dialog_$en_US {
	_Translations$misskey$dialog_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String charactersExceeded({required Object current, required Object max}) => 'Kamu telah melebihi batas karakter maksimum! Saat ini pada ${current} dari ${max}.';
	@override String charactersBelow({required Object current, required Object min}) => 'Kamu berada di bawah batas minimum karakter! Saat ini pada ${current} dari ${min}.';
}

// Path: misskey.disabledTimeline_
class _Translations$misskey$disabledTimeline_$id_ID extends Translations$misskey$disabledTimeline_$en_US {
	_Translations$misskey$disabledTimeline_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lini masa dinonaktifkan';
	@override String get description => 'Saat ini kamu tidak dapat menggunakan lini masa ini karena peran kamu saat ini.';
}

// Path: misskey.drivecleaner_
class _Translations$misskey$drivecleaner_$id_ID extends Translations$misskey$drivecleaner_$en_US {
	_Translations$misskey$drivecleaner_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get orderBySizeDesc => 'Ukuran berkas (Turun)';
	@override String get orderByCreatedAtAsc => 'Tanggal (Naik)';
}

// Path: misskey.webhookSettings_
class _Translations$misskey$webhookSettings_$id_ID extends Translations$misskey$webhookSettings_$en_US {
	_Translations$misskey$webhookSettings_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get createWebhook => 'Buat Webhook';
	@override String get modifyWebhook => 'Sunting Webhook';
	@override String get name => 'Nama';
	@override String get secret => 'Secret';
	@override String get active => 'Aktif';
	@override late final _Translations$misskey$webhookSettings_$events_$id_ID events_ = _Translations$misskey$webhookSettings_$events_$id_ID._(_root);
	@override String get deleteConfirm => 'Apakah kamu yakin ingin menghapus Webhook?';
}

// Path: misskey.abuseReport_
class _Translations$misskey$abuseReport_$id_ID extends Translations$misskey$abuseReport_$en_US {
	_Translations$misskey$abuseReport_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$abuseReport_$notificationRecipient_$id_ID notificationRecipient_ = _Translations$misskey$abuseReport_$notificationRecipient_$id_ID._(_root);
}

// Path: misskey.moderationLogTypes_
class _Translations$misskey$moderationLogTypes_$id_ID extends Translations$misskey$moderationLogTypes_$en_US {
	_Translations$misskey$moderationLogTypes_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get createRole => 'Peran telah dibuat';
	@override String get deleteRole => 'Peran telah dihapus';
	@override String get updateRole => 'Peran telah diperbaharui';
	@override String get assignRole => 'Yang ditugaskan dalam peran';
	@override String get unassignRole => 'Dihapus dari peran';
	@override String get suspend => 'Tangguhkan';
	@override String get unsuspend => 'Batal ditangguhkan';
	@override String get addCustomEmoji => 'Emoji kustom ditambahkan';
	@override String get updateCustomEmoji => 'Emoji kustom diperbaharui';
	@override String get deleteCustomEmoji => 'Emoji kustom dihapus';
	@override String get updateServerSettings => 'Pengaturan peladen diperbaharui';
	@override String get updateUserNote => 'Catatan moderasi diperbaharui';
	@override String get deleteDriveFile => 'Berkas dihapus';
	@override String get deleteNote => 'Catatan dihapus';
	@override String get createGlobalAnnouncement => 'Pengumuman global dibuat';
	@override String get createUserAnnouncement => 'Pengumuman pengguna dibuat';
	@override String get updateGlobalAnnouncement => 'Pengumuman global diperbaharui';
	@override String get updateUserAnnouncement => 'Pengumuman pengguna diperbaharui';
	@override String get deleteGlobalAnnouncement => 'Pengumuman global telah dihapus';
	@override String get deleteUserAnnouncement => 'Pengumuman pengguna telah dihapus.';
	@override String get resetPassword => 'Atur ulang kata sandi';
	@override String get suspendRemoteInstance => 'Instansi luar telah ditangguhkan';
	@override String get unsuspendRemoteInstance => 'Instansi luar batal ditangguhkan';
	@override String get updateRemoteInstanceNote => 'Catatan moderasi telah diperbaharui untuk peladen luar.';
	@override String get markSensitiveDriveFile => 'Berkas ditandai sensitif';
	@override String get unmarkSensitiveDriveFile => 'Berkas batal ditandai sensitif';
	@override String get resolveAbuseReport => 'Laporan terselesaikan';
	@override String get createInvitation => 'Buat kode undangan';
	@override String get createAd => 'Iklan telah dibuat';
	@override String get deleteAd => 'Iklan telah dihapus';
	@override String get updateAd => 'Iklan telah diperbaharui';
	@override String get createAvatarDecoration => 'Buat dekorasi avatar';
	@override String get updateAvatarDecoration => 'Perbarui dekorasi avatar';
	@override String get deleteAvatarDecoration => 'Hapus dekorasi avatar';
	@override String get unsetUserAvatar => 'Hapus avatar pengguna';
	@override String get unsetUserBanner => 'Hapus banner pengguna';
	@override String get deleteAccount => 'Akun dihapus';
}

// Path: misskey.fileViewer_
class _Translations$misskey$fileViewer_$id_ID extends Translations$misskey$fileViewer_$en_US {
	_Translations$misskey$fileViewer_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rincian berkas';
	@override String get type => 'Jenis berkas';
	@override String get size => 'Ukuran berkas';
	@override String get url => 'URL';
	@override String get uploadedAt => 'Diunggah pada';
	@override String get attachedNotes => 'Catatan yang dilampirkan';
	@override String get thisPageCanBeSeenFromTheAuthor => 'Halaman ini hanya dapat dilihat oleh pengguna yang mengunggah bekas ini.';
}

// Path: misskey.externalResourceInstaller_
class _Translations$misskey$externalResourceInstaller_$id_ID extends Translations$misskey$externalResourceInstaller_$en_US {
	_Translations$misskey$externalResourceInstaller_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pasang dari situs eksternal';
	@override String get checkVendorBeforeInstall => 'Pastikan sumber dari sumber daya ini terpercaya sebelum melakukan pemasangan.';
	@override late final _Translations$misskey$externalResourceInstaller_$plugin_$id_ID plugin_ = _Translations$misskey$externalResourceInstaller_$plugin_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$theme_$id_ID theme_ = _Translations$misskey$externalResourceInstaller_$theme_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$meta_$id_ID meta_ = _Translations$misskey$externalResourceInstaller_$meta_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$vendorInfo_$id_ID vendorInfo_ = _Translations$misskey$externalResourceInstaller_$vendorInfo_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$id_ID errors_ = _Translations$misskey$externalResourceInstaller_$errors_$id_ID._(_root);
}

// Path: misskey.dataSaver_
class _Translations$misskey$dataSaver_$id_ID extends Translations$misskey$dataSaver_$en_US {
	_Translations$misskey$dataSaver_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$dataSaver_$media_$id_ID media_ = _Translations$misskey$dataSaver_$media_$id_ID._(_root);
	@override late final _Translations$misskey$dataSaver_$avatar_$id_ID avatar_ = _Translations$misskey$dataSaver_$avatar_$id_ID._(_root);
	@override late final _Translations$misskey$dataSaver_$code_$id_ID code_ = _Translations$misskey$dataSaver_$code_$id_ID._(_root);
}

// Path: misskey.hemisphere_
class _Translations$misskey$hemisphere_$id_ID extends Translations$misskey$hemisphere_$en_US {
	_Translations$misskey$hemisphere_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get N => 'Bumi belahan utara';
	@override String get S => 'Bumi belahan selatan';
	@override String get caption => 'Digunakan dalam beberapa pengaturan klien untuk menentukan musim.';
}

// Path: misskey.reversi_
class _Translations$misskey$reversi_$id_ID extends Translations$misskey$reversi_$en_US {
	_Translations$misskey$reversi_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get reversi => 'Reversi';
	@override String get gameSettings => 'Pengaturan permainan';
	@override String get chooseBoard => 'Pilih papan';
	@override String get blackOrWhite => 'Hitam/Putih';
	@override String blackIs({required Object name}) => '${name} bermain sebagai Hitam';
	@override String get rules => 'Aturan';
	@override String get thisGameIsStartedSoon => 'Permainan akan segera dimulai';
	@override String get waitingForOther => 'Menunggu langkah giliran dari lawan';
	@override String get waitingForMe => 'Menungguh langkah giliran dari kamu';
	@override String get waitingBoth => 'Bersiap';
	@override String get ready => 'Siap';
	@override String get cancelReady => 'Belum siap';
	@override String get opponentTurn => 'Giliran lawan';
	@override String get myTurn => 'Giliran kamu';
	@override String turnOf({required Object name}) => 'Giliran ${name}';
	@override String pastTurnOf({required Object name}) => 'Giliran ${name}';
	@override String get surrender => 'Menyerah';
	@override String get surrendered => 'Telah menyerah';
	@override String get timeout => 'Waktu habis';
	@override String get drawn => 'Seri';
	@override String won({required Object name}) => '${name} menang';
	@override String get black => 'Hitam';
	@override String get white => 'Putih';
	@override String get total => 'Jumlah';
	@override String turnCount({required Object count}) => 'Langkah ke ${count}';
	@override String get myGames => 'Rondeku';
	@override String get allGames => 'Semua ronde';
	@override String get ended => 'Selesai';
	@override String get playing => 'Sedang bermain';
	@override String get isLlotheo => 'Pemain dengan batu yang sedikit menang (Llotheo)';
	@override String get loopedMap => 'Peta melingkar';
	@override String get canPutEverywhere => 'Keping dapat ditaruh dimana saja';
	@override String get timeLimitForEachTurn => 'Batas waktu untuk gantian';
	@override String get freeMatch => 'Pertandingan bebas';
	@override String get lookingForPlayer => 'Mencari lawan...';
	@override String get gameCanceled => 'Permainan ini telah dibatalkan.';
	@override String get shareToTlTheGameWhenStart => 'Bagikan permainan ke lini masa ketika dimulai';
	@override String get iStartedAGame => 'Permainan telah dimulai! #MisskeyReversi';
	@override String get opponentHasSettingsChanged => 'Lawan telah mengganti pengaturan mereka.';
	@override String get allowIrregularRules => 'Aturan non-reguler (bebas sepenuhnya)';
	@override String get disallowIrregularRules => 'Tanpa aturan non-reguler';
	@override String get showBoardLabels => 'Tampilkan penomoran baris dan kolom pada papan';
	@override String get useAvatarAsStone => 'Ubah batu menjadi avatar pengguna';
}

// Path: misskey.offlineScreen_
class _Translations$misskey$offlineScreen_$id_ID extends Translations$misskey$offlineScreen_$en_US {
	_Translations$misskey$offlineScreen_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luring - tidak dapat terhubung ke peladen';
	@override String get header => 'Tidak dapat tersambung ke server';
}

// Path: misskey.urlPreviewSetting_
class _Translations$misskey$urlPreviewSetting_$id_ID extends Translations$misskey$urlPreviewSetting_$en_US {
	_Translations$misskey$urlPreviewSetting_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pengaturan pratinjau URL';
	@override String get enable => 'Aktifkan pratinjau URL';
	@override String get timeout => 'Waktu timeout pratinjau URL (ms)';
	@override String get timeoutDescription => 'Apabila ini memakan waktu lama dari nilai yang ditentukan untuk mendapatkan pratinjau, pratinjau tidak akan dibuat.';
	@override String get maximumContentLength => 'Content-Length Maksimum (bytes)';
	@override String get maximumContentLengthDescription => 'Apabila Content-Length lebih besar dari nilai ini, pratinjau tidak akan dibuat.';
	@override String get requireContentLength => 'Buat pratinjau hanya ketika Content-Length dapat didapatkan';
	@override String get requireContentLengthDescription => 'Apabila peladen lain tidak memberika Content-Length, pratinjau tidak akan dibuat.';
	@override String get userAgent => 'User-Agent';
	@override String get userAgentDescription => 'Atur User-Agent yang digunakan untuk mengambil pratinjau. Apabila dibiarkan kosong, User-Agent bawaan akan digunakan.';
	@override String get summaryProxy => 'Titik akhir proksi yang membuat pratinjau';
	@override String get summaryProxyDescription => 'Bukan untuk Misskey, namun untuk menghasilkan pratinjau menggunakan Summaly Proxy.';
	@override String get summaryProxyDescription2 => 'Parameter berikut tertautkan dengan proksi sebagai string kueri. Apabila proksi tidak mendukung tersebut, nilai di dalamnya diabaikan.';
}

// Path: misskey.mediaControls_
class _Translations$misskey$mediaControls_$id_ID extends Translations$misskey$mediaControls_$en_US {
	_Translations$misskey$mediaControls_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get pip => 'Gambar dalam Gambar';
	@override String get playbackRate => 'Kecepatan Pemutaran';
	@override String get loop => 'Ulangi Pemutaran';
}

// Path: misskey.remoteLookupErrors_
class _Translations$misskey$remoteLookupErrors_$id_ID extends Translations$misskey$remoteLookupErrors_$en_US {
	_Translations$misskey$remoteLookupErrors_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$remoteLookupErrors_$noSuchObject_$id_ID noSuchObject_ = _Translations$misskey$remoteLookupErrors_$noSuchObject_$id_ID._(_root);
}

// Path: misskey.search_
class _Translations$misskey$search_$id_ID extends Translations$misskey$search_$en_US {
	_Translations$misskey$search_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get searchScopeAll => 'Semua';
	@override String get searchScopeLocal => 'Lokal';
	@override String get searchScopeUser => 'Pengguna spesifik';
}

// Path: misskey.uploader_
class _Translations$misskey$uploader_$id_ID extends Translations$misskey$uploader_$en_US {
	_Translations$misskey$uploader_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get allowedTypes => 'Jenis berkas yang dapat diunggah';
}

// Path: misskey.watermarkEditor_
class _Translations$misskey$watermarkEditor_$id_ID extends Translations$misskey$watermarkEditor_$en_US {
	_Translations$misskey$watermarkEditor_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get driveFileTypeWarn => 'Berkas ini tidak didukung';
	@override String get opacity => 'Opasitas';
	@override String get scale => 'Ukuran';
	@override String get text => 'Teks';
	@override String get position => 'Posisi';
	@override String get type => 'Tipe';
	@override String get image => 'Gambar';
	@override String get advanced => 'Tingkat lanjut';
	@override String get angle => 'Sudut';
}

// Path: misskey.imageEffector_
class _Translations$misskey$imageEffector_$id_ID extends Translations$misskey$imageEffector_$en_US {
	_Translations$misskey$imageEffector_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$imageEffector_$fxProps_$id_ID fxProps_ = _Translations$misskey$imageEffector_$fxProps_$id_ID._(_root);
}

// Path: misskey.drafts_
class _Translations$misskey$drafts_$id_ID extends Translations$misskey$drafts_$en_US {
	_Translations$misskey$drafts_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get select => 'Pilih Draf';
	@override String get cannotCreateDraftAnymore => 'Telah melebihi jumlah draf yang dapat dibuat.';
	@override String get cannotCreateDraft => 'Anda tidak dapat membuat draf dengan konten ini.';
	@override String get delete => 'Hapus Draf';
	@override String get deleteAreYouSure => 'Hapus Draf?';
	@override String get noDrafts => 'Tidak ada draf';
	@override String replyTo({required Object user}) => 'Balas ke ${user}';
	@override String quoteOf({required Object user}) => 'Mengutip note dari ${user}';
	@override String postTo({required Object channel}) => 'Mengunggah ke ${channel}';
	@override String get saveToDraft => 'Simpan ke Draf';
	@override String get restoreFromDraft => 'Kembalikan dari Draf';
	@override String get restore => 'Kembalikan';
	@override String get listDrafts => 'Daftar Draf';
	@override String get schedule => 'Jadwalkan note';
	@override String get listScheduledNotes => 'Daftar note terjadwal';
	@override String get cancelSchedule => 'Batalkan penjadwalan';
}

// Path: misskey.qr_
class _Translations$misskey$qr_$id_ID extends Translations$misskey$qr_$en_US {
	_Translations$misskey$qr_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get showTabTitle => 'Tampilkan';
	@override String get raw => 'Teks';
}

// Path: misskey.imageEditing_.vars_
class _Translations$misskey$imageEditing_$vars_$id_ID extends Translations$misskey$imageEditing_$vars_$en_US {
	_Translations$misskey$imageEditing_$vars_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get caption => 'Keterangan berkas';
	@override String get filename => 'Nama berkas';
	@override String get filename_without_ext => 'Nama berkas tanpa ekstensi';
}

// Path: misskey.compression_.quality_
class _Translations$misskey$compression_$quality_$id_ID extends Translations$misskey$compression_$quality_$en_US {
	_Translations$misskey$compression_$quality_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get low => 'Kualitas rendah';
}

// Path: misskey.compression_.size_
class _Translations$misskey$compression_$size_$id_ID extends Translations$misskey$compression_$size_$en_US {
	_Translations$misskey$compression_$size_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get large => 'Ukuran besar';
	@override String get medium => 'Ukuran sedang';
	@override String get small => 'Ukuran kecil';
}

// Path: misskey.chat_.chatAllowedUsers_
class _Translations$misskey$chat_$chatAllowedUsers_$id_ID extends Translations$misskey$chat_$chatAllowedUsers_$en_US {
	_Translations$misskey$chat_$chatAllowedUsers_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get everyone => 'Semuanya';
	@override String get followers => 'Hanya pengikut';
	@override String get following => 'Hanya yang kamu ikuti';
	@override String get mutual => 'Hanya mutual';
	@override String get none => 'Tidak seorang pun';
}

// Path: misskey.delivery_.type_
class _Translations$misskey$delivery_$type_$id_ID extends Translations$misskey$delivery_$type_$en_US {
	_Translations$misskey$delivery_$type_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get none => 'Sedang menyiarkan langsung';
	@override String get manuallySuspended => 'Ditangguhkan manual';
	@override String get goneSuspended => 'Sedang ditangguhkan untuk penghapusan peladen';
	@override String get autoSuspendedForNotResponding => 'Sedang ditangguhkan karena peladen tidak menjawab';
	@override String get softwareSuspended => 'Tertangguhkan karena perangkat lunak ini tidak lagi didistribusikan ke';
}

// Path: misskey.bubbleGame_.score_
class _Translations$misskey$bubbleGame_$score_$id_ID extends Translations$misskey$bubbleGame_$score_$en_US {
	_Translations$misskey$bubbleGame_$score_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get score => 'Skor';
	@override String get scoreYen => 'Jumlah uang didapat';
	@override String get highScore => 'Skor tertinggi';
	@override String get maxChain => 'Jumlah skor berantai';
	@override String yen({required Object yen}) => '${yen} Yen';
	@override String estimatedQty({required Object qty}) => '${qty} buah';
	@override String scoreSweets({required Object onigiriQtyWithUnit}) => '${onigiriQtyWithUnit} onigiri';
}

// Path: misskey.bubbleGame_.howToPlay_
class _Translations$misskey$bubbleGame_$howToPlay_$id_ID extends Translations$misskey$bubbleGame_$howToPlay_$en_US {
	_Translations$misskey$bubbleGame_$howToPlay_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get section1 => 'Atur posisi dan jatuhkan obyek ke dalam kotak.';
	@override String get section2 => 'Ketika dua obyek menyentuh tipe yang sama satu sama lain, obyek tersebut akan berganti dan kamu mendapatkan poin skor.';
	@override String get section3 => 'Permainan berakhir jika obyek memenuhi kotak. Capai skor tertinggi dengan menggabungkan obyek bersama sambil menghindari obyek tersebut memenuhi kotak permainan!';
}

// Path: misskey.initialTutorial_.landing_
class _Translations$misskey$initialTutorial_$landing_$id_ID extends Translations$misskey$initialTutorial_$landing_$en_US {
	_Translations$misskey$initialTutorial_$landing_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selamat datang di Tutorial';
	@override String get description => 'Di sini kamu dapat mempelajari dasar-dasar dari penggunaan Misskey dan fitur-fiturnya.';
}

// Path: misskey.initialTutorial_.note_
class _Translations$misskey$initialTutorial_$note_$id_ID extends Translations$misskey$initialTutorial_$note_$en_US {
	_Translations$misskey$initialTutorial_$note_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apa itu Catatan?';
	@override String get description => 'Postingan di Misskey disebut sebagai \'Catatan\'. Catatan ditampilkan secara kronologis pada lini masa dan dimutakhirkan secara real-time.';
	@override String get reply => 'Klik pada tombol ini untuk membalas ke sebuah pesan. Bisa juga untuk membalas ke sebuah balasan dan melanjutkannya seperti percakapan selayaknya utas.';
	@override String get renote => 'Kamu dapat membagikan catatan ke lini masa milikmu. Kamu juga dapat mengutipnya dengan komentarmu.';
	@override String get reaction => 'Kamu dapat menambahkan reaksi ke Catatan. Detil lebih lanjut akan dijelaskan di halaman berikutnya.';
	@override String get menu => 'Kamu dapat melihat detil catatan, menyalin tautan, dan melakukan aksi lainnya.';
}

// Path: misskey.initialTutorial_.reaction_
class _Translations$misskey$initialTutorial_$reaction_$id_ID extends Translations$misskey$initialTutorial_$reaction_$en_US {
	_Translations$misskey$initialTutorial_$reaction_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apa itu Reaksi?';
	@override String get description => 'Catatan dapat direaksi dengan berbagai emoji. Reaksi memperbolehkan kamu untuk mengekspresikan nuansa yang tidak dapat disampaikan hanya dengan sebuah "suka".';
	@override String get letsTryReacting => 'Reaksi dapat ditambahkan dengan mengklik tombol \'+\' pada catatan. Coba lakukan mereaksi contoh catatan ini!';
	@override String get reactToContinue => 'Tambahkan reaksi untuk melanjutkan.';
	@override String get reactNotification => 'Kamu akan menerima notifikasi real0time ketika seseorang mereaksi catatan kamu.';
	@override String get reactDone => 'Kamu dapat mengurungkan reaksi dengan menekan tombol \'-\'.';
}

// Path: misskey.initialTutorial_.timeline_
class _Translations$misskey$initialTutorial_$timeline_$id_ID extends Translations$misskey$initialTutorial_$timeline_$en_US {
	_Translations$misskey$initialTutorial_$timeline_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Konsep Lini Masa';
	@override String get description1 => 'Misskey menyediakan berbagai lini masa sesuai dengan penggunaan (beberapa mungkin tidak tersedia karena bergantung dengan kebijakan peladen).';
	@override String get home => 'Kamu dapat melihat catatan dari akun yang kamu ikuti.';
	@override String get local => 'Kamu dapat melihat catatan dari semua pengguna yang ada pada peladen ini.';
	@override String get social => 'Catatan dari linimasa Beranda dan Lokal akan ditampilkan.';
	@override String get global => 'Kamu dapat melihat catatan dari semua peladen yang terhubung.';
	@override String get description2 => 'Kamu dapat mengganti linimasa di bagian atas layar kamu kapan saja.';
	@override String description3({required Object link}) => 'Sebagai tambahan, terdapat juga linimasa daftar dan linimasa kanal. Untuk detil lebih lanjut, silahkan melihat ke tautan berikut: ${link}.';
}

// Path: misskey.initialTutorial_.postNote_
class _Translations$misskey$initialTutorial_$postNote_$id_ID extends Translations$misskey$initialTutorial_$postNote_$en_US {
	_Translations$misskey$initialTutorial_$postNote_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pengaturan posting Catatan';
	@override String get description1 => 'Ketika memposting catatan ke Misskey, terdapat beberapa opsi yang tersedia. Form posting terlihat seperti ini.';
	@override late final _Translations$misskey$initialTutorial_$postNote_$visibility_$id_ID visibility_ = _Translations$misskey$initialTutorial_$postNote_$visibility_$id_ID._(_root);
	@override late final _Translations$misskey$initialTutorial_$postNote_$cw_$id_ID cw_ = _Translations$misskey$initialTutorial_$postNote_$cw_$id_ID._(_root);
}

// Path: misskey.initialTutorial_.howToMakeAttachmentsSensitive_
class _Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$id_ID extends Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$en_US {
	_Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bagaimana menandai lampiran sebagai sensitif?';
	@override String get description => 'Fungsi ini digunakan untuk lampiran yang dibutuhkan oleh panduan peladen atau sesuatu yang seharusnya tidak boleh dibiarkan begitu saja dengan cara menambahkan penanda "sensitif".';
	@override String get tryThisFile => 'Coba tandai gambar yang dilampirkan pada form ini sebagai sensitif!';
	@override late final _Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$exampleNote_$id_ID exampleNote_ = _Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$exampleNote_$id_ID._(_root);
	@override String get method => 'Untuk menandai lampiran sebagai sensitif, klik gambar pada berkas, buka menu, lalu klik "Tandai sebagai sensitif".';
	@override String get sensitiveSucceeded => 'Ketika melampirkan berkas, mohon atur sensitifitas sesuai dengan panduan peladen.';
	@override String get doItToContinue => 'Tandai berkas terlampir sebagai sensitif untuk melanjutkan.';
}

// Path: misskey.initialTutorial_.done_
class _Translations$misskey$initialTutorial_$done_$id_ID extends Translations$misskey$initialTutorial_$done_$en_US {
	_Translations$misskey$initialTutorial_$done_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kamu telah menyelesaikan tutorial! 🎉';
	@override String description({required Object link}) => 'Fungsi yang diperkenalkan di sini merupakan sebagian kecil dari fitur yang ada. Untuk pemahaman lebih detil dalam menggunakan Misskey, kamu dapat merujuk ke ${link}.';
}

// Path: misskey.serverSettings_.userGeneratedContentsVisibilityForVisitor_
class _Translations$misskey$serverSettings_$userGeneratedContentsVisibilityForVisitor_$id_ID extends Translations$misskey$serverSettings_$userGeneratedContentsVisibilityForVisitor_$en_US {
	_Translations$misskey$serverSettings_$userGeneratedContentsVisibilityForVisitor_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get all => 'Semua menjadi publik';
	@override String get localOnly => 'Hanya konten lokal yang diterbitkan, konten remot tetap dirahasiakan.';
	@override String get none => 'Semua menjadi privat';
}

// Path: misskey.achievements_.types_
class _Translations$misskey$achievements_$types_$id_ID extends Translations$misskey$achievements_$types_$en_US {
	_Translations$misskey$achievements_$types_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$achievements_$types_$notes1_$id_ID notes1_ = _Translations$misskey$achievements_$types_$notes1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes10_$id_ID notes10_ = _Translations$misskey$achievements_$types_$notes10_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes100_$id_ID notes100_ = _Translations$misskey$achievements_$types_$notes100_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes500_$id_ID notes500_ = _Translations$misskey$achievements_$types_$notes500_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes1000_$id_ID notes1000_ = _Translations$misskey$achievements_$types_$notes1000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes5000_$id_ID notes5000_ = _Translations$misskey$achievements_$types_$notes5000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes10000_$id_ID notes10000_ = _Translations$misskey$achievements_$types_$notes10000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes20000_$id_ID notes20000_ = _Translations$misskey$achievements_$types_$notes20000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes30000_$id_ID notes30000_ = _Translations$misskey$achievements_$types_$notes30000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes40000_$id_ID notes40000_ = _Translations$misskey$achievements_$types_$notes40000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes50000_$id_ID notes50000_ = _Translations$misskey$achievements_$types_$notes50000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes60000_$id_ID notes60000_ = _Translations$misskey$achievements_$types_$notes60000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes70000_$id_ID notes70000_ = _Translations$misskey$achievements_$types_$notes70000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes80000_$id_ID notes80000_ = _Translations$misskey$achievements_$types_$notes80000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes90000_$id_ID notes90000_ = _Translations$misskey$achievements_$types_$notes90000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$notes100000_$id_ID notes100000_ = _Translations$misskey$achievements_$types_$notes100000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login3_$id_ID login3_ = _Translations$misskey$achievements_$types_$login3_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login7_$id_ID login7_ = _Translations$misskey$achievements_$types_$login7_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login15_$id_ID login15_ = _Translations$misskey$achievements_$types_$login15_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login30_$id_ID login30_ = _Translations$misskey$achievements_$types_$login30_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login60_$id_ID login60_ = _Translations$misskey$achievements_$types_$login60_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login100_$id_ID login100_ = _Translations$misskey$achievements_$types_$login100_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login200_$id_ID login200_ = _Translations$misskey$achievements_$types_$login200_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login300_$id_ID login300_ = _Translations$misskey$achievements_$types_$login300_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login400_$id_ID login400_ = _Translations$misskey$achievements_$types_$login400_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login500_$id_ID login500_ = _Translations$misskey$achievements_$types_$login500_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login600_$id_ID login600_ = _Translations$misskey$achievements_$types_$login600_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login700_$id_ID login700_ = _Translations$misskey$achievements_$types_$login700_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login800_$id_ID login800_ = _Translations$misskey$achievements_$types_$login800_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login900_$id_ID login900_ = _Translations$misskey$achievements_$types_$login900_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$login1000_$id_ID login1000_ = _Translations$misskey$achievements_$types_$login1000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$noteClipped1_$id_ID noteClipped1_ = _Translations$misskey$achievements_$types_$noteClipped1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$noteFavorited1_$id_ID noteFavorited1_ = _Translations$misskey$achievements_$types_$noteFavorited1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$myNoteFavorited1_$id_ID myNoteFavorited1_ = _Translations$misskey$achievements_$types_$myNoteFavorited1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$profileFilled_$id_ID profileFilled_ = _Translations$misskey$achievements_$types_$profileFilled_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$markedAsCat_$id_ID markedAsCat_ = _Translations$misskey$achievements_$types_$markedAsCat_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$following1_$id_ID following1_ = _Translations$misskey$achievements_$types_$following1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$following10_$id_ID following10_ = _Translations$misskey$achievements_$types_$following10_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$following50_$id_ID following50_ = _Translations$misskey$achievements_$types_$following50_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$following100_$id_ID following100_ = _Translations$misskey$achievements_$types_$following100_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$following300_$id_ID following300_ = _Translations$misskey$achievements_$types_$following300_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers1_$id_ID followers1_ = _Translations$misskey$achievements_$types_$followers1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers10_$id_ID followers10_ = _Translations$misskey$achievements_$types_$followers10_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers50_$id_ID followers50_ = _Translations$misskey$achievements_$types_$followers50_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers100_$id_ID followers100_ = _Translations$misskey$achievements_$types_$followers100_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers300_$id_ID followers300_ = _Translations$misskey$achievements_$types_$followers300_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers500_$id_ID followers500_ = _Translations$misskey$achievements_$types_$followers500_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$followers1000_$id_ID followers1000_ = _Translations$misskey$achievements_$types_$followers1000_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$collectAchievements30_$id_ID collectAchievements30_ = _Translations$misskey$achievements_$types_$collectAchievements30_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$viewAchievements3min_$id_ID viewAchievements3min_ = _Translations$misskey$achievements_$types_$viewAchievements3min_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$iLoveMisskey_$id_ID iLoveMisskey_ = _Translations$misskey$achievements_$types_$iLoveMisskey_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$foundTreasure_$id_ID foundTreasure_ = _Translations$misskey$achievements_$types_$foundTreasure_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$client30min_$id_ID client30min_ = _Translations$misskey$achievements_$types_$client30min_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$client60min_$id_ID client60min_ = _Translations$misskey$achievements_$types_$client60min_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$noteDeletedWithin1min_$id_ID noteDeletedWithin1min_ = _Translations$misskey$achievements_$types_$noteDeletedWithin1min_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$postedAtLateNight_$id_ID postedAtLateNight_ = _Translations$misskey$achievements_$types_$postedAtLateNight_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$postedAt0min0sec_$id_ID postedAt0min0sec_ = _Translations$misskey$achievements_$types_$postedAt0min0sec_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$selfQuote_$id_ID selfQuote_ = _Translations$misskey$achievements_$types_$selfQuote_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$htl20npm_$id_ID htl20npm_ = _Translations$misskey$achievements_$types_$htl20npm_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$viewInstanceChart_$id_ID viewInstanceChart_ = _Translations$misskey$achievements_$types_$viewInstanceChart_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$outputHelloWorldOnScratchpad_$id_ID outputHelloWorldOnScratchpad_ = _Translations$misskey$achievements_$types_$outputHelloWorldOnScratchpad_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$open3windows_$id_ID open3windows_ = _Translations$misskey$achievements_$types_$open3windows_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$driveFolderCircularReference_$id_ID driveFolderCircularReference_ = _Translations$misskey$achievements_$types_$driveFolderCircularReference_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$reactWithoutRead_$id_ID reactWithoutRead_ = _Translations$misskey$achievements_$types_$reactWithoutRead_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$clickedClickHere_$id_ID clickedClickHere_ = _Translations$misskey$achievements_$types_$clickedClickHere_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$justPlainLucky_$id_ID justPlainLucky_ = _Translations$misskey$achievements_$types_$justPlainLucky_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$setNameToSyuilo_$id_ID setNameToSyuilo_ = _Translations$misskey$achievements_$types_$setNameToSyuilo_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$passedSinceAccountCreated1_$id_ID passedSinceAccountCreated1_ = _Translations$misskey$achievements_$types_$passedSinceAccountCreated1_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$passedSinceAccountCreated2_$id_ID passedSinceAccountCreated2_ = _Translations$misskey$achievements_$types_$passedSinceAccountCreated2_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$passedSinceAccountCreated3_$id_ID passedSinceAccountCreated3_ = _Translations$misskey$achievements_$types_$passedSinceAccountCreated3_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$loggedInOnBirthday_$id_ID loggedInOnBirthday_ = _Translations$misskey$achievements_$types_$loggedInOnBirthday_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$loggedInOnNewYearsDay_$id_ID loggedInOnNewYearsDay_ = _Translations$misskey$achievements_$types_$loggedInOnNewYearsDay_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$cookieClicked_$id_ID cookieClicked_ = _Translations$misskey$achievements_$types_$cookieClicked_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$brainDiver_$id_ID brainDiver_ = _Translations$misskey$achievements_$types_$brainDiver_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$smashTestNotificationButton_$id_ID smashTestNotificationButton_ = _Translations$misskey$achievements_$types_$smashTestNotificationButton_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$tutorialCompleted_$id_ID tutorialCompleted_ = _Translations$misskey$achievements_$types_$tutorialCompleted_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$bubbleGameExplodingHead_$id_ID bubbleGameExplodingHead_ = _Translations$misskey$achievements_$types_$bubbleGameExplodingHead_$id_ID._(_root);
	@override late final _Translations$misskey$achievements_$types_$bubbleGameDoubleExplodingHead_$id_ID bubbleGameDoubleExplodingHead_ = _Translations$misskey$achievements_$types_$bubbleGameDoubleExplodingHead_$id_ID._(_root);
}

// Path: misskey.role_.priority_
class _Translations$misskey$role_$priority_$id_ID extends Translations$misskey$role_$priority_$en_US {
	_Translations$misskey$role_$priority_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get low => 'Rendah';
	@override String get middle => 'Sedang';
	@override String get high => 'Tinggi';
}

// Path: misskey.role_.options_
class _Translations$misskey$role_$options_$id_ID extends Translations$misskey$role_$options_$en_US {
	_Translations$misskey$role_$options_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get gtlAvailable => 'Dapat melihat lini masa global';
	@override String get ltlAvailable => 'Dapat melihat lini masa lokal';
	@override String get canPublicNote => 'Dapat mengirim catatan publik';
	@override String get mentionMax => 'Jumlah maksimum sebutan dalam sebuah catatan';
	@override String get canInvite => 'Dapat membuat kode undangan instansi';
	@override String get inviteLimit => 'Batas jumlah undangan';
	@override String get inviteLimitCycle => 'Interval Penerbitan Kode Undangan';
	@override String get inviteExpirationTime => 'Interval kedaluwarsa undangan';
	@override String get canManageCustomEmojis => 'Dapat mengelola Emoji kustom';
	@override String get canManageAvatarDecorations => 'Kelola dekorasi avatar';
	@override String get driveCapacity => 'Kapasitas Drive';
	@override String get maxFileSize => 'Ukuran berkas maksimal yang dapat diunggah';
	@override String get maxFileSize_caption => 'Proksi terbalik, CDN, dan komponen antarmuka-depan bisa memiliki pengaturan tersendiri.';
	@override String maxFileSize_caption2({required Object max}) => 'Ukuran berkas maksimal di keseluruhan peladen adalah ${max}. Untuk memperbolehkan unggahan berkas yang lebih besar dari ini, silahkan mengubah pengaturan ini di dalam berkas pengaturan Misskey.';
	@override String get alwaysMarkNsfw => 'Selalu tandai berkas sebagai NSFW';
	@override String get pinMax => 'Jumlah maksimal catatan yang disematkan';
	@override String get antennaMax => 'Jumlah maksimum antena';
	@override String get wordMuteMax => 'Jumlah maksimum karakter yang diperbolehkan dalam membisukan kata';
	@override String get webhookMax => 'Jumlah maksimum Webhook';
	@override String get clipMax => 'Jumlah maksimum Klip';
	@override String get noteEachClipsMax => 'Jumlah maksimum catatan di dalam Klip';
	@override String get userListMax => 'Jumlah maksimum daftar pengguna';
	@override String get userEachUserListsMax => 'Jumlah maksimum pengguna dalam dsftar pengguna';
	@override String get rateLimitFactor => 'Batas kecepatan';
	@override String get descriptionOfRateLimitFactor => 'Batas kecepatan yang rendah tidak begitu membatasi, batas kecepatan tinggi lebih membatasi. ';
	@override String get canHideAds => 'Dapat menyembunyikan iklan';
	@override String get canSearchNotes => 'Penggunaan pencarian catatan';
	@override String get canUseTranslator => 'Penggunaan penerjemah';
	@override String get avatarDecorationLimit => 'Jumlah maksimum dekorasi avatar yang dapat diterapkan';
	@override String get canImportAntennas => 'Izinkan mengimpor antena';
	@override String get canImportUserLists => 'Izinkan mengimpor senarai';
	@override String get uploadableFileTypes => 'Jenis berkas yang dapat diunggah';
	@override String get noteDraftLimit => 'Jumlah dari draf yang dapat dibuat dari sisi peladen';
}

// Path: misskey.role_.condition_
class _Translations$misskey$role_$condition_$id_ID extends Translations$misskey$role_$condition_$en_US {
	_Translations$misskey$role_$condition_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get roleAssignedTo => 'Ditugaskan ke peran manual';
	@override String get isLocal => 'Pengguna lokal';
	@override String get isRemote => 'Pengguna remote';
	@override String get isCat => 'Pengguna Kucing';
	@override String get isBot => 'Pengguna Bot';
	@override String get isSuspended => 'Pengguna yang ditangguhkan';
	@override String get isLocked => 'Akun privat';
	@override String get isExplorable => 'Pengguna efektif yang akunnya dapat dicari';
	@override String get createdLessThan => 'Telah berlalu kurang dari X sejak pembuatan akun';
	@override String get createdMoreThan => 'Telah berlalu lebih dari X sejak pembuatan akun';
	@override String get followersLessThanOrEq => 'Memiliki pengikut X atau kurang dari tersebut';
	@override String get followersMoreThanOrEq => 'Memiliki pengikut X atau lebih dari tersebut';
	@override String get followingLessThanOrEq => 'Mengikuti X pengguna atau kurang dari itu';
	@override String get followingMoreThanOrEq => 'Mengikuti X pengguna atau lebih dari itu';
	@override String get notesLessThanOrEq => 'Jumlah postingan kurang dari sama dengan';
	@override String get notesMoreThanOrEq => 'Jumlah postingan lebih dari sama dengan';
	@override String get and => 'Kondisi-AND';
	@override String get or => 'Kondisi-OR';
	@override String get not => 'Kondisi-NOT';
}

// Path: misskey.email_.follow_
class _Translations$misskey$email_$follow_$id_ID extends Translations$misskey$email_$follow_$en_US {
	_Translations$misskey$email_$follow_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mengikuti kamu';
}

// Path: misskey.email_.receiveFollowRequest_
class _Translations$misskey$email_$receiveFollowRequest_$id_ID extends Translations$misskey$email_$receiveFollowRequest_$en_US {
	_Translations$misskey$email_$receiveFollowRequest_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kamu menerima permintaan mengikuti';
}

// Path: misskey.theme_.keys
class _Translations$misskey$theme_$keys$id_ID extends Translations$misskey$theme_$keys$en_US {
	_Translations$misskey$theme_$keys$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get accent => 'Aksen';
	@override String get bg => 'Latar belakang';
	@override String get fg => 'Teks';
	@override String get focus => 'Fokus';
	@override String get indicator => 'Indikator';
	@override String get panel => 'Panel';
	@override String get shadow => 'Bayangan';
	@override String get header => 'Header';
	@override String get navBg => 'Latar belakang bilah samping';
	@override String get navFg => 'Teks bilah samping';
	@override String get navActive => 'Teks bilah samping (Aktif)';
	@override String get navIndicator => 'Indikator bilah samping';
	@override String get link => 'Tautan';
	@override String get hashtag => 'Tagar';
	@override String get mention => 'Sebut';
	@override String get mentionMe => 'Sebutan (saya)';
	@override String get renote => 'Renote';
	@override String get modalBg => 'Latar belakang modal';
	@override String get divider => 'Pembagi';
	@override String get scrollbarHandle => 'Pegangan bilah gulir';
	@override String get scrollbarHandleHover => 'Pegangan bilah gulir (Mengambang)';
	@override String get dateLabelFg => 'Teks label tanggal';
	@override String get infoBg => 'Latar belakang informasi';
	@override String get infoFg => 'Teks informasi';
	@override String get infoWarnBg => 'Latar belakang peringatan';
	@override String get infoWarnFg => 'Teks peringatan';
	@override String get toastBg => 'Latar belakang notifikasi';
	@override String get toastFg => 'Teks notifikasi';
	@override String get buttonBg => 'Latar belakang tombol';
	@override String get buttonHoverBg => 'Latar belakang tombol (Mengambang)';
	@override String get inputBorder => 'Batas bidang masukan';
	@override String get badge => 'Lencana';
	@override String get messageBg => 'Latar belakang obrolan';
	@override String get fgHighlighted => 'Teks yang disorot';
}

// Path: misskey.widgets_.userList_
class _Translations$misskey$widgets_$userList_$id_ID extends Translations$misskey$widgets_$userList_$en_US {
	_Translations$misskey$widgets_$userList_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get chooseList => 'Pilih daftar';
}

// Path: misskey.widgetOptions_.button_
class _Translations$misskey$widgetOptions_$button_$id_ID extends Translations$misskey$widgetOptions_$button_$en_US {
	_Translations$misskey$widgetOptions_$button_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get colored => 'Diwarnai';
}

// Path: misskey.widgetOptions_.clock_
class _Translations$misskey$widgetOptions_$clock_$id_ID extends Translations$misskey$widgetOptions_$clock_$en_US {
	_Translations$misskey$widgetOptions_$clock_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get size => 'Ukuran';
	@override String get showLabel => 'Tampilkan label';
}

// Path: misskey.widgetOptions_.jobQueue_
class _Translations$misskey$widgetOptions_$jobQueue_$id_ID extends Translations$misskey$widgetOptions_$jobQueue_$en_US {
	_Translations$misskey$widgetOptions_$jobQueue_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get sound => 'Mainkan suara';
}

// Path: misskey.widgetOptions_.rss_
class _Translations$misskey$widgetOptions_$rss_$id_ID extends Translations$misskey$widgetOptions_$rss_$en_US {
	_Translations$misskey$widgetOptions_$rss_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get url => 'URL umpan RSS';
	@override String get refreshIntervalSec => 'Interval pembaruan (dalam detik)';
	@override String get maxEntries => 'Jumlah maksimum item yang ditampilkan';
}

// Path: misskey.widgetOptions_.rssTicker_
class _Translations$misskey$widgetOptions_$rssTicker_$id_ID extends Translations$misskey$widgetOptions_$rssTicker_$en_US {
	_Translations$misskey$widgetOptions_$rssTicker_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get shuffle => 'Acak urutan tampilan';
	@override String get duration => 'Kecepatan gulir spanduk (dalam detik)';
	@override String get reverse => 'Gulir ke arah berlawanan';
}

// Path: misskey.widgetOptions_.birthdayFollowings_
class _Translations$misskey$widgetOptions_$birthdayFollowings_$id_ID extends Translations$misskey$widgetOptions_$birthdayFollowings_$en_US {
	_Translations$misskey$widgetOptions_$birthdayFollowings_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get period => 'Durasi';
}

// Path: misskey.postForm_.howToUse_
class _Translations$misskey$postForm_$howToUse_$id_ID extends Translations$misskey$postForm_$howToUse_$en_US {
	_Translations$misskey$postForm_$howToUse_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get content_title => 'Isi';
	@override String get content_description => 'Masukkan isi yang ingin kamu posting di sini.';
	@override String get toolbar_title => 'Bilah alat';
	@override String get toolbar_description => 'Kamu dapat melampirkan berkas atau angket, menambahkan anotasi atau tagar, serta menambahkan emoji atau sebutan.';
	@override String get account_title => 'Menu akun';
	@override String get account_description => 'Anda dapat berpindah antar akun untuk mengunggah note, melihat daftar draf dan note terjadwal yang tersimpan di akun anda.';
	@override String get visibility_title => 'Visibilitas';
	@override String get visibility_description => 'Kamu dapat mengatur visibilitas dari note kamu.';
	@override String get menu_title => 'Menu';
	@override String get menu_description => 'Anda dapat menyimpan konten saat ini ke dalam draf, menjadwalkan note, mengatur reaksi, dan melakukan aksi lainnya.';
	@override String get submit_title => 'Tombol posting';
	@override String get submit_description => 'Terbitkan note kamu dengan menekan tombol ini. Kamu juga dapat menerbitkannya menggunakan Ctrl + Enter / Cmd + Enter.';
}

// Path: misskey.postForm_.placeholders_
class _Translations$misskey$postForm_$placeholders_$id_ID extends Translations$misskey$postForm_$placeholders_$en_US {
	_Translations$misskey$postForm_$placeholders_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get a => 'Sedang apa kamu saat ini?';
	@override String get b => 'Apa yang terjadi di sekitarmu?';
	@override String get c => 'Apa yang sedang kamu pikirkan?';
	@override String get d => 'Yang ingin kamu sampaikan?';
	@override String get e => 'Tuliskan yang kamu ingin sampaikan...';
	@override String get f => 'Menunggu kamu untuk menulis....';
}

// Path: misskey.pages_.blocks
class _Translations$misskey$pages_$blocks$id_ID extends Translations$misskey$pages_$blocks$en_US {
	_Translations$misskey$pages_$blocks$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get text => 'Teks';
	@override String get textarea => 'Area teks';
	@override String get section => 'Bagian';
	@override String get image => 'Gambar';
	@override String get button => 'Tombol';
	@override String get dynamic => 'Blok Dinamis';
	@override String dynamicDescription({required Object play}) => 'Blok ini telah dihapus. Mohon gunakan ${play} dari sekarang.';
	@override String get note => 'Catatan yang ditanam';
	@override late final _Translations$misskey$pages_$blocks$note_$id_ID note_ = _Translations$misskey$pages_$blocks$note_$id_ID._(_root);
}

// Path: misskey.notification_.types_
class _Translations$misskey$notification_$types_$id_ID extends Translations$misskey$notification_$types_$en_US {
	_Translations$misskey$notification_$types_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get all => 'Semua';
	@override String get note => 'Catatan baru';
	@override String get follow => 'Ikuti';
	@override String get mention => 'Sebut';
	@override String get reply => 'Balasan';
	@override String get renote => 'Renote';
	@override String get quote => 'Kutip';
	@override String get reaction => 'Reaksi';
	@override String get pollEnded => 'Jajak pendapat berakhir';
	@override String get scheduledNotePosted => 'Note terjadwal berhasil';
	@override String get scheduledNotePostFailed => 'Note terjadwal gagal';
	@override String get receiveFollowRequest => 'Permintaan mengikuti diterima';
	@override String get followRequestAccepted => 'Permintaan mengikuti disetujui';
	@override String get roleAssigned => 'Peran Diberikan';
	@override String get chatRoomInvitationReceived => 'Diundang ke dalam ruang chat';
	@override String get achievementEarned => 'Pencapaian didapatkan';
	@override String get exportCompleted => 'Ekspor telah selesai';
	@override String get login => 'Masuk';
	@override String get createToken => 'Buat token akses';
	@override String get test => 'Tes notifikasi';
	@override String get app => 'Notifikasi dari aplikasi tertaut';
}

// Path: misskey.notification_.actions_
class _Translations$misskey$notification_$actions_$id_ID extends Translations$misskey$notification_$actions_$en_US {
	_Translations$misskey$notification_$actions_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get followBack => 'Ikuti Kembali';
	@override String get reply => 'Balas';
	@override String get renote => 'Renote';
}

// Path: misskey.deck_.howToUse_
class _Translations$misskey$deck_$howToUse_$id_ID extends Translations$misskey$deck_$howToUse_$en_US {
	_Translations$misskey$deck_$howToUse_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get settings_title => 'Pengaturan UI';
}

// Path: misskey.deck_.columns_
class _Translations$misskey$deck_$columns_$id_ID extends Translations$misskey$deck_$columns_$en_US {
	_Translations$misskey$deck_$columns_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get main => 'Utama';
	@override String get widgets => 'Widget';
	@override String get notifications => 'Notifikasi';
	@override String get tl => 'Beranda';
	@override String get antenna => 'Antena';
	@override String get list => 'Daftar';
	@override String get channel => 'Kanal';
	@override String get clip => 'Klip';
	@override String get mentions => 'Sebutan';
	@override String get direct => 'Langsung';
	@override String get roleTimeline => 'Lini masa peran';
	@override String get chat => 'Obrolan pengguna';
}

// Path: misskey.webhookSettings_.events_
class _Translations$misskey$webhookSettings_$events_$id_ID extends Translations$misskey$webhookSettings_$events_$en_US {
	_Translations$misskey$webhookSettings_$events_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get follow => 'Ketika mengikuti pengguna';
	@override String get followed => 'Ketika diikuti pengguna';
	@override String get note => 'Ketika memposting catatan';
	@override String get reply => 'Ketika menerima balasan';
	@override String get renote => 'Ketika direnote';
	@override String get reaction => 'Ketika menerima reaksi';
	@override String get mention => 'Ketika sedang disebut';
}

// Path: misskey.abuseReport_.notificationRecipient_
class _Translations$misskey$abuseReport_$notificationRecipient_$id_ID extends Translations$misskey$abuseReport_$notificationRecipient_$en_US {
	_Translations$misskey$abuseReport_$notificationRecipient_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get createRecipient => 'Tambah penerima laporan';
	@override late final _Translations$misskey$abuseReport_$notificationRecipient_$recipientType_$id_ID recipientType_ = _Translations$misskey$abuseReport_$notificationRecipient_$recipientType_$id_ID._(_root);
	@override String get keywords => 'Kata kunci';
}

// Path: misskey.externalResourceInstaller_.plugin_
class _Translations$misskey$externalResourceInstaller_$plugin_$id_ID extends Translations$misskey$externalResourceInstaller_$plugin_$en_US {
	_Translations$misskey$externalResourceInstaller_$plugin_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apakah kamu ingin memasang plugin ini?';
}

// Path: misskey.externalResourceInstaller_.theme_
class _Translations$misskey$externalResourceInstaller_$theme_$id_ID extends Translations$misskey$externalResourceInstaller_$theme_$en_US {
	_Translations$misskey$externalResourceInstaller_$theme_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apakah kamu ingin memasang tema ini?';
}

// Path: misskey.externalResourceInstaller_.meta_
class _Translations$misskey$externalResourceInstaller_$meta_$id_ID extends Translations$misskey$externalResourceInstaller_$meta_$en_US {
	_Translations$misskey$externalResourceInstaller_$meta_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get base => 'Skema warna dasar';
}

// Path: misskey.externalResourceInstaller_.vendorInfo_
class _Translations$misskey$externalResourceInstaller_$vendorInfo_$id_ID extends Translations$misskey$externalResourceInstaller_$vendorInfo_$en_US {
	_Translations$misskey$externalResourceInstaller_$vendorInfo_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informasi sumber';
	@override String get endpoint => 'Referensi Endpoint';
	@override String get hashVerify => 'Verifikasi hash';
}

// Path: misskey.externalResourceInstaller_.errors_
class _Translations$misskey$externalResourceInstaller_$errors_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$invalidParams_$id_ID invalidParams_ = _Translations$misskey$externalResourceInstaller_$errors_$invalidParams_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$resourceTypeNotSupported_$id_ID resourceTypeNotSupported_ = _Translations$misskey$externalResourceInstaller_$errors_$resourceTypeNotSupported_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$failedToFetch_$id_ID failedToFetch_ = _Translations$misskey$externalResourceInstaller_$errors_$failedToFetch_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$hashUnmatched_$id_ID hashUnmatched_ = _Translations$misskey$externalResourceInstaller_$errors_$hashUnmatched_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$pluginParseFailed_$id_ID pluginParseFailed_ = _Translations$misskey$externalResourceInstaller_$errors_$pluginParseFailed_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$pluginInstallFailed_$id_ID pluginInstallFailed_ = _Translations$misskey$externalResourceInstaller_$errors_$pluginInstallFailed_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$themeParseFailed_$id_ID themeParseFailed_ = _Translations$misskey$externalResourceInstaller_$errors_$themeParseFailed_$id_ID._(_root);
	@override late final _Translations$misskey$externalResourceInstaller_$errors_$themeInstallFailed_$id_ID themeInstallFailed_ = _Translations$misskey$externalResourceInstaller_$errors_$themeInstallFailed_$id_ID._(_root);
}

// Path: misskey.dataSaver_.media_
class _Translations$misskey$dataSaver_$media_$id_ID extends Translations$misskey$dataSaver_$media_$en_US {
	_Translations$misskey$dataSaver_$media_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Memuat media';
	@override String get description => 'Mencegah gambar/video dimuat secara otomatis. Menyembunyikan gambar/video dan akan dimuat ketika diketuk.';
}

// Path: misskey.dataSaver_.avatar_
class _Translations$misskey$dataSaver_$avatar_$id_ID extends Translations$misskey$dataSaver_$avatar_$en_US {
	_Translations$misskey$dataSaver_$avatar_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gambar avatar';
	@override String get description => 'Hentikan animasi gambar avatar. Gambar animasi dapat berukuran lebih besar dari gambar biasa, berpotensi pada pengurangan lalu lintas data lebih jauh.';
}

// Path: misskey.dataSaver_.code_
class _Translations$misskey$dataSaver_$code_$id_ID extends Translations$misskey$dataSaver_$code_$en_US {
	_Translations$misskey$dataSaver_$code_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Penyorotan kode';
	@override String get description => 'Jika notasi penyorotan kode digunakan di MFM, dll. Fungsi tersebut tidak akan dimuat apabila tidak diketuk. Penyorotan sintaks membutuhkan pengunduhan berkas definisi penyorotan untuk setiap bahasa pemrograman. Oleh sebab itu, menonaktifkan pemuatan otomatis dari berkas ini dilakukan untuk mengurangi jumlah komunikasi data.';
}

// Path: misskey.remoteLookupErrors_.noSuchObject_
class _Translations$misskey$remoteLookupErrors_$noSuchObject_$id_ID extends Translations$misskey$remoteLookupErrors_$noSuchObject_$en_US {
	_Translations$misskey$remoteLookupErrors_$noSuchObject_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tidak dapat ditemukan';
}

// Path: misskey.imageEffector_.fxProps_
class _Translations$misskey$imageEffector_$fxProps_$id_ID extends Translations$misskey$imageEffector_$fxProps_$en_US {
	_Translations$misskey$imageEffector_$fxProps_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get angle => 'Sudut';
	@override String get scale => 'Ukuran';
	@override String get size => 'Ukuran';
	@override String get offset => 'Posisi';
	@override String get color => 'Warna';
	@override String get opacity => 'Opasitas';
	@override String get lightness => 'Menerangkan';
}

// Path: misskey.initialTutorial_.postNote_.visibility_
class _Translations$misskey$initialTutorial_$postNote_$visibility_$id_ID extends Translations$misskey$initialTutorial_$postNote_$visibility_$en_US {
	_Translations$misskey$initialTutorial_$postNote_$visibility_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get description => 'Kamu dapat membatasi siapa yang dapat melihat catatan kamu.';
	@override String get public => 'Perlihatkan catatan ke semua pengguna.';
	@override String get home => 'Hanya publik ke lini masa Beranda. Pengguna yang mengunjungi profilmu melalui pengikut dan renote dapat melihatnya.';
	@override String get followers => 'Perlihatkan ke pengikut saja. Hanya pengikut yang dapat melihat postinganmu dan tidak dapat direnote oleh siapapun.';
	@override String get direct => 'Hanya perlihatkan ke pengguna spesifik dan penerima akan diberi tahu. Dapat juga digunakan sebagai alternatif dari pesan langsung.';
	@override String get doNotSendConfidencialOnDirect1 => 'Hati-hati ketika mengirim informasi yang sensitif!';
	@override String get doNotSendConfidencialOnDirect2 => 'Admin dari peladen dapat melihat apa yang kamu tulis. Hati-hati dengan informasi sensitif ketika mengirimkan catatan langsung kepada pengguna pada peladen yang tidak dipercaya.';
	@override String get localOnly => 'Memposting dengan opsi ini tidak akan memfederasi catatan ke peladen lain. Pengguna pada peladen lain tidak akan dapat melihat catatan ini secara langsung, meskipun dengan pengaturan visibilitas yang sudah diatur di atas.';
}

// Path: misskey.initialTutorial_.postNote_.cw_
class _Translations$misskey$initialTutorial_$postNote_$cw_$id_ID extends Translations$misskey$initialTutorial_$postNote_$cw_$en_US {
	_Translations$misskey$initialTutorial_$postNote_$cw_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Peringatan Konten (CW)';
	@override String get description => 'Alih-alih isinya, konten yang ditulis dalam kolom \'komentar\' akan ditampilkan. Menekan \'Selebihnya\' akan menampilkan isi konten.';
	@override late final _Translations$misskey$initialTutorial_$postNote_$cw_$exampleNote_$id_ID exampleNote_ = _Translations$misskey$initialTutorial_$postNote_$cw_$exampleNote_$id_ID._(_root);
	@override String get useCases => 'Fungsi ini digunakan ketika mengikutik panduan peladen untuk catatan yang dibutuhkan atau untuk membatasi diri dari teks sensitif atau spoiler.';
}

// Path: misskey.initialTutorial_.howToMakeAttachmentsSensitive_.exampleNote_
class _Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$exampleNote_$id_ID extends Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$exampleNote_$en_US {
	_Translations$misskey$initialTutorial_$howToMakeAttachmentsSensitive_$exampleNote_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get note => 'Ups, kesalahan banget buka penutup wadah natto...';
}

// Path: misskey.achievements_.types_.notes1_
class _Translations$misskey$achievements_$types_$notes1_$id_ID extends Translations$misskey$achievements_$types_$notes1_$en_US {
	_Translations$misskey$achievements_$types_$notes1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cus, baru gabung Misskey nih!';
	@override String get description => 'Catat catatan pertama kamu';
	@override String get flavor => 'Selamat bersenang-senang dengan Misskey!';
}

// Path: misskey.achievements_.types_.notes10_
class _Translations$misskey$achievements_$types_$notes10_$id_ID extends Translations$misskey$achievements_$types_$notes10_$en_US {
	_Translations$misskey$achievements_$types_$notes10_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Beberapa catatan';
	@override String get description => 'Catat 10 catatan';
}

// Path: misskey.achievements_.types_.notes100_
class _Translations$misskey$achievements_$types_$notes100_$id_ID extends Translations$misskey$achievements_$types_$notes100_$en_US {
	_Translations$misskey$achievements_$types_$notes100_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Banyak catatan';
	@override String get description => 'Catat 100 catatan';
}

// Path: misskey.achievements_.types_.notes500_
class _Translations$misskey$achievements_$types_$notes500_$id_ID extends Translations$misskey$achievements_$types_$notes500_$en_US {
	_Translations$misskey$achievements_$types_$notes500_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tertumpuk catatan';
	@override String get description => 'Catat 500 catatan';
}

// Path: misskey.achievements_.types_.notes1000_
class _Translations$misskey$achievements_$types_$notes1000_$id_ID extends Translations$misskey$achievements_$types_$notes1000_$en_US {
	_Translations$misskey$achievements_$types_$notes1000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gunung catatan';
	@override String get description => 'Catat 1000 catatan';
}

// Path: misskey.achievements_.types_.notes5000_
class _Translations$misskey$achievements_$types_$notes5000_$id_ID extends Translations$misskey$achievements_$types_$notes5000_$en_US {
	_Translations$misskey$achievements_$types_$notes5000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luapan catatan';
	@override String get description => 'Catat 5000 catatan';
}

// Path: misskey.achievements_.types_.notes10000_
class _Translations$misskey$achievements_$types_$notes10000_$id_ID extends Translations$misskey$achievements_$types_$notes10000_$en_US {
	_Translations$misskey$achievements_$types_$notes10000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Catatan super';
	@override String get description => 'Catat 10 ribu catatan';
}

// Path: misskey.achievements_.types_.notes20000_
class _Translations$misskey$achievements_$types_$notes20000_$id_ID extends Translations$misskey$achievements_$types_$notes20000_$en_US {
	_Translations$misskey$achievements_$types_$notes20000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Butuh... banyak... catatan...';
	@override String get description => 'Catat 20 ribu catatan';
}

// Path: misskey.achievements_.types_.notes30000_
class _Translations$misskey$achievements_$types_$notes30000_$id_ID extends Translations$misskey$achievements_$types_$notes30000_$en_US {
	_Translations$misskey$achievements_$types_$notes30000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Catat, catat, catat !';
	@override String get description => 'Catat 30 ribu catatan';
}

// Path: misskey.achievements_.types_.notes40000_
class _Translations$misskey$achievements_$types_$notes40000_$id_ID extends Translations$misskey$achievements_$types_$notes40000_$en_US {
	_Translations$misskey$achievements_$types_$notes40000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pabrik catatan';
	@override String get description => 'Catat 40 ribu catatan';
}

// Path: misskey.achievements_.types_.notes50000_
class _Translations$misskey$achievements_$types_$notes50000_$id_ID extends Translations$misskey$achievements_$types_$notes50000_$en_US {
	_Translations$misskey$achievements_$types_$notes50000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Planet catatan';
	@override String get description => 'Catat 50 ribu catatan';
}

// Path: misskey.achievements_.types_.notes60000_
class _Translations$misskey$achievements_$types_$notes60000_$id_ID extends Translations$misskey$achievements_$types_$notes60000_$en_US {
	_Translations$misskey$achievements_$types_$notes60000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kuasar catatan';
	@override String get description => 'Catat 60 ribu catatan';
}

// Path: misskey.achievements_.types_.notes70000_
class _Translations$misskey$achievements_$types_$notes70000_$id_ID extends Translations$misskey$achievements_$types_$notes70000_$en_US {
	_Translations$misskey$achievements_$types_$notes70000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lubang hitam catatan';
	@override String get description => 'Catat 70 ribu catatan';
}

// Path: misskey.achievements_.types_.notes80000_
class _Translations$misskey$achievements_$types_$notes80000_$id_ID extends Translations$misskey$achievements_$types_$notes80000_$en_US {
	_Translations$misskey$achievements_$types_$notes80000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Galaksi catatan';
	@override String get description => 'Catat 80 ribu catatan';
}

// Path: misskey.achievements_.types_.notes90000_
class _Translations$misskey$achievements_$types_$notes90000_$id_ID extends Translations$misskey$achievements_$types_$notes90000_$en_US {
	_Translations$misskey$achievements_$types_$notes90000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Semesta catatan';
	@override String get description => 'Catat 90 ribu catatan';
}

// Path: misskey.achievements_.types_.notes100000_
class _Translations$misskey$achievements_$types_$notes100000_$id_ID extends Translations$misskey$achievements_$types_$notes100000_$en_US {
	_Translations$misskey$achievements_$types_$notes100000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'ALL YOUR NOTE ARE BELONG TO US';
	@override String get description => 'Catat 100 ribu catatan';
	@override String get flavor => 'Banyak bacot ya kamu.';
}

// Path: misskey.achievements_.types_.login3_
class _Translations$misskey$achievements_$types_$login3_$id_ID extends Translations$misskey$achievements_$types_$login3_$en_US {
	_Translations$misskey$achievements_$types_$login3_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pemula I';
	@override String get description => 'Login selama 3 hari';
	@override String get flavor => 'Mulai hari ini, panggil gue Misskist';
}

// Path: misskey.achievements_.types_.login7_
class _Translations$misskey$achievements_$types_$login7_$id_ID extends Translations$misskey$achievements_$types_$login7_$en_US {
	_Translations$misskey$achievements_$types_$login7_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pemula II';
	@override String get description => 'Login selama 7 hari';
	@override String get flavor => 'Sudah mulai terbiasa?';
}

// Path: misskey.achievements_.types_.login15_
class _Translations$misskey$achievements_$types_$login15_$id_ID extends Translations$misskey$achievements_$types_$login15_$en_US {
	_Translations$misskey$achievements_$types_$login15_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pemula III';
	@override String get description => 'Login selama 15 hari';
}

// Path: misskey.achievements_.types_.login30_
class _Translations$misskey$achievements_$types_$login30_$id_ID extends Translations$misskey$achievements_$types_$login30_$en_US {
	_Translations$misskey$achievements_$types_$login30_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Misskist I';
	@override String get description => 'Login selama 30 hari';
}

// Path: misskey.achievements_.types_.login60_
class _Translations$misskey$achievements_$types_$login60_$id_ID extends Translations$misskey$achievements_$types_$login60_$en_US {
	_Translations$misskey$achievements_$types_$login60_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Misskist II';
	@override String get description => 'Login selama 60 hari';
}

// Path: misskey.achievements_.types_.login100_
class _Translations$misskey$achievements_$types_$login100_$id_ID extends Translations$misskey$achievements_$types_$login100_$en_US {
	_Translations$misskey$achievements_$types_$login100_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Misskist III';
	@override String get description => 'Login selama 100 hari';
	@override String get flavor => 'Violent Misskist';
}

// Path: misskey.achievements_.types_.login200_
class _Translations$misskey$achievements_$types_$login200_$id_ID extends Translations$misskey$achievements_$types_$login200_$en_US {
	_Translations$misskey$achievements_$types_$login200_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reguler I';
	@override String get description => 'Login selama 200 hari';
}

// Path: misskey.achievements_.types_.login300_
class _Translations$misskey$achievements_$types_$login300_$id_ID extends Translations$misskey$achievements_$types_$login300_$en_US {
	_Translations$misskey$achievements_$types_$login300_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reguler II';
	@override String get description => 'Login selama 300 hari';
}

// Path: misskey.achievements_.types_.login400_
class _Translations$misskey$achievements_$types_$login400_$id_ID extends Translations$misskey$achievements_$types_$login400_$en_US {
	_Translations$misskey$achievements_$types_$login400_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reguler III';
	@override String get description => 'Login selama 400 hari';
}

// Path: misskey.achievements_.types_.login500_
class _Translations$misskey$achievements_$types_$login500_$id_ID extends Translations$misskey$achievements_$types_$login500_$en_US {
	_Translations$misskey$achievements_$types_$login500_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Veteran I';
	@override String get description => 'Login selama 500 hari';
	@override String get flavor => 'Kawanku, aku suka catatan.';
}

// Path: misskey.achievements_.types_.login600_
class _Translations$misskey$achievements_$types_$login600_$id_ID extends Translations$misskey$achievements_$types_$login600_$en_US {
	_Translations$misskey$achievements_$types_$login600_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Veteran II';
	@override String get description => 'Login selama 600 hari';
}

// Path: misskey.achievements_.types_.login700_
class _Translations$misskey$achievements_$types_$login700_$id_ID extends Translations$misskey$achievements_$types_$login700_$en_US {
	_Translations$misskey$achievements_$types_$login700_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Veteran III';
	@override String get description => 'Login selama 700 hari';
}

// Path: misskey.achievements_.types_.login800_
class _Translations$misskey$achievements_$types_$login800_$id_ID extends Translations$misskey$achievements_$types_$login800_$en_US {
	_Translations$misskey$achievements_$types_$login800_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sepuh Catatan I';
	@override String get description => 'Login selama 800 hari';
}

// Path: misskey.achievements_.types_.login900_
class _Translations$misskey$achievements_$types_$login900_$id_ID extends Translations$misskey$achievements_$types_$login900_$en_US {
	_Translations$misskey$achievements_$types_$login900_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sepuh Catatan II';
	@override String get description => 'Login selama 900 hari';
}

// Path: misskey.achievements_.types_.login1000_
class _Translations$misskey$achievements_$types_$login1000_$id_ID extends Translations$misskey$achievements_$types_$login1000_$en_US {
	_Translations$misskey$achievements_$types_$login1000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sepuh Catatan III';
	@override String get description => 'Login selama 1000 hari';
	@override String get flavor => 'Terima kasih telah menggunakan Misskey!';
}

// Path: misskey.achievements_.types_.noteClipped1_
class _Translations$misskey$achievements_$types_$noteClipped1_$id_ID extends Translations$misskey$achievements_$types_$noteClipped1_$en_US {
	_Translations$misskey$achievements_$types_$noteClipped1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Harus... Ngeklip...';
	@override String get description => 'Klip catatan pertamamu';
}

// Path: misskey.achievements_.types_.noteFavorited1_
class _Translations$misskey$achievements_$types_$noteFavorited1_$id_ID extends Translations$misskey$achievements_$types_$noteFavorited1_$en_US {
	_Translations$misskey$achievements_$types_$noteFavorited1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pengamat Bintang';
	@override String get description => 'Favoritkan catatan pertamamu';
}

// Path: misskey.achievements_.types_.myNoteFavorited1_
class _Translations$misskey$achievements_$types_$myNoteFavorited1_$id_ID extends Translations$misskey$achievements_$types_$myNoteFavorited1_$en_US {
	_Translations$misskey$achievements_$types_$myNoteFavorited1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pencari Bintang';
	@override String get description => 'Minta orang lain memfavoritkan salah satu catatanmu';
}

// Path: misskey.achievements_.types_.profileFilled_
class _Translations$misskey$achievements_$types_$profileFilled_$id_ID extends Translations$misskey$achievements_$types_$profileFilled_$en_US {
	_Translations$misskey$achievements_$types_$profileFilled_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Siap Sedia';
	@override String get description => 'Atur profil kamu';
}

// Path: misskey.achievements_.types_.markedAsCat_
class _Translations$misskey$achievements_$types_$markedAsCat_$id_ID extends Translations$misskey$achievements_$types_$markedAsCat_$en_US {
	_Translations$misskey$achievements_$types_$markedAsCat_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aku Seekor Kucing';
	@override String get description => 'Tandai akunmu sebagai kucing';
	@override String get flavor => 'Aku beri kamu nama nanti';
}

// Path: misskey.achievements_.types_.following1_
class _Translations$misskey$achievements_$types_$following1_$id_ID extends Translations$misskey$achievements_$types_$following1_$en_US {
	_Translations$misskey$achievements_$types_$following1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ikuti pengguna lain pertamamu';
	@override String get description => 'Ikuti pengguna';
}

// Path: misskey.achievements_.types_.following10_
class _Translations$misskey$achievements_$types_$following10_$id_ID extends Translations$misskey$achievements_$types_$following10_$en_US {
	_Translations$misskey$achievements_$types_$following10_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Terusin... terusin...';
	@override String get description => 'Ikuti 10 pengguna lain';
}

// Path: misskey.achievements_.types_.following50_
class _Translations$misskey$achievements_$types_$following50_$id_ID extends Translations$misskey$achievements_$types_$following50_$en_US {
	_Translations$misskey$achievements_$types_$following50_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Banyak teman';
	@override String get description => 'Ikuti 50 pengguna lain';
}

// Path: misskey.achievements_.types_.following100_
class _Translations$misskey$achievements_$types_$following100_$id_ID extends Translations$misskey$achievements_$types_$following100_$en_US {
	_Translations$misskey$achievements_$types_$following100_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => '100 Teman';
	@override String get description => 'Ikuti 100 pengguna lain';
}

// Path: misskey.achievements_.types_.following300_
class _Translations$misskey$achievements_$types_$following300_$id_ID extends Translations$misskey$achievements_$types_$following300_$en_US {
	_Translations$misskey$achievements_$types_$following300_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kelebihan teman';
	@override String get description => 'Mengikuti 300 pengguna lain';
}

// Path: misskey.achievements_.types_.followers1_
class _Translations$misskey$achievements_$types_$followers1_$id_ID extends Translations$misskey$achievements_$types_$followers1_$en_US {
	_Translations$misskey$achievements_$types_$followers1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pengikut pertama';
	@override String get description => 'Dapatkan 1 pengikut';
}

// Path: misskey.achievements_.types_.followers10_
class _Translations$misskey$achievements_$types_$followers10_$id_ID extends Translations$misskey$achievements_$types_$followers10_$en_US {
	_Translations$misskey$achievements_$types_$followers10_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ikuti aku!';
	@override String get description => 'Dapatkan 10 pengikut';
}

// Path: misskey.achievements_.types_.followers50_
class _Translations$misskey$achievements_$types_$followers50_$id_ID extends Translations$misskey$achievements_$types_$followers50_$en_US {
	_Translations$misskey$achievements_$types_$followers50_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rame-rame';
	@override String get description => 'Dapatkan 50 pengikut';
}

// Path: misskey.achievements_.types_.followers100_
class _Translations$misskey$achievements_$types_$followers100_$id_ID extends Translations$misskey$achievements_$types_$followers100_$en_US {
	_Translations$misskey$achievements_$types_$followers100_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Terkenal';
	@override String get description => 'Dapatkan 100 pengikut';
}

// Path: misskey.achievements_.types_.followers300_
class _Translations$misskey$achievements_$types_$followers300_$id_ID extends Translations$misskey$achievements_$types_$followers300_$en_US {
	_Translations$misskey$achievements_$types_$followers300_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mohon antri satu baris';
	@override String get description => 'Dapatkan 300 pengikut';
}

// Path: misskey.achievements_.types_.followers500_
class _Translations$misskey$achievements_$types_$followers500_$id_ID extends Translations$misskey$achievements_$types_$followers500_$en_US {
	_Translations$misskey$achievements_$types_$followers500_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stasiun Informasi';
	@override String get description => 'Dapatkan 500 pengikut';
}

// Path: misskey.achievements_.types_.followers1000_
class _Translations$misskey$achievements_$types_$followers1000_$id_ID extends Translations$misskey$achievements_$types_$followers1000_$en_US {
	_Translations$misskey$achievements_$types_$followers1000_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Influencer';
	@override String get description => 'Dapatkan 1000 pengikut';
}

// Path: misskey.achievements_.types_.collectAchievements30_
class _Translations$misskey$achievements_$types_$collectAchievements30_$id_ID extends Translations$misskey$achievements_$types_$collectAchievements30_$en_US {
	_Translations$misskey$achievements_$types_$collectAchievements30_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kolektor pencapaian';
	@override String get description => 'Dapatkan 30 pencapaian';
}

// Path: misskey.achievements_.types_.viewAchievements3min_
class _Translations$misskey$achievements_$types_$viewAchievements3min_$id_ID extends Translations$misskey$achievements_$types_$viewAchievements3min_$en_US {
	_Translations$misskey$achievements_$types_$viewAchievements3min_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Suka Pencapaian';
	@override String get description => 'Lugat daftar pencapaianmu setidaknya 3 menit';
}

// Path: misskey.achievements_.types_.iLoveMisskey_
class _Translations$misskey$achievements_$types_$iLoveMisskey_$id_ID extends Translations$misskey$achievements_$types_$iLoveMisskey_$en_US {
	_Translations$misskey$achievements_$types_$iLoveMisskey_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'I Love Misskey';
	@override String get description => 'Catat "I ❤ #Misskey"';
	@override String get flavor => 'Tim pengembang misskey sangat mengapresiasi dukungan kamu!';
}

// Path: misskey.achievements_.types_.foundTreasure_
class _Translations$misskey$achievements_$types_$foundTreasure_$id_ID extends Translations$misskey$achievements_$types_$foundTreasure_$en_US {
	_Translations$misskey$achievements_$types_$foundTreasure_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Berburu Harta Karun';
	@override String get description => 'Kamu telah menemukan harta karun tersembunyi';
}

// Path: misskey.achievements_.types_.client30min_
class _Translations$misskey$achievements_$types_$client30min_$id_ID extends Translations$misskey$achievements_$types_$client30min_$en_US {
	_Translations$misskey$achievements_$types_$client30min_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Istirahat pendek';
	@override String get description => 'Habiskan waktu 30 menit di Misskey';
}

// Path: misskey.achievements_.types_.client60min_
class _Translations$misskey$achievements_$types_$client60min_$id_ID extends Translations$misskey$achievements_$types_$client60min_$en_US {
	_Translations$misskey$achievements_$types_$client60min_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tidak ada "Miss" dalam Misskey';
	@override String get description => 'Biarkan Misskey tetap terbuka setidaknya selama 60 menit';
}

// Path: misskey.achievements_.types_.noteDeletedWithin1min_
class _Translations$misskey$achievements_$types_$noteDeletedWithin1min_$id_ID extends Translations$misskey$achievements_$types_$noteDeletedWithin1min_$en_US {
	_Translations$misskey$achievements_$types_$noteDeletedWithin1min_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Eh, salah coy!';
	@override String get description => 'Hapus catatan kurang dari semenit kamu catat';
}

// Path: misskey.achievements_.types_.postedAtLateNight_
class _Translations$misskey$achievements_$types_$postedAtLateNight_$id_ID extends Translations$misskey$achievements_$types_$postedAtLateNight_$en_US {
	_Translations$misskey$achievements_$types_$postedAtLateNight_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nokturnal';
	@override String get description => 'Catat catatan di tengah malam hari';
	@override String get flavor => 'Udah waktunya boboq.';
}

// Path: misskey.achievements_.types_.postedAt0min0sec_
class _Translations$misskey$achievements_$types_$postedAt0min0sec_$id_ID extends Translations$misskey$achievements_$types_$postedAt0min0sec_$en_US {
	_Translations$misskey$achievements_$types_$postedAt0min0sec_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jam ngomong';
	@override String get description => 'Catat catatan di jam 00.00';
	@override String get flavor => 'Tik Tok Tik Toeeeng';
}

// Path: misskey.achievements_.types_.selfQuote_
class _Translations$misskey$achievements_$types_$selfQuote_$id_ID extends Translations$misskey$achievements_$types_$selfQuote_$en_US {
	_Translations$misskey$achievements_$types_$selfQuote_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rujukan mandiri';
	@override String get description => 'Kutip catatanmu sendiri';
}

// Path: misskey.achievements_.types_.htl20npm_
class _Translations$misskey$achievements_$types_$htl20npm_$id_ID extends Translations$misskey$achievements_$types_$htl20npm_$en_US {
	_Translations$misskey$achievements_$types_$htl20npm_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lini masa mengalir';
	@override String get description => 'Memiliki lini masa beranda dengan kecepatan melebihi 20 cpm (catatan per menit)';
}

// Path: misskey.achievements_.types_.viewInstanceChart_
class _Translations$misskey$achievements_$types_$viewInstanceChart_$id_ID extends Translations$misskey$achievements_$types_$viewInstanceChart_$en_US {
	_Translations$misskey$achievements_$types_$viewInstanceChart_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Analis';
	@override String get description => 'Lihat bagan instansimu';
}

// Path: misskey.achievements_.types_.outputHelloWorldOnScratchpad_
class _Translations$misskey$achievements_$types_$outputHelloWorldOnScratchpad_$id_ID extends Translations$misskey$achievements_$types_$outputHelloWorldOnScratchpad_$en_US {
	_Translations$misskey$achievements_$types_$outputHelloWorldOnScratchpad_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Halo, dunia!';
	@override String get description => 'Munculkan "hello world" di Scratchpad';
}

// Path: misskey.achievements_.types_.open3windows_
class _Translations$misskey$achievements_$types_$open3windows_$id_ID extends Translations$misskey$achievements_$types_$open3windows_$en_US {
	_Translations$misskey$achievements_$types_$open3windows_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jendela ganda';
	@override String get description => 'Memiliki setidaknya 3 jendela yang terbuka secara bersamaan';
}

// Path: misskey.achievements_.types_.driveFolderCircularReference_
class _Translations$misskey$achievements_$types_$driveFolderCircularReference_$id_ID extends Translations$misskey$achievements_$types_$driveFolderCircularReference_$en_US {
	_Translations$misskey$achievements_$types_$driveFolderCircularReference_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Referensi Siklus';
	@override String get description => 'Mencoba membuat folder bersarang rekursif di Drive';
}

// Path: misskey.achievements_.types_.reactWithoutRead_
class _Translations$misskey$achievements_$types_$reactWithoutRead_$id_ID extends Translations$misskey$achievements_$types_$reactWithoutRead_$en_US {
	_Translations$misskey$achievements_$types_$reactWithoutRead_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Beneran udah dibaca?';
	@override String get description => 'Mereaksi catatan dengan 100 karakter panjangnya dalam 3 detik setelah dicatat';
}

// Path: misskey.achievements_.types_.clickedClickHere_
class _Translations$misskey$achievements_$types_$clickedClickHere_$id_ID extends Translations$misskey$achievements_$types_$clickedClickHere_$en_US {
	_Translations$misskey$achievements_$types_$clickedClickHere_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Klik di sini';
	@override String get description => 'Kamu telah mengeklik disini';
}

// Path: misskey.achievements_.types_.justPlainLucky_
class _Translations$misskey$achievements_$types_$justPlainLucky_$id_ID extends Translations$misskey$achievements_$types_$justPlainLucky_$en_US {
	_Translations$misskey$achievements_$types_$justPlainLucky_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lagi Beruntung';
	@override String get description => 'Mendapatkan kesempatan dengan kemungkinan 0.01% setiap 10 detik';
}

// Path: misskey.achievements_.types_.setNameToSyuilo_
class _Translations$misskey$achievements_$types_$setNameToSyuilo_$id_ID extends Translations$misskey$achievements_$types_$setNameToSyuilo_$en_US {
	_Translations$misskey$achievements_$types_$setNameToSyuilo_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'God Complex';
	@override String get description => 'Atur namamu jadi "syuilo"';
}

// Path: misskey.achievements_.types_.passedSinceAccountCreated1_
class _Translations$misskey$achievements_$types_$passedSinceAccountCreated1_$id_ID extends Translations$misskey$achievements_$types_$passedSinceAccountCreated1_$en_US {
	_Translations$misskey$achievements_$types_$passedSinceAccountCreated1_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perayaan Satu Tahun';
	@override String get description => 'Satu tahun telah lewat sejak akunmu dibuat';
}

// Path: misskey.achievements_.types_.passedSinceAccountCreated2_
class _Translations$misskey$achievements_$types_$passedSinceAccountCreated2_$id_ID extends Translations$misskey$achievements_$types_$passedSinceAccountCreated2_$en_US {
	_Translations$misskey$achievements_$types_$passedSinceAccountCreated2_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perayaan Dua Tahun';
	@override String get description => 'Dua tahun telah lewat sejak akunmu dibuat';
}

// Path: misskey.achievements_.types_.passedSinceAccountCreated3_
class _Translations$misskey$achievements_$types_$passedSinceAccountCreated3_$id_ID extends Translations$misskey$achievements_$types_$passedSinceAccountCreated3_$en_US {
	_Translations$misskey$achievements_$types_$passedSinceAccountCreated3_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perayaan Tiga Tahun';
	@override String get description => 'Tiga tahun telah lewat sejak akunmu dibuat';
}

// Path: misskey.achievements_.types_.loggedInOnBirthday_
class _Translations$misskey$achievements_$types_$loggedInOnBirthday_$id_ID extends Translations$misskey$achievements_$types_$loggedInOnBirthday_$en_US {
	_Translations$misskey$achievements_$types_$loggedInOnBirthday_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selamat Ulang Tahun';
	@override String get description => 'Login di hari ulang tahunmu';
}

// Path: misskey.achievements_.types_.loggedInOnNewYearsDay_
class _Translations$misskey$achievements_$types_$loggedInOnNewYearsDay_$id_ID extends Translations$misskey$achievements_$types_$loggedInOnNewYearsDay_$en_US {
	_Translations$misskey$achievements_$types_$loggedInOnNewYearsDay_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selamat Tahun Baru!';
	@override String get description => 'Login di hari pertama tahun baru';
	@override String get flavor => 'Untuk tahun baru yang berkah bagi instansi ini';
}

// Path: misskey.achievements_.types_.cookieClicked_
class _Translations$misskey$achievements_$types_$cookieClicked_$id_ID extends Translations$misskey$achievements_$types_$cookieClicked_$en_US {
	_Translations$misskey$achievements_$types_$cookieClicked_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Permainan dimana kamu mengeklik kue';
	@override String get description => 'Mengeklik kue';
	@override String get flavor => 'Tunggu, apakah kamu sedang berada di website yang benar?';
}

// Path: misskey.achievements_.types_.brainDiver_
class _Translations$misskey$achievements_$types_$brainDiver_$id_ID extends Translations$misskey$achievements_$types_$brainDiver_$en_US {
	_Translations$misskey$achievements_$types_$brainDiver_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Brain Diver';
	@override String get description => 'Posting tautan mengenai Brain Diver';
	@override String get flavor => 'Misskey-Misskey La-Tu-Ma';
}

// Path: misskey.achievements_.types_.smashTestNotificationButton_
class _Translations$misskey$achievements_$types_$smashTestNotificationButton_$id_ID extends Translations$misskey$achievements_$types_$smashTestNotificationButton_$en_US {
	_Translations$misskey$achievements_$types_$smashTestNotificationButton_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tes overflow';
	@override String get description => 'Picu tes notifikasi secara berulang dalam waktu yang sangat pendek';
}

// Path: misskey.achievements_.types_.tutorialCompleted_
class _Translations$misskey$achievements_$types_$tutorialCompleted_$id_ID extends Translations$misskey$achievements_$types_$tutorialCompleted_$en_US {
	_Translations$misskey$achievements_$types_$tutorialCompleted_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ijazah Sekolah Dasar Misskey';
	@override String get description => 'Tutorial selesai';
}

// Path: misskey.achievements_.types_.bubbleGameExplodingHead_
class _Translations$misskey$achievements_$types_$bubbleGameExplodingHead_$id_ID extends Translations$misskey$achievements_$types_$bubbleGameExplodingHead_$en_US {
	_Translations$misskey$achievements_$types_$bubbleGameExplodingHead_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => '🤯';
	@override String get description => 'Obyek paling terbesar di permainan gelembung';
}

// Path: misskey.achievements_.types_.bubbleGameDoubleExplodingHead_
class _Translations$misskey$achievements_$types_$bubbleGameDoubleExplodingHead_$id_ID extends Translations$misskey$achievements_$types_$bubbleGameDoubleExplodingHead_$en_US {
	_Translations$misskey$achievements_$types_$bubbleGameDoubleExplodingHead_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ganda 🤯';
	@override String get description => 'Dua dari obyek paling terbesar pada permainan gelembung di waktu yang sama';
	@override String get flavor => 'Kamu dapat mengisi kotak makan siang seperti ini 🤯 🤯.';
}

// Path: misskey.pages_.blocks.note_
class _Translations$misskey$pages_$blocks$note_$id_ID extends Translations$misskey$pages_$blocks$note_$en_US {
	_Translations$misskey$pages_$blocks$note_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get id => 'ID Catatan';
	@override String get idDescription => 'Kamu dapat menyetel ini dengan menempelkan tautan URL Catatan.';
	@override String get detailed => 'Tampilan rincian';
}

// Path: misskey.abuseReport_.notificationRecipient_.recipientType_
class _Translations$misskey$abuseReport_$notificationRecipient_$recipientType_$id_ID extends Translations$misskey$abuseReport_$notificationRecipient_$recipientType_$en_US {
	_Translations$misskey$abuseReport_$notificationRecipient_$recipientType_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get mail => 'Surel';
	@override String get webhook => 'Webhook';
}

// Path: misskey.externalResourceInstaller_.errors_.invalidParams_
class _Translations$misskey$externalResourceInstaller_$errors_$invalidParams_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$invalidParams_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$invalidParams_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Parameter tidak valid';
	@override String get description => 'Tidak cukup informasi untuk memuat data dari situs eksternal. Mohon konfirmasi kembali URL yang dimasukkan.';
}

// Path: misskey.externalResourceInstaller_.errors_.resourceTypeNotSupported_
class _Translations$misskey$externalResourceInstaller_$errors_$resourceTypeNotSupported_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$resourceTypeNotSupported_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$resourceTypeNotSupported_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sumber daya eksternal ini tidak didukung';
	@override String get description => 'Tipe sumber daya eksternal ini tidak didukung. Mohon kontak administrator dari situs tersebut.';
}

// Path: misskey.externalResourceInstaller_.errors_.failedToFetch_
class _Translations$misskey$externalResourceInstaller_$errors_$failedToFetch_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$failedToFetch_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$failedToFetch_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gagal memuat data';
	@override String get fetchErrorDescription => 'Kesalahan terjadi ketika menghubungkan dengan situs eksternal. Jika percobaan kembali tidak dapat memperbaiki masalah ini, mohon hubungi administrator dari situs tersebut.';
	@override String get parseErrorDescription => 'Kesalahan terjadi dalam memproses data yang dimuat dari situs eksternal. Mohon hubungi administrator dari situs tersebut.';
}

// Path: misskey.externalResourceInstaller_.errors_.hashUnmatched_
class _Translations$misskey$externalResourceInstaller_$errors_$hashUnmatched_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$hashUnmatched_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$hashUnmatched_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verifikasi data gagal';
	@override String get description => 'Kesalahan terjadi dalam memverifikasi integritas data yang diambil. Sebagai pencegahan keamanan, pemasangan tidak dapat dilanjutkan. Mohon hubungi administrator dari situs tersebut.';
}

// Path: misskey.externalResourceInstaller_.errors_.pluginParseFailed_
class _Translations$misskey$externalResourceInstaller_$errors_$pluginParseFailed_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$pluginParseFailed_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$pluginParseFailed_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kesalahan AiScript';
	@override String get description => 'Data yang diminta telah diambil dengan sukses, namun kesalahan terjadi ketika AiScript melakukan parsing. Mohon hubungi pembuat plugin. Detil kesalahan dapat dilihat pada konsol Javascript.';
}

// Path: misskey.externalResourceInstaller_.errors_.pluginInstallFailed_
class _Translations$misskey$externalResourceInstaller_$errors_$pluginInstallFailed_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$pluginInstallFailed_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$pluginInstallFailed_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pemasangan plugin gagal';
	@override String get description => 'Kesalahan terjadi ketika pemasangan plugin. Mohon coba lagi. Detil kesalahan dapat dilihat pada konsol Javascript.';
}

// Path: misskey.externalResourceInstaller_.errors_.themeParseFailed_
class _Translations$misskey$externalResourceInstaller_$errors_$themeParseFailed_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$themeParseFailed_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$themeParseFailed_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Parsing tema gagal';
	@override String get description => 'Data yang diminta telah diambil dengan sukses, namun kesalahan terjadi ketika tema melakukan parsing. Mohon hubungi pembuat tema. Detil kesalahan dapat dilihat pada konsol Javascript.';
}

// Path: misskey.externalResourceInstaller_.errors_.themeInstallFailed_
class _Translations$misskey$externalResourceInstaller_$errors_$themeInstallFailed_$id_ID extends Translations$misskey$externalResourceInstaller_$errors_$themeInstallFailed_$en_US {
	_Translations$misskey$externalResourceInstaller_$errors_$themeInstallFailed_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pemasangan tema gagal';
	@override String get description => 'Kesalahan terjadi ketika pemasangan tema. Mohon coba lagi. Detil kesalahan dapat dilihat pada konsol Javascript.';
}

// Path: misskey.initialTutorial_.postNote_.cw_.exampleNote_
class _Translations$misskey$initialTutorial_$postNote_$cw_$exampleNote_$id_ID extends Translations$misskey$initialTutorial_$postNote_$cw_$exampleNote_$en_US {
	_Translations$misskey$initialTutorial_$postNote_$cw_$exampleNote_$id_ID._(TranslationsIdId root) : this._root = root, super.internal(root);

	final TranslationsIdId _root; // ignore: unused_field

	// Translations
	@override String get cw => 'Peringatan: Bikin Lapar!';
	@override String get note => 'Baru aja makan donat berlapis coklat 🍩😋';
}
