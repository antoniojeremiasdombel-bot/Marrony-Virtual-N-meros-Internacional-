# Marrony Virtual — reconstrução v1.1 preparada para compilação Android

Este é o projeto Flutter reconstruído a partir do que ficou registado na conversa. Não é uma cópia byte-a-byte do ZIP antigo.

## O que já está incluído
- Código Flutter do ecrã inicial e catálogo demonstrativo de países.
- Estrutura Android nativa (Gradle, Manifest, Activity e temas).
- Identificador Android: `com.marrony.virtual`.
- Taxa de serviço de 250 Kz, apresentada como aplicável apenas após compra confirmada.
- Contacto de suporte WhatsApp: +244 946 717 354.
- Configuração `codemagic.yaml` para compilar APK numa máquina de build na nuvem.

## Limitações funcionais importantes
- Esta versão é uma demonstração visual; não tem autenticação, base de dados, painel administrativo, pagamentos ou fornecedor de números ligado.
- Os países e indicativos são uma lista demonstrativa, não inventário disponível.
- Não cobra dinheiro nem vende/ativa números reais.

## Compilar sem instalar Flutter no telemóvel
1. Crie uma conta em https://codemagic.io/ usando um método de login disponível.
2. Para compilar pela nuvem, o projeto precisa estar num repositório Git suportado pelo Codemagic. Se não quiser usar GitHub, verifique na sua conta se existe integração com GitLab ou Bitbucket.
3. Envie esta pasta para esse repositório, mantendo o ficheiro `codemagic.yaml` na raiz.
4. No Codemagic, adicione o projeto, escolha o workflow `marrony-virtual-android` e inicie a compilação.
5. Quando terminar com sucesso, descarregue o artefacto `app-release.apk` e instale no Android.

## Compilação local (computador com Flutter e Android SDK)
```bash
flutter pub get
flutter build apk --release
```
O APK será criado em `build/app/outputs/flutter-apk/app-release.apk`.
