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
% import org.allbinary.logic.string.StringUtil

-module('GameTypeFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'GameTypeFactory':new()),
    ok.

init_fields(This) ->
    put({This, 'NULL_GAME_TYPE_ARRAY'}, array:new(0, {default, undefined})),
    put({This, 'NONE'}, 'GameType':new(get({'StringUtil':getInstance(), 'NULL_STRING'}))),
    put({This, 'SINGLE_PLAYER'}, 'GameType':new("Single Player")),
    put({This, 'MULTI_PLAYER'}, 'GameType':new("Multi Player")),
    put({This, 'BOT'}, 'GameType':new("Artificial Player")),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('GameTypeFactory', instance)).

