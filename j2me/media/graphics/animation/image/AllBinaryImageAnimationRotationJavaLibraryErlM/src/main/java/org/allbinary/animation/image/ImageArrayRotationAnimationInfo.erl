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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.math.AngleInfo

-module('ImageArrayRotationAnimationInfo').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, imageArray, undefined),
    allbinary_java:init_field(This, angleIncrement, 0),
    allbinary_java:init_field(This, totalAngle, 0),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(ImageArray, AngleIncrement, TotalAngle, Dx, Dy) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(AngleIncrement), is_integer(TotalAngle), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageArray, AngleIncrement, TotalAngle, Dx, Dy),
    This.

'$init'(This, ImageArray, AngleIncrement, TotalAngle, Dx, Dy) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(AngleIncrement), is_integer(TotalAngle), is_integer(Dx), is_integer(Dy) ->
    init_fields(This),
        erlang:put({This, imageArray}, ImageArray),
        erlang:put({This, angleIncrement}, AngleIncrement),
        erlang:put({This, totalAngle}, TotalAngle),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

setImageArray(This, ImageArray) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        erlang:put({This, imageArray}, ImageArray).

getImageArray(This) ->
        erlang:get({This, imageArray}).

getAngleInfoP(This) ->
        'AngleInfo':getInstance(erlang:get({This, angleIncrement})).

setTotalAngle(This, TotalAngle) when is_integer(TotalAngle) ->
        erlang:put({This, totalAngle}, TotalAngle).

getTotalAngle(This) ->
        erlang:get({This, totalAngle}).

setDx(This, Dx) when is_integer(Dx) ->
        erlang:put({This, dx}, Dx).

getDx(This) ->
        erlang:get({This, dx}).

setDy(This, Dy) when is_integer(Dy) ->
        erlang:put({This, dy}, Dy).

getDy(This) ->
        erlang:get({This, dy}).

