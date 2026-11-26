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
% package org.allbinary.animation
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface

-module('Animation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterface
% implements OpenGLSurfaceChangedInterface
-allbinary_implements(['AnimationInterface', 'OpenGLSurfaceChangedInterface']).

init_fields(This) ->
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    allbinary_java:init_field(This, colorP, 0),
    erlang:put({This, changeBasicColorP}, erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    allbinary_java:init_field(This, changeColorP, 0),
    allbinary_java:init_field(This, alphaP, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({This, alphaP}, Alpha).

% throws Exception
nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):setBasicColorP3(Target_N66164, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok.

isThreed(This) ->
        false.

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor),
        erlang:put({This, colorP}, (fun(Target_N66568) -> (erlang:get({Target_N66568, '$class'})):intValue(Target_N66568) end)(erlang:get({This, basicColor}))).

setBackgroundBasicColorP(This, BasicColor) ->
        ok.

getChangeBasicColor(This) ->
        erlang:get({This, changeBasicColorP}).

changeBasicColor(This, BasicColor) ->
        erlang:put({This, changeBasicColorP}, BasicColor),
        erlang:put({This, changeColorP}, (fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):intValue(Target_N66784) end)(erlang:get({This, changeBasicColorP}))).

getChangeColor(This) ->
        erlang:get({This, changeColorP}).

getColor(This) ->
        erlang:get({This, colorP}).

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        ok.

setMaxScale(This, MaxScaleX, MaxScaleY) when is_number(MaxScaleX), is_number(MaxScaleY) ->
        ok.

% throws Exception
set(This, Gl) ->
        ok.

setDx(This, Dx) when is_integer(Dx) ->
        ok.

getDx(This) ->
        0.

setDy(This, Dy) when is_integer(Dy) ->
        ok.

getDy(This) ->
        0.

