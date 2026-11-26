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
% import org.allbinary.logic.string.StringMaker
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('BasicColor').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, value, 0),
    allbinary_java:init_field(This, redComponent, 0.0),
    allbinary_java:init_field(This, greenComponent, 0.0),
    allbinary_java:init_field(This, blueComponent, 0.0),
    allbinary_java:init_field(This, alphaComponent, 0.0),
    allbinary_java:init_field(This, red, 0),
    allbinary_java:init_field(This, green, 0),
    allbinary_java:init_field(This, blue, 0),
    allbinary_java:init_field(This, alpha, 0),
    ok.


new(AlphaValue, Value, Name) when is_integer(AlphaValue), is_integer(Value), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AlphaValue, Value, Name),
    This.

'$init'(This, AlphaValue, Value, Name) when is_integer(AlphaValue), is_integer(Value), (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({local, ?MODULE, 'N66045', tempValue}, 0),
        BasicColorUtil = 'BasicColorUtil':getInstance(),
        case erlang:get({BasicColorUtil, isAlpha}) of
            true ->
            case erlang:get({BasicColorUtil, ffOpaque}) of
                true ->
                erlang:put({local, ?MODULE, 'N66045', tempValue}, (AlphaValue bor Value));
                false ->
                erlang:put({local, ?MODULE, 'N66045', tempValue}, (16#00000000 bor Value))
            end;
            false ->
            erlang:put({local, ?MODULE, 'N66045', tempValue}, Value)
        end,
        AlphaInt = ((((erlang:get({local, ?MODULE, 'N66045', tempValue}) bsr 24)) band 255)),
        erlang:put({This, alpha}, AlphaInt),
        erlang:put({This, alphaComponent}, ((float(AlphaInt)) / 255.0)),
        RedInt = ((((erlang:get({local, ?MODULE, 'N66045', tempValue}) bsr 16)) band 255)),
        erlang:put({This, red}, RedInt),
        erlang:put({This, redComponent}, ((float(RedInt)) / 255.0)),
        GreenInt = ((((erlang:get({local, ?MODULE, 'N66045', tempValue}) bsr 8)) band 255)),
        erlang:put({This, green}, GreenInt),
        erlang:put({This, greenComponent}, ((float(GreenInt)) / 255.0)),
        BlueInt = (((erlang:get({local, ?MODULE, 'N66045', tempValue})) band 255)),
        erlang:put({This, blue}, BlueInt),
        erlang:put({This, blueComponent}, ((float(BlueInt)) / 255.0)),
        erlang:put({This, value}, erlang:get({local, ?MODULE, 'N66045', tempValue})).

intValue(This) ->
        erlang:get({This, value}).

toInt(This) ->
        erlang:get({This, value}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "BasicColor: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Alpha: "),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, erlang:get({This, alpha})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Red: "),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, erlang:get({This, red})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Green: "),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, erlang:get({This, green})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Blue: "),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, erlang:get({This, blue})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Value: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, value})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getName(This) ->
        erlang:get({This, name}).

getRedComponent(This) ->
        erlang:get({This, redComponent}).

getGreenComponent(This) ->
        erlang:get({This, greenComponent}).

getBlueComponent(This) ->
        erlang:get({This, blueComponent}).

getAlphaComponent(This) ->
        erlang:get({This, alphaComponent}).

