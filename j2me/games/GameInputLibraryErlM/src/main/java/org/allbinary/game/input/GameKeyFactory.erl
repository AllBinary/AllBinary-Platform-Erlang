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
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.logic.NullUtil
% import org.allbinary.string.CommonPhoneStrings

-module('GameKeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'NONE'}, 'GameKey':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 1), "None")),
    erlang:put({This, 'UP'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), erlang:get({'CommonPhoneStrings':getInstance(), 'UP'}))),
    erlang:put({This, 'DOWN'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), erlang:get({'CommonPhoneStrings':getInstance(), 'DOWN'}))),
    erlang:put({This, 'LEFT'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), erlang:get({'CommonPhoneStrings':getInstance(), 'LEFT'}))),
    erlang:put({This, 'RIGHT'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), erlang:get({'CommonPhoneStrings':getInstance(), 'RIGHT'}))),
    erlang:put({This, 'KEY_POUND'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_POUND')), "POUND")),
    erlang:put({This, 'KEY_STAR'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_STAR')), "STAR")),
    erlang:put({This, 'KEY_NUM0'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'}))),
    erlang:put({This, 'KEY_NUM1'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'}))),
    erlang:put({This, 'KEY_NUM2'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM2')), erlang:get({'CommonPhoneStrings':getInstance(), 'TWO'}))),
    erlang:put({This, 'KEY_NUM3'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM3')), erlang:get({'CommonPhoneStrings':getInstance(), 'THREE'}))),
    erlang:put({This, 'KEY_NUM4'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM4')), erlang:get({'CommonPhoneStrings':getInstance(), 'FOUR'}))),
    erlang:put({This, 'KEY_NUM5'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM5')), erlang:get({'CommonPhoneStrings':getInstance(), 'FIVE'}))),
    erlang:put({This, 'KEY_NUM6'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM6')), erlang:get({'CommonPhoneStrings':getInstance(), 'SIX'}))),
    erlang:put({This, 'KEY_NUM7'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), erlang:get({'CommonPhoneStrings':getInstance(), 'SEVEN'}))),
    erlang:put({This, 'KEY_NUM8'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM8')), erlang:get({'CommonPhoneStrings':getInstance(), 'EIGHT'}))),
    erlang:put({This, 'KEY_NUM9'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), erlang:get({'CommonPhoneStrings':getInstance(), 'NINE'}))),
    erlang:put({This, 'GAME_A'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'GAME_A')), "Game A")),
    erlang:put({This, 'GAME_B'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'GAME_B')), "Game B")),
    erlang:put({This, 'GAME_C'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'GAME_C')), "Game C")),
    erlang:put({This, 'GAME_D'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'GAME_D')), "Game D")),
    erlang:put({This, 'FIRE'}, 'GameKey':new(erlang:get(allbinary_java:static_key('MidpCanvas', 'FIRE')), erlang:get({'CommonPhoneStrings':getInstance(), 'FIRE'}))),
    erlang:put({This, 'LEVEL_DOWN'}, 'GameKey':new((erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')) + 1), "Cheat Level Up")),
    erlang:put({This, 'LEVEL_UP'}, 'GameKey':new((erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')) + 2), "Cheat Level Down")),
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
        case (erlang:get(allbinary_java:static_key('GameKeyFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameKeyFactory', instance), 'GameKeyFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameKeyFactory', instance)).

