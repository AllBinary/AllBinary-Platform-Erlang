%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.game.displayable.canvas
% import org.allbinary.canvas.Processor
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.game.score.NullHighScoresSingletonFactory
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.graphics.paint.NullPaintable

-module('EndGameProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, gameStateFactory}, 'GameStateFactory':getInstance()),
    allbinary_java:init_field(This, gameCanvas, undefined),
    erlang:put({This, 'WAIT'}, 5000),
    ok.


new(GameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas),
    This.

'$init'(This, GameCanvas) ->
    'Processor':'$init'(This),
    init_fields(This),
        erlang:put({This, gameCanvas}, GameCanvas).

% throws Exception
process(This) ->
        case (fun(Target_N65973) -> (erlang:get({Target_N65973, '$class'})):isHighScoreSubmitted(Target_N65973) end)(erlang:get({This, gameCanvas})) of
            true ->
            case (fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):isElapsedTNT(Target_N66000, erlang:get({This, 'WAIT'})) end)((fun(Target_N66007) -> (erlang:get({Target_N66007, '$class'})):getGameStateTimeHelper(Target_N66007) end)(erlang:get({This, gameCanvas}))) of
                true ->
                case ((fun(Target_N66053) -> (erlang:get({Target_N66053, '$class'})):getGameState(Target_N66053) end)(erlang:get({This, gameCanvas})) =:= erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_END_RESULT_GAME_STATE'})) of
                    true ->
                    HighScoresBase = erlang:get({erlang:get({This, gameCanvas}), highScoresHelper}),
                    HighScores = (erlang:get({HighScoresBase, '$class'})):getSelectedHighScores(HighScoresBase),
                    case (HighScores =/= 'NullHighScoresSingletonFactory':getInstance()) of
                        true ->
                        (erlang:get({HighScoresBase, '$class'})):selectHighScores(HighScoresBase),
                        (fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):setHighScores(Target_N66413, HighScores) end)((fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):getRealHighScoresPaintable(Target_N66420) end)(erlang:get({This, gameCanvas}))),
                        (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):setGameState(Target_N66455, erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_HIGH_SCORE_GAME_STATE'})) end)(erlang:get({This, gameCanvas})),
                        (fun(Target_N66500) -> (erlang:get({Target_N66500, '$class'})):setHighScoresPaintable(Target_N66500, (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):getRealHighScoresPaintable(Target_N66520) end)(erlang:get({This, gameCanvas}))) end)(erlang:get({This, gameCanvas}));
                        false -> ok
                    end;
                    false ->
                    case ((fun(Target_N66099) -> (erlang:get({Target_N66099, '$class'})):getGameState(Target_N66099) end)(erlang:get({This, gameCanvas})) =:= erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_HIGH_SCORE_GAME_STATE'})) of
                    true ->
                    (fun(Target_N66146) -> (erlang:get({Target_N66146, '$class'})):setGameState(Target_N66146, erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_END_RESULT_GAME_STATE'})) end)(erlang:get({This, gameCanvas})),
                    (fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):setHighScoresPaintable(Target_N66191, 'NullPaintable':getInstance()) end)(erlang:get({This, gameCanvas}));
                    false -> ok
                end
                end;
                false -> ok
            end;
            false -> ok
        end.

