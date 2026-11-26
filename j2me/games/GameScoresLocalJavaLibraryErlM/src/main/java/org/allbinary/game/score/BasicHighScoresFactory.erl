% Generated Code Do Not Modify
% package org.allbinary.game.score
% import org.allbinary.game.GameInfo
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.SoftwareInformation
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('BasicHighScoresFactory').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScoresBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScoresBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    erlang:put({This, highScoresArray}, array:new(1, {default, undefined})),
    erlang:put({This, 'TOP'}, "Top"),
    erlang:put({This, 'SCORES'}, "Scores"),
    erlang:put({This, 'PERSONAL_HIGH_SCORES'}, "Personal Top Scores"),
    erlang:put({This, 'FETCH'}, "fetchHighScores"),
    ok.


new(AbeClientInformation, SoftwareInformation) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, SoftwareInformation),
    This.

'$init'(This, AbeClientInformation, SoftwareInformation) ->
    'HighScoresBase':'$init'(This),
    init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation).

fetchHighScores(This, GameInfo, HighScoresResultsListener) ->
        (fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):putF(Target_N66130, "Getting Local HighScores", This, erlang:get({This, 'FETCH'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):fetchHighScoresPreload(This, GameInfo, HighScoresResultsListener, true).

fetchHighScoresPreload(This, GameInfo, HighScoresResultsListener, Preload) when is_boolean(Preload) ->
        try
            erlang:put({This, highScoresArray}, array:set(0, 'RecordStoreHighScores':getInstance(erlang:get({This, abeClientInformation}), GameInfo, erlang:get({This, 'TOP'}), erlang:get({This, 'PERSONAL_HIGH_SCORES'}), erlang:get({This, 'SCORES'}), 'ScoreComparator':new(true)), erlang:get({This, highScoresArray}))),
            (erlang:get({HighScoresResultsListener, '$class'})):setHighScoresArray(HighScoresResultsListener, erlang:get({This, highScoresArray}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66475) -> (erlang:get({Target_N66475, '$class'})):put(Target_N66475, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'FETCH'}), E) end)(erlang:get({This, logUtil}))
        end;
fetchHighScoresPreload(This, Argument1, Argument2, Argument3) ->
    'HighScoresBase':fetchHighScoresPreload(This, Argument1, Argument2, Argument3).

createHighScoresHelper(This) ->
        'HighScoresHelper2':new().

loaded(Index2) when is_integer(Index2) ->
        try
        case (Index2 >= 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
loaded(Argument1) ->
    'HighScoresBase':loaded(Argument1).

