% ============================================================
%   SISTEMA ACADÊMICO EM PROLOG
%   Tópicos em Tecnologia e Programação - 1º Trabalho 2026
%   Prof. André Carvalho - PUC-Campinas / FAS Eng. Software
% ============================================================

% ============================================================
% BANCO DE CONHECIMENTO - FATOS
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
% PREDICADOS AUXILIARES (Implementação Manual - Sem findall/member)
% ============================================================

% pertence(+Elemento, +Lista)
% Implementação própria do member/2
pertence(X, [X|_]).
pertence(X, [_|Cauda]) :- pertence(X, Cauda).

% aprovado_no_historico(+CodigoMateria, +ListaHistorico)
% Percorre a lista de itens do histórico buscando aprovação
aprovado_no_historico(CM, [item(CM, _, _, Nota, Freq)|_]) :-
    Nota >= 5.0,
    Freq >= 0.75.
aprovado_no_historico(CM, [_|Cauda]) :-
    aprovado_no_historico(CM, Cauda).

% aprovado_em(+RA, +CM)
aprovado_em(RA, CM) :-
    historico(RA, Hist),
    aprovado_no_historico(CM, Hist).

% todas_aprovadas(+RA, +ListaMaterias)
todas_aprovadas(_, []).
todas_aprovadas(RA, [CM|Resto]) :-
    aprovado_em(RA, CM),
    todas_aprovadas(RA, Resto).

% tamanho_lista(+Lista, -N)
% Implementação própria do length/2
tamanho_lista([], 0).
tamanho_lista([_|T], N) :- 
    tamanho_lista(T, N1), 
    N is N1 + 1.

% ============================================================
% 1. concluiu(+RA, +CC)
% ============================================================
concluiu(RA, CC) :-
    curriculo(CC, Materias),
    todas_aprovadas(RA, Materias).

% ============================================================
% 2. falta(+RA, +CC, -OQUE)
% ============================================================
falta(RA, CC, OQUE) :-
    curriculo(CC, Materias),
    coletar_faltas(RA, Materias, OQUE).

% Auxiliar para percorrer as matérias e filtrar as que faltam
coletar_faltas(_, [], []).
coletar_faltas(RA, [CM|Resto], [NM|ListaFaltam]) :-
    \+ aprovado_em(RA, CM),
    materia(CM, NM, _),
    coletar_faltas(RA, Resto, ListaFaltam).
coletar_faltas(RA, [CM|Resto], ListaFaltam) :-
    aprovado_em(RA, CM),
    coletar_faltas(RA, Resto, ListaFaltam).


% ============================================================
% 3. extra(+RA, +CC, -QUAIS)
% ============================================================
extra(RA, CC, QUAIS) :-
    curriculo(CC, Curriculo),
    historico(RA, Hist),
    coletar_extras(Hist, Curriculo, QUAIS).

% Auxiliar para percorrer o histórico e ver o que não está no currículo
coletar_extras([], _, []).
coletar_extras([item(CM, _, _, Nota, Freq)|Resto], Curriculo, [NM|ListaExtras]) :-
    \+ pertence(CM, Curriculo),
    Nota >= 5.0,
    Freq >= 0.75,
    materia(CM, NM, _),
    coletar_extras(Resto, Curriculo, ListaExtras),
    \+ pertence(NM, ListaExtras). % Evita duplicar nomes se houver várias tentativas
coletar_extras([_|Resto], Curriculo, ListaExtras) :-
    coletar_extras(Resto, Curriculo, ListaExtras).


% ============================================================
% 4. jafoi(+CC, +RA, -QUANTO)
% ============================================================
jafoi(CC, RA, QUANTO) :-
    curriculo(CC, Materias),
    contar_aprovadas(RA, Materias, Concluidas),
    tamanho_lista(Materias, Total),
    Total > 0,
    QUANTO is (Concluidas / Total) * 100.0.

% Auxiliar para contar matérias aprovadas na lista
contar_aprovadas(_, [], 0).
contar_aprovadas(RA, [CM|Resto], N) :-
    aprovado_em(RA, CM),
    contar_aprovadas(RA, Resto, N1),
    N is N1 + 1.
contar_aprovadas(RA, [CM|Resto], N) :-
    \+ aprovado_em(RA, CM),
    contar_aprovadas(RA, Resto, N).
