// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Krypta Chat';

  @override
  String get calculator => 'Calculadora';

  @override
  String get messenger => 'Mensagens';

  @override
  String get settings => 'Definições';

  @override
  String get chats => 'Chats';

  @override
  String get contacts => 'Contactos';

  @override
  String get setupTitle => 'Bem-vindo ao Krypta Chat';

  @override
  String get setupSubtitle => 'Configure os seus códigos secretos para começar';

  @override
  String get secretCodeLabel => 'Código secreto';

  @override
  String get secretCodeHint =>
      'Introduza o código que desbloqueia as suas mensagens';

  @override
  String get deleteCodeLabel => 'Código de eliminação';

  @override
  String get deleteCodeHint =>
      'Introduza um código que apaga todos os dados de imediato';

  @override
  String get setupComplete => 'Configuração concluída';

  @override
  String get setupContinue => 'Continuar';

  @override
  String get setupCodesInfo =>
      'Todos os códigos têm de ser diferentes e ter pelo menos 4 dígitos';

  @override
  String get back => 'Voltar';

  @override
  String get next => 'Seguinte';

  @override
  String get newChat => 'Nova conversa';

  @override
  String get typeMessage => 'Escreva uma mensagem...';

  @override
  String get send => 'Enviar';

  @override
  String get delivered => 'Entregue';

  @override
  String get sent => 'Enviada';

  @override
  String get read => 'Lida';

  @override
  String get typing => 'a escrever...';

  @override
  String get selfDestructTimer => 'Temporizador de autodestruição';

  @override
  String get seconds30 => '30 segundos';

  @override
  String get minutes5 => '5 minutos';

  @override
  String get hour1 => '1 hora';

  @override
  String get day1 => '1 dia';

  @override
  String get week1 => '1 semana';

  @override
  String get off => 'Desligado';

  @override
  String get emergencyDelete => 'Eliminação de emergência';

  @override
  String get emergencyDeleteDescription =>
      'Apaga de imediato todos os dados e chaves e termina a sessão';

  @override
  String get allDataDeleted => 'Todos os dados foram apagados';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get securitySettings => 'Segurança';

  @override
  String get changeSecretCode => 'Alterar o código secreto';

  @override
  String get changeDeleteCode => 'Alterar o código de eliminação';

  @override
  String get biometricUnlock => 'Desbloqueio biométrico';

  @override
  String get biometricDescription =>
      'Exigir Face ID ou impressão digital após a introdução do código';

  @override
  String get autoDeleteMessages => 'Eliminação automática de mensagens';

  @override
  String get accountSection => 'Conta';

  @override
  String get privacySection => 'Privacidade';

  @override
  String get dangerZone => 'Zona de risco';

  @override
  String get deleteAccount => 'Eliminar conta e dados';

  @override
  String get about => 'Acerca do Krypta Chat';

  @override
  String version(String version) {
    return 'Versão $version';
  }

  @override
  String get noChats => 'Ainda não há conversas';

  @override
  String get noChatsSubtitle =>
      'Inicie uma nova conversa para trocar mensagens em segurança';

  @override
  String get encryptionInfo => 'As mensagens são cifradas de ponta a ponta';

  @override
  String get anonymousUser => 'Utilizador anónimo';

  @override
  String get userIdLabel => 'O seu ID';

  @override
  String get userIdCopied =>
      'ID de utilizador copiado para a área de transferência';

  @override
  String get addContactById => 'Adicionar contacto por ID';

  @override
  String get contactIdHint => 'Introduza o ID do contacto';

  @override
  String get addContact => 'Adicionar contacto';

  @override
  String get cannotAddYourself => 'Não se pode adicionar a si próprio';

  @override
  String get userNotFound => 'Utilizador não encontrado';

  @override
  String get myQrCode => 'O meu código QR';

  @override
  String get scanQrCode => 'Ler código QR';

  @override
  String get scanQr => 'Ler QR';

  @override
  String get qrScanHint => 'Aponte a câmara para um código QR do Krypta';

  @override
  String get qrShareHint =>
      'Os outros podem ler este código QR para te adicionarem como contacto.';

  @override
  String get yourQrCode => 'O seu código QR';

  @override
  String get idCopied => 'ID copiado';

  @override
  String get qrWebUnavailable =>
      'A leitura de códigos QR não está disponível na web.\nUse um dispositivo móvel para ler códigos QR.';

  @override
  String get thatsYourOwnId => 'Esse é o seu próprio ID';

  @override
  String get renameChat => 'Mudar o nome da conversa';

  @override
  String get chatName => 'Nome da conversa';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get skip => 'Ignorar';

  @override
  String get deleteChat => 'Eliminar conversa';

  @override
  String get deleteContact => 'Eliminar contacto';

  @override
  String get deleteContactTitle => 'Eliminar contacto?';

  @override
  String deleteContactBody(String name) {
    return '$name desaparece da tua lista de contactos, e a conversa também. Do outro lado não muda nada. Poderá enviar-te um novo pedido mais tarde.';
  }

  @override
  String get clearChat => 'Limpar conversa';

  @override
  String clearChatConfirm(String name) {
    return 'Eliminar todas as mensagens deste chat? No dispositivo de $name desaparecem também as mensagens que enviaste — as dele mantêm-se. Isto não pode ser anulado.';
  }

  @override
  String get autoDeleteTimer => 'Temporizador de eliminação automática';

  @override
  String get autoDeleteHint =>
      'As mensagens novas desta conversa são apagadas automaticamente após o tempo escolhido. A definição vale para os dois lados.';

  @override
  String get autoDeleteAfterRead => 'Logo após a leitura';

  @override
  String get chatDefault => 'Predefinição da conversa';

  @override
  String chatDefaultWithTimer(String timer) {
    return 'Predefinição da conversa ($timer)';
  }

  @override
  String messagesAutoDelete(String timer) {
    return 'As mensagens são eliminadas automaticamente após $timer';
  }

  @override
  String get onlyVisibleToYou => 'Visível apenas para si';

  @override
  String get passwordProtected => 'Protegida por palavra-passe';

  @override
  String get lockMessage => 'Bloquear mensagem';

  @override
  String get lockMessageHint =>
      'Defina uma palavra-passe para a próxima mensagem. O destinatário terá de a introduzir para a ler.';

  @override
  String get enterPassword => 'Introduza a palavra-passe';

  @override
  String get setPassword => 'Definir palavra-passe';

  @override
  String get passwordRequired => 'Palavra-passe necessária';

  @override
  String get passwordRequiredHint =>
      'Introduza a palavra-passe para decifrar esta mensagem.';

  @override
  String get password => 'Palavra-passe';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlocked => 'Desbloqueado';

  @override
  String get wrongPassword => 'Palavra-passe incorreta';

  @override
  String get tapToUnlock => 'Toque para desbloquear';

  @override
  String get awaitingUnlock => 'Visível após o desbloqueio';

  @override
  String get unblockToSend =>
      'Desbloqueia este contacto para enviar mensagens.';

  @override
  String selfDestructSetTo(String dauer) {
    return 'Autodestruição definida para $dauer';
  }

  @override
  String get selfDestructTurnedOff => 'Autodestruição desativada';

  @override
  String get nameThisContact => 'Dê um nome a este contacto';

  @override
  String get nameContactHint =>
      'Atribua um nome a este contacto para saber quem é. Só você vê esta etiqueta.';

  @override
  String get nameContactPlaceholder => 'p. ex. Alex, mãe, trabalho...';

  @override
  String get selfDestructTimerLabel => 'Temporizador de autodestruição';

  @override
  String get vaultPassword => 'Palavra-passe do cofre';

  @override
  String get vaultPasswordDescription =>
      'Exigir uma palavra-passe forte após o código, antes de aceder às mensagens';

  @override
  String get vaultPasswordTitle => 'Cofre bloqueado';

  @override
  String get vaultPasswordHint =>
      'Introduza a palavra-passe do cofre para aceder às mensagens.';

  @override
  String get setVaultPassword => 'Definir palavra-passe do cofre';

  @override
  String get changeVaultPassword => 'Alterar palavra-passe do cofre';

  @override
  String get removeVaultPassword => 'Remover palavra-passe do cofre';

  @override
  String get vaultPasswordSet => 'Palavra-passe do cofre definida';

  @override
  String get vaultPasswordRemoved => 'Palavra-passe do cofre removida';

  @override
  String get vaultPasswordRules =>
      'Pelo menos 10 caracteres, com maiúscula, minúscula, número e carácter especial.';

  @override
  String get newPassword => 'Nova palavra-passe';

  @override
  String get confirmPassword => 'Confirmar palavra-passe';

  @override
  String get passwordsDoNotMatch => 'As palavras-passe não coincidem';

  @override
  String get passwordTooWeak => 'A palavra-passe não cumpre os requisitos';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteMessage => 'Eliminar mensagem';

  @override
  String get deleteMessageConfirm =>
      'Esta mensagem será eliminada definitivamente deste dispositivo.';

  @override
  String get deleteForMe => 'Eliminar para mim';

  @override
  String get deleteForEveryone => 'Eliminar para todos';

  @override
  String get deleteForEveryoneConfirm =>
      'Esta mensagem será eliminada tanto para si como para o destinatário.';

  @override
  String get resendMessage => 'Enviar novamente';

  @override
  String get messageNotSent => 'Não enviada. Toque para tentar de novo.';

  @override
  String get qrInvalidFormat =>
      'Formato de código QR inválido. Só são aceites códigos QR do Krypta.';

  @override
  String get qrUnsupportedVersion =>
      'Versão de código QR não suportada. Atualize a aplicação.';

  @override
  String get qrFingerprintMismatch =>
      'Aviso de segurança: a impressão digital do código QR foi adulterada. Operação cancelada.';

  @override
  String get qrKeyMismatch =>
      'AVISO DE SEGURANÇA: a chave do servidor NÃO corresponde à do código QR. Possível ataque detetado. O contacto foi bloqueado.';

  @override
  String get qrVerified => 'Chave verificada';

  @override
  String get verificationStale => 'A verificação tem mais de 90 dias';

  @override
  String get verifyNow => 'Verificar novamente';

  @override
  String get showTutorial => 'Ver o tutorial outra vez';

  @override
  String get showTutorialSubtitle => 'Repetir a introdução';

  @override
  String get openSourceLicenses => 'Licenças de código aberto';

  @override
  String get openSourceLicensesSubtitle => 'Bibliotecas de terceiros e avisos';

  @override
  String get aboutClose => 'Fechar';

  @override
  String get confirm => 'Confirmar';

  @override
  String lockedForSeconds(int seconds) {
    return 'Bloqueado durante $seconds segundos.';
  }

  @override
  String wrongPasswordWarning(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'Restam $remaining tentativas',
      one: 'Resta 1 tentativa',
    );
    return 'Palavra-passe incorreta. $_temp0 antes de todos os dados serem apagados.';
  }

  @override
  String get keysNotPublishedDenied =>
      'O servidor recusou as suas chaves – ninguém lhe consegue escrever.';

  @override
  String get keysNotPublishedFailed =>
      'Não foi possível publicar as suas chaves – ninguém lhe consegue escrever.';

  @override
  String get biometricUnlockReason => 'Desbloquear o Krypta Messenger';

  @override
  String get deviceCompromised => 'O dispositivo pode estar comprometido.';

  @override
  String get deviceCompromisedDegraded =>
      'O dispositivo pode estar comprometido. Segurança por hardware desativada.';

  @override
  String get fieldRequired => 'Obrigatório';

  @override
  String codeMinDigits(int count) {
    return 'Pelo menos $count dígitos';
  }

  @override
  String get codeDigitsOnly => 'Apenas dígitos';

  @override
  String get deleteCodeMustDiffer =>
      'O código de eliminação tem de ser diferente do código secreto.';

  @override
  String get setupFailed => 'A configuração falhou. Tente novamente.';

  @override
  String get setupSecretCodeSubtitle =>
      'Introduza-o na calculadora para abrir o seu cofre.';

  @override
  String get setupDeleteCodeSubtitle =>
      'Apaga tudo de imediato. Use apenas em emergências.';

  @override
  String get contactKeyChangedWarning =>
      'A chave de segurança deste contacto mudou. As mensagens ficam bloqueadas até verificar a identidade dele. Leia o código QR ou comparem os números de segurança para retomar a conversa.';

  @override
  String get verifyIdentity => 'Verificar identidade';

  @override
  String get safetyNumberCompareHint =>
      'Comparem os números de segurança ou leiam os códigos QR para verificar a cifra de ponta a ponta.';

  @override
  String get viewSafetyNumber => 'Ver número de segurança';

  @override
  String get safetyNumberTitle => 'Número de segurança';

  @override
  String get safetyNumberCopied => 'Número de segurança copiado';

  @override
  String get safetyNumberMatchHint =>
      'Compare este número com o do seu contacto. Se coincidirem, a vossa conversa é segura.';

  @override
  String get verificationFailedKeyMismatch =>
      'A verificação falhou – as chaves não coincidem';

  @override
  String get markVerified => 'Marcar como verificado';

  @override
  String get securitySettingsReason => 'Alterar as definições de segurança';

  @override
  String get vaultPasswordReAuthHint =>
      'Introduza a palavra-passe do cofre para alterar as definições de segurança.';

  @override
  String get codeAlreadyInUse => 'Este código já está a ser usado noutra ação.';

  @override
  String get deviceSecure => 'Dispositivo seguro';

  @override
  String get deviceCompromisedDetected => 'Comprometimento detetado';

  @override
  String get deviceStatusUnknown => 'Estado desconhecido';

  @override
  String get deviceSecureSubtitle => 'Sem indícios de root, jailbreak ou Frida';

  @override
  String get deviceCompromisedSubtitle =>
      'Root, jailbreak ou instrumentação detetados. Segurança por hardware desativada.';

  @override
  String get deviceStatusUnknownSubtitle =>
      'A verificação de integridade falhou – modo restrito ativo.';

  @override
  String get hardwareEnclave => 'Enclave de hardware';

  @override
  String get hardwareTee => 'Armazenamento de chaves TEE';

  @override
  String get hardwareSoftware => 'Armazenamento de chaves por software';

  @override
  String get hardwareBoundSubtitle =>
      'Chave da base de dados associada ao hardware';

  @override
  String get hardwareEnclaveSubtitle => 'StrongBox/Secure Enclave disponível';

  @override
  String get hardwareTeeSubtitle =>
      'Chave guardada no Trusted Execution Environment';

  @override
  String get hardwareSoftwareSubtitle =>
      'Não há segurança por hardware disponível';

  @override
  String get pushNotifications => 'Notificações push';

  @override
  String get pushNotificationsOn =>
      'Ativadas – o ecrã de bloqueio avisa que chegou algo';

  @override
  String get pushNotificationsOff =>
      'Desativadas – as mensagens continuam a chegar, vê-as ao abrir a aplicação';

  @override
  String get readReceipts => 'Confirmações de leitura';

  @override
  String get readReceiptsOn => 'Ativadas – o remetente vê quando lê';

  @override
  String get readReceiptsOff => 'Desativadas – privacidade máxima';

  @override
  String get privacyPolicyBody =>
      'Krypta Chat para Android: Política de privacidade\n\nÚltima atualização: dezembro de 2026\nOnline: https://marco-p-keller.github.io/krypta-site/privacy-android-pt.html\n\n1. Responsável pelo tratamento\nConnexa GmbH, Wilerstrasse 82, 8370 Sirnach, Suíça\nPrivacidade: privacy@connexa-gmbh.ch\nSuporte: support@connexa-gmbh.ch\n\n2. Que dados são tratados\nO Krypta trata tão poucos dados quanto é tecnicamente possível:\n• Um identificador anónimo (Firebase Authentication). Sem e-mail, sem nome, sem número de telefone.\n• As suas chaves públicas e um registo assinado das suas alterações (transparência de chaves), para que outros lhe possam escrever de forma cifrada.\n• Um token push (Firebase Cloud Messaging), para que o seu dispositivo possa avisar de novas mensagens.\n• As suas mensagens, mas apenas cifradas ponto a ponto e apenas até à entrega.\n• Denúncias: se denunciar um contacto ou uma mensagem, é enviado um e-mail ao nosso suporte com ambos os identificadores e, se denunciar uma mensagem, o respetivo texto. Vê tudo antes de enviar.\nNão são recolhidos: lista de contactos, localização, identificadores de publicidade, estatísticas de utilização.\n\n3. Cifragem\nAs mensagens são cifradas ponto a ponto (protocolo Signal: X3DH e Double Ratchet, XChaCha20-Poly1305). Nem o servidor nem nós as podemos ler. No seu dispositivo, as conversas são guardadas cifradas, a chave protegida pelo Android Keystore, nada disso em cópias de segurança.\n\n4. Conservação\n• Mensagens: apagadas do servidor assim que o seu contacto as recebe; as nunca recolhidas, o mais tardar após 24 horas.\n• Identificador, chaves públicas, token push: até apagar a sua conta.\n• Denúncias: enquanto o seu tratamento o exigir, no máximo 12 meses.\n\n5. Destinatários e transferências\nNão vendemos dados nem os partilhamos para publicidade. Utilizamos o Google Firebase como subcontratante (Authentication, Firestore, Cloud Messaging, Cloud Functions). Os servidores estão nos EUA; as transferências baseiam-se nas cláusulas contratuais-tipo da Comissão Europeia e no Swiss-U.S. Data Privacy Framework. As notificações são entregues pela Google (Firebase Cloud Messaging), sem o conteúdo das mensagens.\n\n6. Sem rastreadores\nO Krypta não contém ferramentas de análise, publicidade nem rastreadores.\n\n7. Eliminação\nPode apagar tudo de forma irreversível a qualquer momento: nos Ajustes com «Eliminar conta e dados», com o código de apagamento na calculadora, com «Eliminação de emergência» ou após cinco senhas do cofre erradas. São apagados os dados do dispositivo e a sua conta no servidor.\n\n8. Os seus direitos\nNos termos da lei suíça de proteção de dados e, quando aplicável, do RGPD, tem direito de acesso, retificação, apagamento, portabilidade e oposição, bem como de apresentar reclamação a uma autoridade de controlo (na Suíça: o PFPDT). Como o Krypta não conhece nomes, precisamos do seu ID Krypta para qualquer pedido. Escreva para privacy@connexa-gmbh.ch.\n\n9. Alterações\nEsta política pode mudar. A versão atual está sempre disponível na app e no endereço acima.';

  @override
  String get tutStartSetup => 'Iniciar configuração';

  @override
  String get tutWelcomeTitle => 'Bem-vindo ao Krypta';

  @override
  String get tutWelcomeBody =>
      'Por fora, uma calculadora. Atrás estão as tuas mensagens, cifradas.';

  @override
  String get tutAddContactsTitle => 'Adicionar contactos';

  @override
  String get tutChatFeaturesIntro =>
      'Funções adicionais para as tuas mensagens.';

  @override
  String get tutLockMessageDesc =>
      'Envia mensagens protegidas com uma palavra-passe.';

  @override
  String get tutAutoDeleteDesc =>
      'Para a conversa toda ou para uma única mensagem. Apagada após a entrega.';

  @override
  String get tutReadyTitle => 'Pronto';

  @override
  String get tutReadyBody => 'Falta um ponto. É o mais importante.';

  @override
  String get language => 'Idioma';

  @override
  String get chooseLanguage => 'Escolha o seu idioma';

  @override
  String get deviceSecuritySection => 'Segurança do dispositivo';

  @override
  String get tutChatFeaturesTitle => 'Mensagens';

  @override
  String get blockContact => 'Bloquear';

  @override
  String get authentication => 'Autenticação';

  @override
  String get contactRequestTitle => 'Pedido de contacto';

  @override
  String get contactRequestIncomingHint =>
      'Esta pessoa quer escrever-lhe. Só poderão escrever-se depois de a aceitar.';

  @override
  String get acceptRequest => 'Aceitar';

  @override
  String get declineRequest => 'Recusar';

  @override
  String get contactRequestSent => 'Pedido enviado';

  @override
  String get contactRequestWaitingHint =>
      'Poderá escrever assim que a outra pessoa aceitar.';

  @override
  String get resendRequest => 'Pedir novamente';

  @override
  String get acceptToReply => 'Aceite o pedido para responder';

  @override
  String get requestBadge => 'Pedido';

  @override
  String get blockContactConfirm =>
      'Bloquear esta pessoa? Não poderá escrever-lhe e não será informada.';

  @override
  String get unblockContact => 'Desbloquear';

  @override
  String get contactBlocked => 'Bloqueado';

  @override
  String get minute1 => '1 minuto';

  @override
  String get welcomeBack => 'Bem-vindo de volta';

  @override
  String get minutes30 => '30 minutos';

  @override
  String get screenshotByYou => 'Fez uma captura de ecrã da conversa';

  @override
  String screenshotByPeer(String name) {
    return '$name fez uma captura de ecrã da conversa';
  }

  @override
  String get recordingByYou => 'Está a gravar o ecrã';

  @override
  String recordingByPeer(String name) {
    return '$name está a gravar o ecrã';
  }

  @override
  String get screenshotNotice => 'Aviso de captura';

  @override
  String get screenshotNoticeDescription =>
      'Ambas as partes são informadas de capturas e gravações';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get legalSection => 'Informação legal';

  @override
  String get identityTitle => 'Identidade';

  @override
  String get identityVerified => 'Verificado';

  @override
  String get identityBadge => 'Seguro';

  @override
  String get scanSafetyNumber => 'Ler código';

  @override
  String get safetyNumberScanHint =>
      'Aponta a câmara para o número de segurança do teu contacto';

  @override
  String safetyNumberMatches(String name) {
    return 'Os números coincidem — $name está verificado.';
  }

  @override
  String get safetyNumberDiffers => 'Os números não coincidem.';

  @override
  String get safetyNumberDiffersHint =>
      'Alguém pode estar a intercetar esta conversa. Não envies nada confidencial até confirmarem pessoalmente.';

  @override
  String get safetyNumberNotRecognised =>
      'Isto não é um número de segurança. Lê o código que aparece no teu contacto por baixo do número de segurança.';

  @override
  String get verifiedContact => 'verificado';

  @override
  String accountGone(String name) {
    return '$name já não existe';
  }

  @override
  String get accountGoneCannotWrite =>
      'Esta conta já não existe — aqui não se pode escrever.';

  @override
  String get identityKeyConfirmed => 'Chave de segurança confirmada';

  @override
  String get identityNotConfirmed => 'Contacto não confirmado';

  @override
  String get identityConfirmedHint =>
      'A chave de segurança deste contacto foi comparada com o teu dispositivo. Isso confirma a chave, não quem tem o telefone na mão.';

  @override
  String get identityNotConfirmedHint =>
      'As vossas mensagens estão sempre cifradas ponto a ponto. Compara o código QR ou o número de segurança para confirmar também a chave de segurança.';

  @override
  String get identityAlreadyConfirmed => 'Chave de segurança já confirmada';

  @override
  String scanContactQr(String name) {
    return 'Ler o código QR de $name';
  }

  @override
  String get blockKeepsVerification =>
      'O estado de segurança guardado é mantido.';

  @override
  String unblockedVerified(String name) {
    return '$name foi desbloqueado. O contacto continua confirmado.';
  }

  @override
  String unblockedUnverified(String name) {
    return '$name foi desbloqueado. A chave de segurança ainda não foi confirmada.';
  }

  @override
  String unblockedKeyChanged(String name) {
    return '$name foi desbloqueado. A chave de segurança mudou e tem de ser confirmada novamente.';
  }

  @override
  String get tutDCalculator =>
      'Opcional. A calculadora na frente do mensageiro calcula de verdade e não chama atenção.';

  @override
  String get tutTEncrypted => 'Ponto a ponto';

  @override
  String get tutDEncrypted =>
      'Só tu e o teu contacto podem ler. O servidor não vê nada.';

  @override
  String get tutDLanguage => 'Sete idiomas. Mudam a qualquer momento.';

  @override
  String get tutAccessTitle => 'O teu acesso';

  @override
  String get tutAccessIntro =>
      'Quatro coisas protegem o mensageiro. Cada uma é opcional e pode esperar.';

  @override
  String get tutTSecretCode => 'Código secreto';

  @override
  String get tutDSecretCode =>
      'Digite na calculadora e pressione igual. O mensageiro abre. Você pode pular isso.';

  @override
  String get tutTDeleteCode => 'Código de apagar';

  @override
  String get tutDDeleteCode =>
      'Um segundo código. Apaga tudo de imediato, sem perguntar.';

  @override
  String get tutDVault =>
      'Uma palavra-passe extra depois do código. Opcional, mas recomendada.';

  @override
  String get tutDScreenLock =>
      'Face ID em vez de escrever. A app bloqueia sozinha quando a pousas.';

  @override
  String get tutContactsIntro =>
      'Duas formas de adicionar. E uma para teres a certeza.';

  @override
  String get tutDAddById =>
      'Troca o teu ID e insere o. Também funciona à distância.';

  @override
  String get tutTRequest => 'Pedido';

  @override
  String get tutDRequest =>
      'O outro lado tem de aceitar o teu pedido antes de poderem conversar.';

  @override
  String get tutDQr =>
      'Mostra ou lê um código QR para adicionar contactos diretamente.';

  @override
  String get tutDSafetyNumber =>
      'Compara os números de segurança para verificar quem é o teu contacto e a cifra ponto a ponto.';

  @override
  String get tutProtectTitle => 'Proteção';

  @override
  String get tutProtectIntro =>
      'Mais controlo sobre as tuas conversas e contactos.';

  @override
  String get tutDScreenshot =>
      'És sempre avisado quando é feita uma captura ou gravação da conversa.';

  @override
  String get tutDBlock =>
      'Bloqueia contactos para que não te possam contactar, até os desbloqueares.';

  @override
  String get tutDClear =>
      'Apaga o histórico quando quiseres. As mensagens que enviaste desaparecem para sempre nos dois aparelhos.';

  @override
  String get tutDDeleteChat =>
      'Remove a conversa inteira da tua lista. As mensagens que enviaste são apagadas nos dois aparelhos.';

  @override
  String get tutTEmergency => 'Apagamento de emergência';

  @override
  String get tutDEmergency =>
      'Apaga tudo: conta, mensagens e histórico – como se nunca tivesses estado aqui.';

  @override
  String get tutDSettings => 'Idioma, cofre e códigos mudam se aí.';

  @override
  String get tutTAgain => 'Esta introdução';

  @override
  String get tutDAgain =>
      'Está nas definições. Podes lê la de novo quando quiseres.';

  @override
  String get onceOnlyMessage => 'Ver uma vez';

  @override
  String get openOnceMessage => 'Abrir';

  @override
  String get onceOnlyHiddenHint => 'Pode ser aberta uma vez';

  @override
  String get onceOnlySentHint => 'Mensagem de visualização única enviada';

  @override
  String get onceOnlyConfirmTitle => 'Pode ser aberta uma vez';

  @override
  String get onceOnlyConfirmBody =>
      'Esta mensagem só pode ser aberta uma vez. Assim que a fechares, é removida para sempre. Isso também vale se algo te interromper.';

  @override
  String get onceOnlyScreenshotHint =>
      'Uma captura não pode ser impedida. Vais saber dela.';

  @override
  String get onceOnlyConfirmAction => 'Confirmar e abrir';

  @override
  String get tutDOnceOnly =>
      'Envia mensagens que só podem ser abertas e lidas uma vez.';

  @override
  String get aboutSecurityLine =>
      'Cifrado ponto a ponto. As chaves ficam no teu aparelho.';

  @override
  String get securityDetails => 'Detalhes de segurança';

  @override
  String get secIntro =>
      'Como o Krypta protege as tuas mensagens, do aparelho à entrega até ao servidor. Tudo o que se segue reflete como a app está realmente construída.';

  @override
  String get secMessagesTitle => 'Cifra das mensagens';

  @override
  String get secMessagesBody =>
      'Cada mensagem é cifrada no teu aparelho e só volta a ser legível no do teu contacto. A cifra e a autenticação acontecem num só passo, com dados adicionais ligados ao selo: uma mensagem alterada é rejeitada em vez de decifrada.';

  @override
  String get secExchangeTitle => 'Troca de chaves';

  @override
  String get secExchangeBody =>
      'No primeiro contacto os dois aparelhos acordam um segredo comum sem nunca o transmitir. Combinam-se três partes Diffie-Hellman e daí deriva a chave de sessão. O servidor vê apenas chaves públicas.';

  @override
  String get secForwardTitle => 'Forward secrecy';

  @override
  String get secForwardBody =>
      'Para cada mensagem deriva-se uma chave nova e a antiga é descartada. Quem roube uma chave não consegue ler mensagens anteriores nem posteriores. As mensagens perdidas recuperam sem abdicar dessa propriedade.';

  @override
  String get secIdentityTitle => 'Identidade e verificação';

  @override
  String get secIdentityBody =>
      'Cada aparelho tem um par de chaves de identidade. As pré-chaves e os registos de transparência são assinados, para que um servidor não os possa trocar sem se notar. O número de segurança é calculado a partir das duas identidades e é igual nos dois aparelhos.';

  @override
  String get secPasswordTitle => 'Palavras-passe e códigos';

  @override
  String get secPasswordBody =>
      'As palavras-passe e os códigos nunca são guardados, apenas a sua derivação. O método é lento e exigente em memória de propósito, para que as tentativas não se possam fazer em massa.';

  @override
  String get secLocalTitle => 'No aparelho';

  @override
  String get secLocalBody =>
      'As mensagens e as chaves ficam cifradas no armazenamento da app. A chave principal vive no porta-chaves do sistema e só é legível depois do primeiro desbloqueio do aparelho. Onde existe, é ainda envolvida por um chip de segurança.';

  @override
  String get secServerTitle => 'Servidor e entrega';

  @override
  String get secServerBody =>
      'O servidor recebe envios cifrados e encaminha-os. Nunca tem uma chave nem vê conteúdo. Para a entrega serve um identificador efémero do destinatário. Os envios entregues são removidos.';

  @override
  String get secTransportTitle => 'Transporte';

  @override
  String get secTransportBody =>
      'A ligação é cifrada e a app aceita apenas os certificados esperados. Isto aplica-se ao nível do sistema operativo e portanto a todas as ligações da app.';

  @override
  String get secFooter =>
      'Estas indicações descrevem métodos e parâmetros, nunca chaves. Aplicam-se à versão mostrada acima.';

  @override
  String get yesterday => 'Ontem';

  @override
  String get previewYou => 'Você';

  @override
  String get previewLocked => 'Mensagem protegida por senha';

  @override
  String get previewScreenshot => 'Captura de tela';

  @override
  String get previewRecording => 'Gravação de tela';

  @override
  String get previewAccountGone => 'Conta excluída';

  @override
  String get previewRuleChanged => 'Regra de exclusão alterada';

  @override
  String get chatPreview => 'Prévia das mensagens';

  @override
  String get chatPreviewOn => 'A lista de conversas mostra a última mensagem';

  @override
  String get chatPreviewOff => 'A lista de conversas mostra apenas que há algo';

  @override
  String get messageRuleTitle => 'Para esta mensagem';

  @override
  String get messageRuleHint =>
      'Vale apenas para a próxima mensagem. Depois volta a valer o ajuste da conversa.';

  @override
  String get messageRuleDefault => 'Ajuste da conversa';

  @override
  String get messageTimerSection => 'Temporizador para esta mensagem';

  @override
  String messageTimerWith(String timer) {
    return 'Temporizador: $timer';
  }

  @override
  String get burnAfterReadingMessage => 'Apagar após visualizar';

  @override
  String get burnAfterReadingHint =>
      'Lida e ao sair da conversa: some, nos dois aparelhos.';

  @override
  String get calculatorLock => 'Bloqueio com calculadora';

  @override
  String get calculatorLockOn =>
      'A calculadora fica na frente do mensageiro. Digite o código secreto e pressione igual.';

  @override
  String get calculatorLockOff => 'O app abre o mensageiro diretamente.';

  @override
  String get calculatorLockEnabledHint => 'Calculadora configurada';

  @override
  String get calculatorLockDisabledHint => 'Calculadora desativada';

  @override
  String get calculatorLockDisableTitle => 'Desativar a calculadora?';

  @override
  String get calculatorLockDisableBody =>
      'O app abrirá então o mensageiro diretamente. O código secreto e o de exclusão são removidos; você pode configurar a calculadora novamente quando quiser.';

  @override
  String get calculatorLockDisableAction => 'Desativar';

  @override
  String get skipSetup => 'Pular';

  @override
  String get setupOptionalHint =>
      'A calculadora é opcional. Você pode pular e configurá-la depois nos ajustes.';

  @override
  String get lockedHint => 'Desbloqueie para abrir.';

  @override
  String get unlockAction => 'Desbloquear';

  @override
  String get tutDBurnAfterRead =>
      'Lida e ao sair da conversa: some, nos dois aparelhos.';

  @override
  String reportTitle(String name) {
    return 'Denunciar $name?';
  }

  @override
  String get reportAndBlock => 'Denunciar e bloquear';

  @override
  String get reportOnly => 'Apenas denunciar';

  @override
  String get reportExplainContact =>
      'O Krypta não consegue ler as suas conversas. A denúncia segue por e-mail para o suporte, com o ID deste contacto. Analisamos cada denúncia e suspendemos as contas que violam as regras.';

  @override
  String get reportExplainMessage =>
      'O Krypta não consegue ler as suas conversas. A denúncia segue por e-mail para o suporte, com o ID deste contacto e o texto desta mensagem. Analisamos cada denúncia e suspendemos as contas que violam as regras.';

  @override
  String get reportNoMailTitle => 'Nenhuma app de e-mail encontrada';

  @override
  String get reportCopyAddress => 'Copiar endereço';

  @override
  String get reportNoMailBody =>
      'Escreva ao suporte e indique o ID do contacto:';

  @override
  String get reportContact => 'Denunciar contacto';

  @override
  String get reportAction => 'Denunciar';

  @override
  String get reportMailSubject => 'Krypta Chat: denúncia';

  @override
  String get reportMailIntro => 'Descreva brevemente o que aconteceu:';

  @override
  String reportMailReportedId(String id) {
    return 'ID denunciado: $id';
  }

  @override
  String reportMailMyId(String id) {
    return 'O meu ID: $id';
  }

  @override
  String get reportMailMessage => 'Mensagem denunciada:';

  @override
  String get recommendKrypta => 'Recomendar o Krypta';

  @override
  String get rateKrypta => 'Avaliar o Krypta';

  @override
  String get inviteFriends => 'Convidar amigos';

  @override
  String get inviteEmptyHint =>
      'Adicione alguém por código QR ou ID, ou convide amigos para o Krypta.';

  @override
  String get inviteMessage =>
      'Vamos conversar no Krypta: criptografia de ponta a ponta, sem número de telefone. Baixe o app:';

  @override
  String inviteMyId(String id) {
    return 'Meu ID do Krypta: $id';
  }

  @override
  String get inviteGetApp => 'Baixar o Krypta:';
}
