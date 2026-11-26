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
% package org.allbinary.game.input
% import org.allbinary.logic.NullUtil

-module('GameKeyMappingFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, intKeyToGameKey}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameKeyMappingFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameKeyMappingFactory', instance), 'GameKeyMappingFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameKeyMappingFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        GameKeyFactory = 'GameKeyFactory':getInstance(),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'NONE'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'UP'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'DOWN'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'LEFT'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'RIGHT'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_POUND'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_STAR'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM0'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM1'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM2'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM3'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM4'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM5'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM6'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM7'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM8'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'KEY_NUM9'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'GAME_A'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'GAME_B'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'GAME_C'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'GAME_D'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'FIRE'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'LEVEL_DOWN'})),
        (erlang:get({This, '$class'})):setGameKey(This, erlang:get({GameKeyFactory, 'LEVEL_UP'})).

getGameKey(This, Key) when is_integer(Key) ->
        array:get(Key, erlang:get({This, intKeyToGameKey})).

setGameKey(This, GameKey) ->
        erlang:put({This, intKeyToGameKey}, array:set((erlang:get({GameKey, '$class'})):getId(GameKey), GameKey, erlang:get({This, intKeyToGameKey}))).

