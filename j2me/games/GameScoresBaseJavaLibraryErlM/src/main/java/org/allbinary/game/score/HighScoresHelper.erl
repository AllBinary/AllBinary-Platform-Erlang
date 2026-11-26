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

-module('HighScoresHelper').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScoresHelperBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScoresHelperBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstanceAt(0, 0)),
    erlang:put({This, lastIndex}, (-1)),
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


setHighScoresArray(This, HighScoresArrayP) when (is_tuple(HighScoresArrayP) orelse HighScoresArrayP =:= undefined) ->
        'HighScoresHelperBase':setHighScoresArray(This, HighScoresArrayP),
        (fun(Target_N65721) -> (erlang:get({Target_N65721, '$class'})):setSize(Target_N65721, array:size(erlang:get({This, highScoresArrayP}))) end)(erlang:get({This, circularIndexUtil}));
setHighScoresArray(This, Argument1) ->
    'HighScoresHelperBase':setHighScoresArray(This, Argument1).

getNextHighScores(This) ->
        erlang:put({local, ?MODULE, 'N65851', highScores}, array:get((fun(Target_N65873) -> (erlang:get({Target_N65873, '$class'})):getIndex(Target_N65873) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, highScoresArrayP}))),
        erlang:put({local, ?MODULE, 'N65851', index}, 0),
        (fun Loop() -> case (((((fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):getTotal(Target_N66071) end)(erlang:get({local, ?MODULE, 'N65851', highScores})) < 1) orelse (erlang:get({This, lastIndex}) =:= (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):getIndex(Target_N66107) end)(erlang:get({This, circularIndexUtil}))))) andalso (erlang:get({local, ?MODULE, 'N65851', index}) < array:size(erlang:get({This, highScoresArrayP})))) of true ->
            (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):next(Target_N65962) end)(erlang:get({This, circularIndexUtil})),
            erlang:put({local, ?MODULE, 'N65851', highScores}, array:get((fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):getIndex(Target_N66000) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, highScoresArrayP}))),
            erlang:put({local, ?MODULE, 'N65851', index}, erlang:get({local, ?MODULE, 'N65851', index}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:put({This, lastIndex}, (fun(Target_N66181) -> (erlang:get({Target_N66181, '$class'})):getIndex(Target_N66181) end)(erlang:get({This, circularIndexUtil}))),
        erlang:get({local, ?MODULE, 'N65851', highScores}).

isAnyHighScores(This) ->
        try
        case (array:size(erlang:get({This, highScoresArrayP})) < 1) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66251', anyScores}, false),
        erlang:put({local, ?MODULE, 'N66251', highScores}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66251', highScores}, array:get(Index, erlang:get({This, highScoresArrayP}))),
            case ((fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):getTotal(Target_N66419) end)(erlang:get({local, ?MODULE, 'N66251', highScores})) > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66251', anyScores}, true);
                false -> ok
            end
        end, lists:seq((array:size(erlang:get({This, highScoresArrayP})) - 1), 0, -1)),
        erlang:get({local, ?MODULE, 'N66251', anyScores})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

