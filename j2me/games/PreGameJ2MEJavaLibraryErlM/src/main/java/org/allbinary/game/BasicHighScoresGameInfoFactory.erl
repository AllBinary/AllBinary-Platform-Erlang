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

-module('BasicHighScoresGameInfoFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'BasicHighScoresGameInfoFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MULTI_PLAYER_SERVER'}, 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'MULTI_PLAYER'}), erlang:get(allbinary_java:static_key('GameMode', 'SERVER')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), 0, 0)),
    erlang:put({This, 'SINGLE_PLAYER_SERVER'}, 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'SINGLE_PLAYER'}), erlang:get(allbinary_java:static_key('GameMode', 'SERVER')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), 0, 0)),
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
        erlang:get(allbinary_java:static_key('BasicHighScoresGameInfoFactory', 'SINGLETON')).

