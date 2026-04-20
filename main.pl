% ============================================================
%   SISTEMA ACADÊMICO EM PROLOG
%   Tópicos em Tecnologia e Programação – 1º Trabalho 2026
%   Prof. André Carvalho – PUC-Campinas / FAS Eng. Software
% ============================================================

% ============================================================
% BANCO DE CONHECIMENTO – FATOS
% ============================================================

% curso(CodigoCurso, NomeCurso)
curso(1, informatica).
curso(2, eletro_eletronica).

% materia(CodigoMateria, NomeMateria, AulasPorSemana)
materia(1, tecnicas_de_programacao, 8).
materia(2, programacao_orientada_a_objetos, 5).
materia(3, estruturas_de_dados, 4).
materia(4, topicos_em_metodologias_de_programacao, 3).
materia(5, circuitos_eletricos, 4).
materia(6, eletronica_digital, 5).
materia(7, arquitetura_computadores, 6).
materia(8, microcontroladores, 4).

% curriculo(CodigoCurso, [ListaCodigosMaterias])
curriculo(1, [1,2,3,4]).
curriculo(2, [5,6,7,8]).

% aluno(RA, NomeAluno)
aluno(12808, jose).
aluno(12080, marcos).
aluno(12909, joao).
aluno(12090, ana).

% cursa(RA, CodigoCurso)
cursa(12909, 1).
cursa(12080, 2).
cursa(12090, 2).
cursa(12808, 1).

% historico(RA, [item(CodigoMateria, Semestre, Ano, Nota, Frequencia)])
% Cada item representa uma tentativa de cursar a matéria.
% Um aluno pode ter vários itens para a mesma matéria (reprovação e nova tentativa).
historico(12808, [item(1,1,2012,3.0,0.77),
                  item(1,2,2013,6.5,0.90),
                  item(5,1,2014,8.0,0.80)]).

historico(12909, [item(1,1,2012,7.0,0.80),
                  item(2,2,2013,8.5,0.80),
                  item(3,1,2014,5.0,0.75)]).

historico(12080, [item(5,1,2012,6.0,0.70),
                  item(5,2,2013,7.5,0.90),
                  item(6,1,2014,5.0,0.90)]).

historico(12090, [item(7,1,2012,6.0,0.75),
                  item(8,2,2014,8.0,0.89)]).



