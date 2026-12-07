# 📘 DiogOffice

<p align="center"><img src="icon-512.png" alt="Ícone do DiogOffice" width="120"></p>

![Licença: MIT](https://img.shields.io/badge/Licen%C3%A7a-MIT-22c55e)
![Feito com HTML, CSS e JavaScript puro](https://img.shields.io/badge/HTML%2FCSS%2FJS-puro-0f766e)
![Sem instala%C3%A7%C3%A3o](https://img.shields.io/badge/sem-instala%C3%A7%C3%A3o-navegador-blue)

**Sua suíte de escritório gratuita, estilo LibreOffice, direto no navegador.**

Textos, planilhas e apresentações — sem pagar, sem instalar, sem cadastro.
É só abrir e usar. Feito para todo mundo compartilhar, usar, aprender e melhorar.

🌐 **Usar online (GitHub Pages):** https://Diogoprogramador.github.io/diogoffice/
🌐 **Em árabe (العربية):** https://Diogoprogramador.github.io/diogoffice/?lang=ar

## ✨ O que tem dentro

Tela inicial (Start Center) igual à do LibreOffice, com 3 módulos:

### 📘 DiogOffice Writer — textos
- Página A4 com régua, escolha de fonte/tamanho e estilos Título 1/2/3
- Negrito, itálico, sublinhado, tachado, alinhamentos e listas
- Cor do texto e do fundo, inserir tabela, imagem e link
- Contador de palavras/caracteres e zoom
- Exporta `.html` e `.txt` · PDF pelo botão Imprimir

### 📊 DiogOffice Calc — planilhas
- Barra de fórmulas (`fx`), navegação por setas, Enter edita, Del limpa
- Fórmulas em português: `=SOMA(B2:B4)`, `=MÉDIA(...)`, `=MÁX(...)`, `=MÍN(...)`
- Contas como `=B2/$B$5` e `=A1*2` (o `$` funciona como endereço fixo)
- Botão `%`, negrito e cor de fundo por célula — ou pelo intervalo selecionado
- **Arrastar o mouse seleciona um intervalo** (a barra de status mostra soma, média e contagem)
- **Arrastar o quadradinho laranja** no canto da seleção **preenche para baixo/direita**, ajustando as referências das fórmulas (ex.: `=B2*2` → `=B3*2`)
- `Ctrl+C` / `Ctrl+X` / `Ctrl+V` copiar, recortar e colar intervalos · `Shift`+setas seleciona · `Delete` limpa a seleção · botões **A→Z / Z→A** ordenam o intervalo
- **Mesclar/desmesclar células**, inserir linha acima e coluna à esquerda, excluir linhas/colunas selecionadas, **congelar linha superior**, **filtro automático** por coluna e **arrastar a borda do cabeçalho para mudar a largura** da coluna
- **Gráficos completos** (selecione os dados e toque em 📊 Gráfico): colunas e barras — agrupadas, empilhadas e 100% empilhadas —, **colunas/barras/linhas/pizza 3D**, linhas, área, pizza, rosca, dispersão (XY) e radar, com mostrar valores, **linhas de grade (valores)**, **linha de tendência**, eixos, títulos do gráfico e dos eixos, e legenda em cima/embaixo
- Importa `.csv` e planilhas **`.xlsx`** do Excel/LibreOffice (primeira planilha, com valores, textos e fórmulas simples) e exporta `.csv`
- **Nova planilha em branco** por padrão (cartão Calc, **Novo** ou Arquivo → Nova planilha em branco); a planilha de exemplo dos alunos fica em Arquivo → Nova planilha de exemplo

### ▶️ DiogOffice Impress — apresentações
- Slides com título e conteúdo, com miniaturas na lateral
- Novo, duplicar e excluir slide · layout e cor de fundo
- Modo **Apresentar** em tela cheia (`F5`, setas ← →, `Esc` encerra)
- Imprimir/exportar PDF, um slide por página

## 🚀 Como usar

### 📱 No celular
Abra https://Diogoprogramador.github.io/diogoffice/ no Chrome (Android) ou Safari (iPhone).
Nem precisa instalar nada para usar pelo link — e, se quiser o ícone na tela
inicial como app de verdade, veja **Instalar como app** abaixo.

### 💻 No desktop (computador)
- **Online:** abra o mesmo link no Chrome, Edge ou Firefox.
- **Como programa instalado:** no Chrome/Edge é só tocar em **📲 Instalar app grátis**
  dentro do DiogOffice — ele ganha ícone próprio e abre em tela cheia.
- **Sem internet (Windows):** baixe o ZIP da [Release mais recente](https://github.com/Diogoprogramador/diogoffice/releases),
  extraia e dê dois cliques em **`DiogOffice.bat`** — ou rode o `instalar-windows.ps1`
  no PowerShell para criar os ícones (veja a seção de instalação abaixo).
- **Sem internet (Linux):** extraia o ZIP e rode `./instalar-desktop.sh`.
- **Sem internet (qualquer sistema):** botão verde **Code → Download ZIP** no GitHub,
  extraia e abra o `index.html` no navegador.
- Ou rode um servidor local:

```bash
git clone https://github.com/Diogoprogramador/diogoffice.git
cd diogoffice
python3 -m http.server 8000
# depois abra http://localhost:8000
```

Não precisa instalar ferramenta nenhuma: o programa é o `index.html`
(HTML/CSS/JavaScript puro) mais o manifesto, o ícone e o service worker do PWA.

## 📲 Instalar como app (grátis, via GitHub Pages)

O DiogOffice é um **PWA**: dá para instalar no celular e no computador
**de graça**, direto do site hospedado no GitHub Pages — sem Play Store,
sem taxa nenhuma.

1. Abra https://Diogoprogramador.github.io/diogoffice/ no Chrome (celular Android ou PC)
2. Toque em **📲 Instalar app grátis** (ou no ícone de instalar da barra do navegador)
3. Pronto: o ícone do **D** fica na tela inicial do celular e, no Windows, no
   menu Iniciar/área de trabalho — abrindo em tela cheia, como um app de verdade

No iPhone (Safari): Compartilhar → **Adicionar à Tela de Início**.

Depois da primeira abertura, o app funciona **também offline**
(o `service-worker.js` guarda os arquivos no aparelho). Para publicar uma
nova versão, basta dar push no GitHub — as páginas usam rede primeiro e
atualizam sozinhas na próxima abertura online.

### 🐧 Linux: instalar no PC para usar offline
Baixe o ZIP da Release (ou clone o repo), entre na pasta e rode:

```bash
./instalar-desktop.sh
```

Isso copia o programa para `~/DiogOffice`, cria o ícone **DiogOffice** na
Área de Trabalho e no menu de aplicativos e abre o app numa janela própria
(Brave/Chrome/Chromium) servida por um servidor **local** — funciona **sem
internet**. No Windows/macOS, use o botão **Instalar app grátis** pelo Chrome
(veja acima) ou abra direto o `index.html`.

### 🪟 Windows: usar como programa no PC
Baixe o ZIP da [Release mais recente](https://github.com/Diogoprogramador/diogoffice/releases) e extraia:

- **Simples:** dois cliques em **`DiogOffice.bat`**. Se tiver Python instalado, ele sobe
  um servidor local (porta 8765) e abre o DiogOffice como app no Chrome/Edge; sem Python,
  abre o `index.html` direto no navegador padrão.
- **Completo (ícones no Desktop e no Menu Iniciar):** abra o PowerShell nesta pasta e rode:

```powershell
powershell -ExecutionPolicy Bypass -File .\instalar-windows.ps1
```

Isso copia o programa para `%LOCALAPPDATA%\DiogOffice` e cria o atalho **DiogOffice**
na Área de Trabalho e no Menu Iniciar. Funciona offline depois de instalado.

## 🌍 Idiomas — Português ⇄ العربية

O padrão é **Português (Brasil)**. No topo da tela inicial e de cada editor
(Writer, Calc e Impress) há um seletor **🇧🇷 Português / العربية**:

- A interface inteira traduz (menus, ferramentas, ajuda, mensagens) e sua
  escolha fica **salva no navegador** para a próxima visita.
- Em árabe, o layout vira **RTL** (da direita para a esquerda), como o idioma pede.
- Link direto em árabe: adicione `?lang=ar` ao endereço
  (ex.: `https://Diogoprogramador.github.io/diogoffice/?lang=ar`).
- Documentos novos já nascem no idioma escolhido. Os seus arquivos salvos
  continuam como você escreveu.
- No Calc, a grade continua da esquerda para a direita (colunas A, B, C…,
  igual às planilhas árabes), e as fórmulas também aceitam nomes em árabe:
  `=مجموع(B2:B4)` · `=متوسط(...)` · `=أكبر(...)` · `=أصغر(...)`

## ⌨️ Atalhos

| Atalho | Ação |
|---|---|
| `Ctrl+S` | Salvar o documento |
| `Ctrl+P` | Imprimir / salvar em PDF |
| `Ctrl+N` | Novo documento do módulo atual |
| `Ctrl+B` / `Ctrl+I` / `Ctrl+U` | Negrito / Itálico / Sublinhado (Writer) |
| `Enter` / `Tab` / `Del` | Editar / próxima célula / limpar (Calc) |
| `F5` · `←` `→` · `Esc` | Apresentar · trocar slide · encerrar (Impress) |

## 💾 Onde os documentos ficam?

Salvar (`Ctrl+S`) guarda o documento **no seu navegador** (`localStorage`) —
ele aparece depois em **Documentos recentes** na tela inicial.

A versão oficial só é salva quando você manda: você escolhe. Se tentar sair, abrir outro documento ou
criar um novo com alterações não salvas, o DiogOffice pergunta
**Salvar / Não salvar / Cancelar** — e pelo menu **Arquivo → Descartar alterações**
você volta para a última versão salva. Como segurança, alterações da planilha
também ficam num **rascunho automático**: se fechar sem apertar Salvar, ao
reabrir aparece “Rascunho restaurado ✓” com o que você tinha digitado (aí é só
apertar Salvar); escolher **Não salvar/Descartar** apaga o rascunho. O gráfico criado na planilha é salvo
junto com ela e reaparece ao reabrir; também pode exportá-lo como imagem
(**Salvar gráfico (PNG)** ou **(SVG)** nos controles do gráfico).

Para guardar uma cópia ou compartilhar, exporte o arquivo:
Writer `.html`/`.txt`, Calc `.csv`, Impress `.json`, e PDF pela impressão.

## 🧮 Exemplo de fórmulas do Calc

```text
=SOMA(B2:B4)      → soma um intervalo
=MÉDIA(B2:B4)     → média
=MÁX(B2:B4)       → maior valor
=MÍN(B2:B4)       → menor valor
=B2/$B$5          → porcentagem do total (formatar com o botão %)
=مجموع(B2:B4)      → o mesmo que SOMA, em árabe
=متوسط(B2:B4)     → o mesmo que MÉDIA, em árabe
```

## 🗂️ Estrutura do projeto

```text
diogoffice/
├── index.html            ← o app completo (Writer + Calc + Impress)
├── manifest.webmanifest  ← nome/ícone do app instalável (PWA)
├── service-worker.js     ← cache para funcionar offline
├── icon-512.png          ← ícone do app (192 e 180 também)
├── diogoffice-desktop.sh ← abre o app desktop Linux (servidor local + modo app)
├── instalar-desktop.sh   ← instala no PC Linux (~/DiogOffice + ícone)
├── DiogOffice.bat        ← abre o app desktop Windows (dois cliques)
├── instalar-windows.ps1  ← instala no Windows (ícones Desktop/Menu Iniciar)
├── DiogOffice.ico        ← ícone do Windows
├── LICENSE               ← licença MIT (grátis para todos)
├── README.md             ← este arquivo
└── .gitignore
```

## 🤝 Como contribuir

1. Faça um **fork** deste repositório
2. Crie uma branch: `git checkout -b minha-melhoria`
3. Faça suas alterações e teste no navegador
4. Commit e push: `git push origin minha-melhoria`
5. Abra um **Pull Request** contando o que mudou

Encontrou um bug ou tem uma ideia? Abra uma **Issue** 😊

## 🗺️ Roteiro (próximas ideias)

- [x] Importar planilhas `.xlsx` e `.csv`
- [x] Gráficos no Calc (colunas, barras, linhas, área, pizza, rosca, dispersão, radar e versões 3D)
- [x] Instalar como app (PWA) com ícone no celular e no desktop, de graça pelo GitHub Pages
- [ ] Salvar nos formatos `.xlsx`/`.docx`/`.odt`/`.pptx` e importar `.docx`/`.odt`/`.pptx`
- [ ] Recursos avançados do Calc (tabelas dinâmicas/pivot, gráficos exóticos como bolhas/superfície, macros)
- [ ] Temas de slides prontos no Impress
- [x] App desktop Linux instalável pelo script `instalar-desktop.sh` (offline)
- [x] App desktop Windows pelos scripts `DiogOffice.bat` / `instalar-windows.ps1` (offline)
- [ ] Instaladores nativos `.exe`/`.apk` (assinados) — hoje dá para instalar como PWA pelo Chrome

## 📄 Licença — grátis para todo mundo

Este projeto está sob a **Licença MIT**: qualquer pessoa pode usar, copiar,
modificar, publicar e compartilhar — inclusive em projetos comerciais —
mantendo só o aviso de copyright e esta licença. Veja o arquivo [LICENSE](LICENSE).

Feito com 💚 por **Diogo** — para todo mundo usar de graça.
