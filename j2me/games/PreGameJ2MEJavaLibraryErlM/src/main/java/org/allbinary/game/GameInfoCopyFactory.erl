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
% package org.allbinary.game

-module('GameInfoCopyFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstanceMaxLevel(GameInfo, MaxLevel) when is_integer(MaxLevel) ->
        'GameInfo':new((erlang:get({GameInfo, '$class'})):getGameType(GameInfo), (erlang:get({GameInfo, '$class'})):getGameMode(GameInfo), (erlang:get({GameInfo, '$class'})):getPlayerType(GameInfo), MaxLevel, (erlang:get({GameInfo, '$class'})):getCurrentLevel(GameInfo)).

getInstance(GameInfo) ->
        'GameInfo':new((erlang:get({GameInfo, '$class'})):getGameType(GameInfo), (erlang:get({GameInfo, '$class'})):getGameMode(GameInfo), (erlang:get({GameInfo, '$class'})):getPlayerType(GameInfo), (erlang:get({GameInfo, '$class'})):getHighestLevel(GameInfo), (erlang:get({GameInfo, '$class'})):getCurrentLevel(GameInfo)).

