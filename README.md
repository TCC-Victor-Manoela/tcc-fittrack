# tcc_template

Template para trabalhos de conclusão de curso (TCC) em LaTeX. Repositório original: [https://github.com/fga-unb/template-latex-tcc](https://github.com/fga-unb/template-latex-tcc).

## Pré-requisitos

- Docker: O projeto utiliza Docker e Docker Compose para garantir um ambiente consistente de compilação LaTeX.

## Instalação

1. Clone o repositório

## Como Usar

### Editando o Conteúdo

O conteúdo do TCC é editado através do arquivo `latex/tcc.tex`. Este arquivo importa os arquivos do diretório `latex/editaveis/` que contêm as diferentes seções do documento como introdução, metodologia, resultados, etc.

Para editar o conteúdo, modifique os arquivos .tex correspondentes que estão localizados no diretório `/latex/editaveis/`.


### Gerando o PDF

Para gerar o PDF do seu TCC:

```bash
make pdf
```

O arquivo `TCC_PDF.pdf` será gerado na raiz do projeto.

### Limpando arquivos temporários

```bash
make clean
```

## Configuração do VSCode

Recomendamos as seguintes extensões para melhor experiência de desenvolvimento:

1. **Spell Checker PT-BR:**
   - Instale a extensão "Code Spell Checker"
   - Instale a extensão "Brazilian Portuguese - Code Spell Checker"
   - Nas configurações do VSCode, adicione:
   ```json
   "cSpell.language": "en,pt,pt-BR"
   ```

2. **Run on Save:**
   - Instale a extensão "Run on Save"
   - Configure para executar `make pdf` ao salvar arquivos .tex:
   ```json
   "emeraldwalk.runonsave": {
     "commands": [
       {
         "match": "\\.tex$",
         "cmd": "cd ${workspaceFolder} && make pdf"
       }
     ]
   }
   ```

3. **Visualizador de PDF:**
   - Instale a extensão "PDF Viewer" para visualizar o PDF gerado diretamente no VSCode
   - Ou use seu visualizador de PDF preferido que suporte auto-reload, assim você pode ver as mudanças em tempo real sem atualizar manualmente o PDF

## Importante: Imagens

- O template aceita imagens nos formatos PNG, JPG, JPEG, PDF e EPS.
- Coloque as imagens em `latex/figuras/` e versione os arquivos normalmente no Git.
- Sempre que possível, omita a extensão ao incluir uma imagem. Por exemplo:
  ```latex
  \includegraphics{figuras/minha-figura}
  ```
  Assim, o LaTeX seleciona automaticamente uma extensão suportada.
- A compilação usa `pdflatex`. Imagens EPS existentes continuam compatíveis e são convertidas automaticamente durante a compilação; os PDFs intermediários dessa conversão não devem ser versionados.

### Sobre o Controle de Versão das Imagens

As imagens usadas pelo TCC são versionadas diretamente em `latex/figuras/`. O projeto não depende de arquivo ZIP nem de hook que altere commits automaticamente.
