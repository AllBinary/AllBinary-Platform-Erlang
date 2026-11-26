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

-module('PlayerTypesFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'PlayerTypesFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PLAYER_TYPE_ONE'}, 'PlayerType':new("Player Type One", 0)),
    erlang:put({This, 'PLAYER_TYPE_TWO'}, 'PlayerType':new("Player Type Two", 1)),
    erlang:put({This, 'PLAYER_TYPE_THREE'}, 'PlayerType':new("Player Type Three", 2)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('PlayerTypesFactory', 'SINGLETON')).

