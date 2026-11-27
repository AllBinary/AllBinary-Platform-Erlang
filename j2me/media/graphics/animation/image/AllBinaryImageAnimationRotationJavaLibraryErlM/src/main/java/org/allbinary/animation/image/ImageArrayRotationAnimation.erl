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
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.math.AngleInfo

-module('ImageArrayRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageArrayBaseRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageArrayBaseRotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, expectedTotalFrames, 0),
    ok.


% throws Exception
createAnimation(AnyType, AnimationBehavior) ->
        ImageRotationAnimationInfo = AnyType,
        'ImageArrayRotationAnimation':new((erlang:get({ImageRotationAnimationInfo, '$class'})):getImageArray(ImageRotationAnimationInfo), (erlang:get({ImageRotationAnimationInfo, '$class'})):getAngleInfoP(ImageRotationAnimationInfo), (erlang:get({ImageRotationAnimationInfo, '$class'})):getTotalAngle(ImageRotationAnimationInfo), AnimationBehavior).

new(ImageArray, AngleInfo, TotalAngle, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(TotalAngle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageArray, AngleInfo, TotalAngle, AnimationBehavior),
    This.

'$init'(This, ImageArray, AngleInfo, TotalAngle, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(TotalAngle) ->
        'ImageArrayBaseRotationAnimation':'$init'(This, ImageArray, AngleInfo, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):initImageArray(This, ImageArray, AngleInfo, TotalAngle).

% throws Exception
initImageArray(This, ImageArray, AngleInfo, TotalAngle) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(TotalAngle) ->
        erlang:put({This, expectedTotalFrames}, allbinary_java:divide(TotalAngle, (fun(Target_N66175) -> (erlang:get({Target_N66175, '$class'})):getAngleIncrement(Target_N66175) end)((fun(Target_N66182) -> (erlang:get({Target_N66182, '$class'})):getAngleIncrementInfo(Target_N66182) end)(erlang:get({This, angleInfo}))))),
        (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):adjustAngle(Target_N66212, 0) end)(erlang:get({This, angleInfo})),
        case (erlang:get({This, expectedTotalFrames}) =/= (erlang:get({This, '$class'})):getSize(This)) of
            true ->
            erlang:error({'Exception', "Wrong Number of Frames"});
            false -> ok
        end;
initImageArray(This, Argument1, Argument2, Argument3) ->
    'ImageArrayBaseRotationAnimation':initImageArray(This, Argument1, Argument2, Argument3).

setImageArray(This, ImageArray) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        'ImageArrayBaseRotationAnimation':setImageArray(This, ImageArray),
        (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):adjustAngle(Target_N66446, 0) end)(erlang:get({This, angleInfo}));
setImageArray(This, Argument1) ->
    'ImageArrayBaseRotationAnimation':setImageArray(This, Argument1).

