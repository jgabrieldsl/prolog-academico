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



% ============================================================
% PREDICADOS AUXILIARES
% ============================================================

% aprovado_em(+RA, +CM)
% Verdadeiro se o aluno RA obteve aprovação na matéria CM em
% ALGUMA tentativa do seu histórico.
% Critérios: Nota >= 5.0  E  Frequência >= 0.75
aprovado_em(RA, CM) :-
    historico(RA, Hist),
    member(item(CM, _, _, Nota, Freq), Hist),
    Nota >= 5.0,
    Freq >= 0.75.

% todas_aprovadas(+RA, +ListaMaterias)
% Verdadeiro se o aluno RA está aprovado em TODAS as matérias da lista.
todas_aprovadas(_, []).
todas_aprovadas(RA, [CM|Resto]) :-
    aprovado_em(RA, CM),
    todas_aprovadas(RA, Resto).

% cursou_materia(+RA, +CM)
% Verdadeiro se o aluno RA cursou a matéria CM (independente de aprovação).
cursou_materia(RA, CM) :-
    historico(RA, Hist),
    member(item(CM, _, _, _, _), Hist).

% ============================================================
% 1. concluiu(+RA, +CC)
%
%    Verdadeiro se o aluno RA concluiu (está aprovado em todas
%    as matérias obrigatórias) o curso CC.
%
%    Exemplo de execução:
%        ?- concluiu(12909,1).
%        false.
% ============================================================
concluiu(RA, CC) :-
    curriculo(CC, Materias),
    todas_aprovadas(RA, Materias).

% ============================================================
% 2. falta(+RA, +CC, -OQUE)
%
%    Unifica OQUE com a lista dos NOMES das matérias que ainda
%    faltam para o aluno RA concluir o curso CC.
%
%    Exemplo de execução:
%        ?- falta(12909,1,OQUE).
%        OQUE = [topicos_em_metodologias_de_programacao].
% ============================================================
falta(RA, CC, OQUE) :-
    curriculo(CC, Materias),
    findall(NM,
            ( member(CM, Materias),
              \+ aprovado_em(RA, CM),
              materia(CM, NM, _) ),
            OQUE).

% Teste: ?- falta(12909, 1, OQUE).

% ============================================================
% 3. extra(+RA, +CC, -QUAIS)
%
%    Unifica QUAIS com a lista dos NOMES das matérias extra-
%    curriculares nas quais o aluno RA foi aprovado, levando
%    em conta o currículo do curso CC.
%
%    Exemplo de execução:
%        ?- extra(12808,1,QUAIS).
%        QUAIS = [circuitos_eletricos].
% ============================================================
extra(RA, CC, QUAIS) :-
    curriculo(CC, Curriculo),
    historico(RA, Hist),
    findall(NM,
            ( member(item(CM, _, _, Nota, Freq), Hist),
              \+ member(CM, Curriculo),
              Nota >= 5.0,
              Freq >= 0.75,
              materia(CM, NM, _) ),
            QUAIS).

% Teste: ?- extra(12808, 1, QUAIS).
