# Orfeu Partitura

Página da extensão do [Orfeu](https://github.com/roanfersa-a11y/orfeu) que transforma um trecho de um vídeo em partitura de piano.

A extensão grava a parte escolhida, o SheetSage2 escreve melodia e acordes, e a partitura toca junto com o vídeo. Dá para ler, imprimir, transpor e baixar PDF ou MusicXML. O código e a política de privacidade ficam em [`outputs/youtube-to-score-extension`](https://github.com/roanfersa-a11y/orfeu/tree/main/outputs/youtube-to-score-extension).

Esta pasta é só o site: a página, os cinco demos e a marca. O zip da extensão sai da release `extension-latest` do repositório Orfeu, com o nome `orfeu-youtube-to-score.zip`, quando esse repositório é publicado.

## Instalar

A extensão ainda não está na Chrome Web Store. O Chrome carrega a pasta:

1. Baixe [`orfeu-youtube-to-score.zip`](https://github.com/roanfersa-a11y/orfeu/releases/download/extension-latest/orfeu-youtube-to-score.zip) e descompacte num lugar que possa ficar, por exemplo Documentos.
2. Abra `chrome://extensions` e ligue o **Modo do desenvolvedor**.
3. Clique em **Carregar sem compactação** e escolha a pasta descompactada.
4. Fixe **YouTube to Score**, abra um vídeo e clique no ícone. Entre com o Hugging Face. A transcrição usa a cota ZeroGPU dessa conta.

Para atualizar, substitua os arquivos da pasta e aperte o recarregar no cartão da extensão.

### Áudio na hora (Windows, opcional)

Sem o helper, a extensão grava o trecho em tempo real, em qualquer sistema. No Windows, o helper em [`native`](https://github.com/roanfersa-a11y/orfeu/tree/main/outputs/youtube-to-score-extension/native) busca o trecho com yt-dlp. Ele pede Python, ffmpeg e `pip install -U yt-dlp`. Depois:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -ExtensionId SEU_ID
```

O ID é o código de 32 letras no cartão da extensão.

## Publicar esta página

Com o repositório público e o GitHub Pages ligado na branch `main`, a página fica em `https://roanfersa-a11y.github.io/orfeu-partitura/`.

Os vídeos são demonstrações. Os direitos das músicas e das imagens continuam com quem as fez.
