# 🎓 Sistema Acadêmico em Prolog

Repositório destinado ao desenvolvimento do **1º Trabalho de 2026** da disciplina de *Tópicos em Tecnologia e Programação*. O projeto consiste em um sistema de gerenciamento acadêmico implementado em Prolog, permitindo consultas sobre currículos, aprovações, pendências e progresso de alunos.

---

## 🚀 Como Executar

Para rodar o projeto localmente, você precisará do interpretador **SWI-Prolog** instalado.

1.  Abra o terminal na pasta do projeto.
2.  Inicie o interpretador carregando o arquivo principal:
    ```bash
    swipl -s main.pl
    ```
3.  Realize as consultas desejadas no prompt do Prolog (ex: `concluiu(12909, 1).`).

---

## 🛠️ Funcionalidades Principais

O sistema oferece os seguintes predicados para consulta:

| Predicado | Descrição | Exemplo de Uso |
| :--- | :--- | :--- |
| `aprovado_em/2` | Verifica se um aluno foi aprovado em uma matéria específica. | `aprovado_em(12909, 1).` |
| `concluiu/2` | Verifica se o aluno completou todas as matérias obrigatórias de um curso. | `concluiu(12909, 1).` |
| `falta/3` | Lista os nomes das matérias que restam para a conclusão do curso. | `falta(12909, 1, Lista).` |
| `extra/3` | Identifica matérias cursadas que não pertencem ao currículo base do curso. | `extra(12808, 1, Lista).` |
| `jafoi/3` | Calcula o percentual de conclusão do curso (0.0% a 100.0%). | `jafoi(1, 12909, P).` |

---

## 👥 Autores

*   **João Gabriel** (@jgabrieldsl)
*   **Pedro Daou** (@pedrodaou)

---

## 🏫 Instituição

*   **PUC-Campinas**
*   **Faculdade de Engenharia de Software**
*   **Professor:** André Carvalho