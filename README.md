<p align="center"><img src="assets/orfeu-128.png" width="96" alt="Marca do Orfeu"></p>

<h1 align="center">Orfeu Partitura</h1>

<p align="center">
  Um trecho com som vira partitura, e a partitura vira uma peça no Orfeu.<br>
  A extensão grava a parte escolhida, o SheetSage2 escreve melodia e acordes, e a oficina abre essa peça.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Chrome-Manifest%20V3-4285F4?logo=googlechrome&logoColor=white" alt="Chrome">
  <img src="https://img.shields.io/badge/SheetSage2-transcri%C3%A7%C3%A3o-fb5729" alt="SheetSage2">
  <img src="https://img.shields.io/badge/pe%C3%A7a-peca.json-black" alt="peca.json">
</p>

<p align="center">
  <img src="docs/media/trecho.gif" width="960" alt="O painel marca o início e o fim de um trecho e o botão Gravar acende">
</p>

A página publicada fica em [roanfersa-a11y.github.io/orfeu-partitura](https://roanfersa-a11y.github.io/orfeu-partitura/). O código da extensão fica no repositório do [Orfeu](https://github.com/roanfersa-a11y/orfeu), em [`apps/extensao`](https://github.com/roanfersa-a11y/orfeu/tree/main/apps/extensao). Esta pasta é o site: a página, os cinco demos e a marca.

## Sumário

- [Em uma frase](#em-uma-frase)
- [Do trecho à peça](#do-trecho-à-peça)
- [O que a partitura faz](#o-que-a-partitura-faz)
- [A peça que a extensão grava](#a-peça-que-a-extensão-grava)
- [Instalar](#instalar)
- [Áudio na hora](#áudio-na-hora)
- [Onde está cada parte](#onde-está-cada-parte)
- [Como as imagens deste README foram feitas](#como-as-imagens-deste-readme-foram-feitas)

## Em uma frase

Você escolhe um trecho de um vídeo do YouTube, ou grava o som de qualquer outra aba. O SheetSage2 escreve a melodia e os acordes. A partitura toca junto com o vídeo, imprime, transpõe e baixa MusicXML. Quando o endereço do Orfeu está configurado, a extensão grava essa partitura como `peca.json` e abre `/peca/[id]`.

## Do trecho à peça

```mermaid
flowchart LR
  video[Vídeo ou aba] --> painel[Painel no Chrome]
  painel --> audio[Trecho gravado]
  audio --> sage[SheetSage2]
  sage --> pauta[Partitura]
  pauta --> peca["peca.json"]
  peca --> oficina["/peca/id"]
```

No YouTube, o painel abre ao lado do vídeo. As duas alças marcam o início e o fim, até 10 minutos. **Gravar** faz o vídeo saltar para o início e tocar: a extensão grava esse tempo, deixa anúncios e pausas de fora, e a partitura abre quando o trecho acaba. **Parar e guardar** encerra antes.

Em outra aba (um player, uma página com áudio), o Chrome só deixa a extensão ouvir depois de um clique no ícone daquela aba. O silêncio antes do primeiro som fica de fora. A gravação para no botão ou aos 10 minutos, e só aquela aba entra: o resto do computador fica de fora. Uma página com mídia protegida contra cópia entrega silêncio, e o painel avisa.

<p align="center">
  <img src="docs/media/partitura.gif" width="960" alt="Os compassos acendem e a extensão abre a peça no Orfeu">
</p>

A transcrição corre num Space do Hugging Face. `DEFAULT_SPACE` em `sheetsage.js` começa vazio: preencha com `dono/nome` do seu Space antes de transcrever. Entrar com o Hugging Face usa a cota ZeroGPU da sua conta. Sem essa entrada, a cota anônima do Space acaba depois de poucos trechos. O endereço OAuth é `/oauth/partitura` no app web do Orfeu.

## O que a partitura faz

A página da captura grava a partitura em A4 com o Verovio. O título e o artista vão no cabeçalho.

| Na partitura | O que acontece |
| --- | --- |
| Piano | Melodia na mão direita e os acordes do SheetSage2 na esquerda. O baixo fica na oitava 2, o acorde acima, a partir da oitava 3, sustentado até a troca e reatacado em cada barra de compasso. |
| Lead sheet | Só o que o SheetSage2 ouviu: a melodia numa pauta, com o símbolo do acorde. A clave acompanha a tessitura. |
| Letras | Dó, Fá♯, Si♭… embaixo de cada nota, acendendo conforme tocam. |
| Tom | A partitura inteira sobe ou desce até seis semitons. |
| Com o vídeo | A partitura acompanha o vídeo, as notas que soam acendem, e dá para ouvir o piano, a música, ou os dois. Em captura de outra aba, só o playback da própria partitura. |
| PDF e MusicXML | Imprimir, ou abrir no MuseScore, no Sibelius ou no Dorico. |

Cada captura fica na lista **Capturas** do painel, com o áudio e a partitura. Apagar uma captura, ou várias, acontece ali.

## A peça que a extensão grava

Quando a partitura fica pronta uma vez, `peca.js` monta um `peca.json` versão 1. O id tem oito caracteres hexadecimais. A fórmula vai em 4/4 e o andamento sai do tempo que o SheetSage2 mediu, ou 96 se esse tempo não vier. Cada compasso guarda a tonalidade, o primeiro acorde e a melodia da primeira pauta, nota a nota, com grau e duração.

A tomada se chama "Trecho gravado", cobre a partitura inteira, entra com ganho 0 dB e origem `importacao`. O áudio da tomada fica vazio: a oficina recebe a partitura e a mixagem, e o arquivo de som continua na captura da extensão.

```json
{
  "versao": 1,
  "id": "a1b2c3d4",
  "titulo": "Título do vídeo",
  "partitura": { "formula": "4/4", "andamento": 96, "compassos": [] },
  "tomadas": [
    {
      "id": "tomada-a1b2c3d4",
      "origem": "importacao",
      "titulo": "Trecho gravado",
      "inicioCompasso": 1,
      "fimCompasso": 4,
      "ganhoDb": 0,
      "mudo": false,
      "audio": null
    }
  ],
  "mix": { "ordem": ["tomada-a1b2c3d4"] }
}
```

`APP` em `hf-auth.js` é o endereço do app web. Vazio, a partitura permanece na extensão. Preenchido, a extensão envia a peça para `POST /api/pecas` e abre `/peca/[id]` numa aba nova. O cliente OAuth usa esse mesmo endereço em `/oauth/partitura`.

## Instalar

A extensão ainda está fora da Chrome Web Store. O Chrome carrega a pasta, a partir da versão 116, no computador. O zip sai da release `extension-latest` do repositório Orfeu, com o nome `orfeu-partitura.zip`, quando o workflow da extensão roda em `main`.

1. Baixe [`orfeu-partitura.zip`](https://github.com/roanfersa-a11y/orfeu/releases/download/extension-latest/orfeu-partitura.zip) e descompacte num lugar fixo, por exemplo Documentos. Quem tem o clone do Orfeu pode carregar a pasta `apps/extensao` direto.
2. Abra `chrome://extensions` e ligue o **Modo do desenvolvedor**.
3. Clique em **Carregar sem compactação** e escolha a pasta que contém o `manifest.json`.
4. Clique no ícone de quebra-cabeça e fixe **Orfeu Partitura**.
5. Abra um vídeo, clique no ícone e entre com o Hugging Face.

Para atualizar, substitua os arquivos da mesma pasta e aperte recarregar no cartão da extensão. As capturas continuam se a pasta ficar no mesmo lugar.

O painel da extensão está em inglês: Record, Start, End, Captures. A página deste repositório explica os mesmos passos em português.

## Áudio na hora

Sem o helper, a extensão grava o trecho em tempo real, em qualquer sistema: o trecho leva o tempo que dura. No Windows, o helper em [`apps/extensao/native`](https://github.com/roanfersa-a11y/orfeu/tree/main/apps/extensao/native) busca o trecho com yt-dlp e corta com ffmpeg. Ele pede Python, ffmpeg e `pip install -U yt-dlp`. O helper fica de fora do zip publicado.

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -ExtensionId SEU_ID
```

O ID são as 32 letras no cartão da extensão. Depois de recarregar, **Get audio now** aparece ao lado de Record. `uninstall.ps1` tira o helper. O programa roda no seu PC e só vale para músicas que você tem direito de usar.

## Onde está cada parte

| Parte | Lugar |
| --- | --- |
| Esta página | [`index.html`](index.html), publicada pelo GitHub Pages em `main` |
| Demos | [`videos/`](videos/) — cinco passagens no Chrome, com som |
| Extensão | [`apps/extensao`](https://github.com/roanfersa-a11y/orfeu/tree/main/apps/extensao) no repositório Orfeu |
| Peça | [`apps/extensao/peca.js`](https://github.com/roanfersa-a11y/orfeu/blob/main/apps/extensao/peca.js) |
| Transcrição | [`apps/extensao/sheetsage.js`](https://github.com/roanfersa-a11y/orfeu/blob/main/apps/extensao/sheetsage.js) |
| Conta | [`apps/extensao/hf-auth.js`](https://github.com/roanfersa-a11y/orfeu/blob/main/apps/extensao/hf-auth.js) |
| Privacidade | [`apps/extensao/PRIVACY.md`](https://github.com/roanfersa-a11y/orfeu/blob/main/apps/extensao/PRIVACY.md) |
| Zip | release [`extension-latest`](https://github.com/roanfersa-a11y/orfeu/releases/tag/extension-latest) |

O SheetSage2 escreve a transcrição e segue com a licença de quem publicou os pesos. O código do Orfeu ainda não tem um arquivo de licença. A extensão não está na Chrome Web Store.

Os vídeos desta página são demonstrações de músicas dos seus artistas. Os direitos da música e das imagens continuam com quem as fez. A página avisa que não tem ligação com o YouTube nem com o Google.

## Como as imagens deste README foram feitas

Os dois GIFs são desenhos quadro a quadro, com as cores da página (`#101010`, `#f5f4f2`, `#fb5729`) e as palavras desta explicação. Nenhum quadro é uma captura de tela, uma conta, um vídeo real ou um áudio de alguém. As passagens reais ficam nos vídeos da [página](https://roanfersa-a11y.github.io/orfeu-partitura/).

Para refazer:

```sh
swiftc -O docs/render-gifs.swift -o /tmp/partitura-gifs
/tmp/partitura-gifs docs/media
```

O script precisa do `ffmpeg` no PATH. Ele grava `docs/media/trecho.gif` e `docs/media/partitura.gif` e apaga os quadros intermediários.
