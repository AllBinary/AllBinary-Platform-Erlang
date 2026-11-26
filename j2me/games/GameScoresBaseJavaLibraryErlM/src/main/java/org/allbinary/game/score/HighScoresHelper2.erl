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
% package org.allbinary.game.score
% import org.allbinary.util.CircularIndexUtil

-module('HighScoresHelper2').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScoresHelperBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScoresHelperBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstanceAt(0, 0)),
    erlang:put({This, selectedHighScores}, 'NullHighScoresSingletonFactory':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'HighScoresHelperBase':'$init'(This),
    init_fields(This).


setSelectedHighScores(This, SelectedHighScores) ->
        erlang:put({This, selectedHighScores}, SelectedHighScores).

getSelectedHighScores(This) ->
        erlang:get({This, selectedHighScores}).

setHighScoresArray(This, HighScoresArrayP) when (is_tuple(HighScoresArrayP) orelse HighScoresArrayP =:= undefined) ->
        'HighScoresHelperBase':setHighScoresArray(This, HighScoresArrayP),
        (fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):setSize(Target_N65910, array:size(erlang:get({This, highScoresArrayP}))) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):selectHighScores(This);
setHighScoresArray(This, Argument1) ->
    'HighScoresHelperBase':setHighScoresArray(This, Argument1).

selectHighScores(This) ->
        try
        case (array:size(erlang:get({This, highScoresArrayP})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setSelectedHighScores(This, 'NullHighScoresSingletonFactory':getInstance()),
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):next(Target_N66114) end)(erlang:get({This, circularIndexUtil})),
        erlang:put({local, ?MODULE, 'N66027', highScores}, array:get((fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):getIndex(Target_N66148) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, highScoresArrayP}))),
        erlang:put({local, ?MODULE, 'N66027', index}, 0),
        (fun Loop() -> case (((fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):getTotal(Target_N66308) end)(erlang:get({local, ?MODULE, 'N66027', highScores})) < 1) andalso (erlang:get({local, ?MODULE, 'N66027', index}) < array:size(erlang:get({This, highScoresArrayP})))) of true ->
            erlang:put({local, ?MODULE, 'N66027', highScores}, array:get((fun(Target_N66248) -> (erlang:get({Target_N66248, '$class'})):next(Target_N66248) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, highScoresArrayP}))),
            erlang:put({local, ?MODULE, 'N66027', index}, erlang:get({local, ?MODULE, 'N66027', index}) + 1),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, '$class'})):setSelectedHighScores(This, erlang:get({local, ?MODULE, 'N66027', highScores}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

