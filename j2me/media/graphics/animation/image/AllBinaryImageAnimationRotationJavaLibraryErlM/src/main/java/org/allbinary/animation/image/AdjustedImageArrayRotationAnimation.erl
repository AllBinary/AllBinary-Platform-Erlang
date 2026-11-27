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
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.math.AngleInfo

-module('AdjustedImageArrayRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageArrayRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageArrayRotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


% throws Exception
createAdjustedImageArrayRotationAnimationInfo(AnyType, AnimationBehavior) ->
        ImageRotationAnimationInfo = AnyType,
        'AdjustedImageArrayRotationAnimation':new((erlang:get({ImageRotationAnimationInfo, '$class'})):getImageArray(ImageRotationAnimationInfo), (erlang:get({ImageRotationAnimationInfo, '$class'})):getAngleInfoP(ImageRotationAnimationInfo), (erlang:get({ImageRotationAnimationInfo, '$class'})):getTotalAngle(ImageRotationAnimationInfo), (erlang:get({ImageRotationAnimationInfo, '$class'})):getDx(ImageRotationAnimationInfo), (erlang:get({ImageRotationAnimationInfo, '$class'})):getDy(ImageRotationAnimationInfo), AnimationBehavior).

% throws Exception
createAnimation(ImageArray, AngleInfo, TotalAngle, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(TotalAngle) ->
        'AdjustedImageArrayRotationAnimation':new(ImageArray, AngleInfo, TotalAngle, (-((fun(Target_N66019) -> (erlang:get({Target_N66019, '$class'})):getWidth(Target_N66019) end)(array:get(0, ImageArray)) bsr 2)), (-((fun(Target_N66061) -> (erlang:get({Target_N66061, '$class'})):getHeight(Target_N66061) end)(array:get(0, ImageArray)) bsr 2)), AnimationBehavior);
createAnimation(Argument1, Argument2, Argument3, Argument4) ->
    'ImageArrayRotationAnimation':createAnimation(Argument1, Argument2, Argument3, Argument4).

new(ImageArray, AngleInfo, TotalAngle, Dx, Dy, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(TotalAngle), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageArray, AngleInfo, TotalAngle, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, ImageArray, AngleInfo, TotalAngle, Dx, Dy, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(TotalAngle), is_integer(Dx), is_integer(Dy) ->
        'ImageArrayRotationAnimation':'$init'(This, ImageArray, AngleInfo, TotalAngle, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This, Dx, Dy).

% throws Exception
init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        (erlang:get({This, '$class'})):setDx(This, Dx),
        (erlang:get({This, '$class'})):setDy(This, Dy);
init(This, Argument1, Argument2) ->
    'ImageArrayRotationAnimation':init(This, Argument1, Argument2).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'ImageArrayRotationAnimation':paintXY(This, Graphics, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageArrayRotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

setDx(This, Dx) when is_integer(Dx) ->
        erlang:put({This, dx}, Dx);
setDx(This, Argument1) ->
    'ImageArrayRotationAnimation':setDx(This, Argument1).

getDx(This) ->
        erlang:get({This, dx}).

setDy(This, Dy) when is_integer(Dy) ->
        erlang:put({This, dy}, Dy);
setDy(This, Argument1) ->
    'ImageArrayRotationAnimation':setDy(This, Argument1).

getDy(This) ->
        erlang:get({This, dy}).

