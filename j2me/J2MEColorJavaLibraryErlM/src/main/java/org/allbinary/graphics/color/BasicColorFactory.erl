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
% package org.allbinary.graphics.color
% import jsinterop.annotations.JsType
% import org.allbinary.logic.string.StringUtil
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsProperty

-module('BasicColorFactory').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicColorFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_COLOR'}, (erlang:get({This, '$class'})):createInstanceARGB(This, 255, 255, 255, 255, "null color")),
    erlang:put({This, 'TAN'}, (erlang:get({This, '$class'})):createInstance(This, 16#E9D8B5)),
    erlang:put({This, 'SKIN_PINK'}, (erlang:get({This, '$class'})):createInstance(This, 16#FDCECE)),
    erlang:put({This, 'RED'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#FF0000, "red")),
    erlang:put({This, 'LIGHT_RED'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#FFA0A0, "light red")),
    erlang:put({This, 'DARK_GREEN'}, (erlang:get({This, '$class'})):createInstance(This, 16#00FF00)),
    erlang:put({This, 'GREEN'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#00DD00, "green")),
    erlang:put({This, 'LIGHT_GREEN'}, (erlang:get({This, '$class'})):createInstance(This, 16#007700)),
    erlang:put({This, 'PURPLE'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#400040, "purple")),
    erlang:put({This, 'BLUE'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#0000FF, "blue")),
    erlang:put({This, 'LIGHT_BLUE'}, (erlang:get({This, '$class'})):createInstance(This, 16#00aaff)),
    erlang:put({This, 'VERY_LIGHT_BLUE'}, (erlang:get({This, '$class'})):createInstance(This, 16#000033)),
    erlang:put({This, 'PUCE'}, (erlang:get({This, '$class'})):createInstance(This, 16#FF00AA)),
    erlang:put({This, 'AQUA'}, (erlang:get({This, '$class'})):createInstance(This, 16#00FFFF)),
    erlang:put({This, 'YELLOW'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#FFFF00, "yellow")),
    erlang:put({This, 'PINK'}, (erlang:get({This, '$class'})):createInstance(This, 16#FF00FF)),
    erlang:put({This, 'BLACK'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#000000, "black")),
    erlang:put({This, 'GREY'}, (erlang:get({This, '$class'})):createInstanceAN(This, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), 16#AAAAAA, "grey")),
    erlang:put({This, 'LIGHT_GREY'}, (erlang:get({This, '$class'})):createInstance(This, 16#C0C0C0)),
    erlang:put({This, 'DARK_GREY'}, (erlang:get({This, '$class'})):createInstance(This, 16#404040)),
    erlang:put({This, 'ORANGE'}, (erlang:get({This, '$class'})):createInstance(This, 16#e07718)),
    erlang:put({This, 'BROWN'}, (erlang:get({This, '$class'})):createInstance(This, 16#956B00)),
    erlang:put({This, 'WHITE'}, (erlang:get({This, '$class'})):createInstance(This, 16#FFFFFF)),
    erlang:put({This, 'TRANSPARENT_COLOR'}, (erlang:get({This, '$class'})):createInstanceAN(This, 16#00000000, 16#000000, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    erlang:put({This, 'TRANSPARENT_GREY'}, (erlang:get({This, '$class'})):createInstanceAN(This, 16#52000000, 16#ECECEC, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    erlang:put({This, 'TRANSPARENT_BLACK'}, (erlang:get({This, '$class'})):createInstanceAN(This, 16#52000000, 16#000000, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    erlang:put({This, 'TRANSPARENT_RED'}, (erlang:get({This, '$class'})):createInstanceAN(This, 16#52000000, 16#FF0000, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    erlang:put({This, 'CLEAR_COLOR'}, erlang:get({This, 'BLACK'})),
    erlang:put({This, 'BORDER_COLOR'}, erlang:get({This, 'WHITE'})),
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
        erlang:get(allbinary_java:static_key('BasicColorFactory', instance)).

createInstance(This, Value) when is_integer(Value) ->
        'BasicColor':new(erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

createInstanceA(This, AlphaValue, Value) when is_integer(AlphaValue), is_integer(Value) ->
        'BasicColor':new(AlphaValue, Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

createInstanceAN(This, AlphaValue, Value, Name) when is_integer(AlphaValue), is_integer(Value), (is_list(Name) orelse Name =:= undefined) ->
        'BasicColor':new(AlphaValue, Value, Name).

createInstanceARGB(This, AlphaValue, R, G, B, Name) when is_integer(AlphaValue), is_integer(R), is_integer(G), is_integer(B), (is_list(Name) orelse Name =:= undefined) ->
        ALPHA_MASK = 16#FF000000,
        'BasicColor':new(AlphaValue, (((((((AlphaValue bsl 24)) band ALPHA_MASK)) + ((((R bsl 16)) band 16#00FF0000))) + ((((G bsl 8)) band 16#0000FF00))) + ((B band 16#000000FF))), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

