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
% package org.allbinary.game.multiplayer.layer
% import org.allbinary.logic.string.StringUtil

-module('MultiplayerBehavior').
-allbinary_package('org.allbinary.game.multiplayer.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_MULTIPLAYER_BEHAVIOR'}, 'MultiplayerBehavior':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    ok.

init_fields(This) ->
    ok.


new(Username) when (is_list(Username) orelse Username =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Username),
    This.

'$init'(This, Username) when (is_list(Username) orelse Username =:= undefined) ->
    init_fields(This),
        ok.

startTick(This) ->
        ok.

endTick(This) ->
        ok.

getApproximateElapsed(This) ->
        0.

