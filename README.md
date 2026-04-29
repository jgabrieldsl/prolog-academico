# 🎓 Sistema Acadêmico em Prolog

Repositório destinado ao desenvolvimento do **1º Trabalho de 2026** da disciplina de *Tópicos em Tecnologia e Programação*. O projeto consiste em um sistema de gerenciamento acadêmico implementado em Prolog, permitindo consultas sobre currículos, aprovações, pendências e progresso de alunos.

---

## 🚀 Como Executar

O sistema pode ser executado localmente ou de forma online:

### Online (Recomendado)

1. Acesse o [SWISH SWI-Prolog](https://swish.swi-prolog.org/).
2. Copie todo o conteúdo do arquivo `main.pl` e cole na área de edição do SWISH.
3. Clique no botão **"Run!"** (ou utilize `Ctrl+Enter`).
4. Realize as consultas no painel lateral direito.

---

## 🛠️ Funcionalidades Principais

O sistema oferece os seguintes predicados para consulta:

| Predicado       | Descrição                                                                  | Exemplo de Uso            |
| :-------------- | :------------------------------------------------------------------------- | :------------------------ |
| `aprovado_em/2` | Verifica se um aluno foi aprovado em uma matéria específica.               | `aprovado_em(12909, 1).`  |
| `concluiu/2`    | Verifica se o aluno completou todas as matérias obrigatórias de um curso.  | `concluiu(12909, 1).`     |
| `falta/3`       | Lista os nomes das matérias que restam para a conclusão do curso.          | `falta(12909, 1, Lista).` |
| `extra/3`       | Identifica matérias cursadas que não pertencem ao currículo base do curso. | `extra(12808, 1, Lista).` |
| `jafoi/3`       | Calcula o percentual de conclusão do curso (0.0% a 100.0%).                | `jafoi(1, 12909, P).`     |

---

## 👨‍💻 Divisão de Tarefas

### João Gabriel

* Implementação dos predicados:

  * `1`
  * `2`
  * `toda_aprovadas`
* Desenvolvimento de:

  * `concluiu/2`
  * `falta/3`
  * `jafoi/3`
* Escrita do relatório e documentação
* Testes gerais e validações finais

### Pedro Daou

* Implementação dos predicados:

  * `3`
  * `4`
  * `aprovado_em/2`
* Estruturação do acesso ao histórico 
* Desenvolvimento de:

  * `extra/3`
* Correções importantes:

  * Ajuste de RA incorreto no enunciado
  * Prevenção de divisão por zero no `jafoi/3`
* Revisão geral do código e testes
* Escrita do relatório e documentação


### Contribuições em conjunto

* Modelagem do banco de conhecimento (fatos)
* Testes completos do sistema
* Correções gerais (mini-tasks, ajustes de lógica e bugs)
* Documentação e comentários no código

---

## 👥 Autores

* **João Gabriel** (@jgabrieldsl)
* **Pedro Daou** (@pedrodaou)

---

## 🏫 Instituição

* **PUC-Campinas**
* **Faculdade de Engenharia de Software**
* **Professor:** André Carvalho

---