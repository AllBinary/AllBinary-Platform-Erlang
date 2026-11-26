% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('HighScoresHelperBase').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HighScoresHelperBaseInterface
-allbinary_implements(['HighScoresHelperBaseInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, highScoresArrayP}, erlang:get({'LastFetchHighScoresFactory':getInstance(), highScoresArray})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


setHighScoresArray(This, HighScoresArrayP) when (is_tuple(HighScoresArrayP) orelse HighScoresArrayP =:= undefined) ->
        case (HighScoresArrayP =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65797', commonStrings}, 'CommonStrings':getInstance()),
            (fun(Target_N65988) -> (erlang:get({Target_N65988, '$class'})):putF(Target_N65988, (fun(Target_N66008) -> (erlang:get({Target_N66008, '$class'})):toString(Target_N66008) end)((fun(Target_N66015) -> (erlang:get({Target_N66015, '$class'})):appendint(Target_N66015, array:size(HighScoresArrayP)) end)((fun(Target_N66022) -> (erlang:get({Target_N66022, '$class'})):append(Target_N66022, erlang:get({erlang:get({local, ?MODULE, 'N65797', commonStrings}), 'START'})) end)('StringMaker':new()))), This, "setHighScoresArray") end)(erlang:get({This, logUtil}));
            false ->
            erlang:put({local, ?MODULE, 'N65797', commonStrings}, 'CommonStrings':getInstance()),
            (fun(Target_N65882) -> (erlang:get({Target_N65882, '$class'})):putF(Target_N65882, erlang:get({erlang:get({local, ?MODULE, 'N65797', commonStrings}), 'START'}), This, "setHighScoresArray") end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, highScoresArrayP}, HighScoresArrayP).

getNextHighScores(This) ->
        'NullHighScoresSingletonFactory':getInstance().

isAnyHighScores(This) ->
        erlang:error({'RuntimeException'}).

setSelectedHighScores(This, SelectedHighScores) ->
        ok.

getSelectedHighScores(This) ->
        'NullHighScoresSingletonFactory':getInstance().

getHighScoresArray(This) ->
        erlang:get({This, highScoresArrayP}).

selectHighScores(This) ->
        ok.

