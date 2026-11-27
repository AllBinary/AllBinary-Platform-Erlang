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
% import javax.microedition.lcdui.NullImage
% import org.allbinary.image.GameFeatureImageCacheFactory
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.graphics.displayable.ScreenRelationalUtil
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.microemu.android.device.AndroidImageInterface

-module('AllBinaryScreenRelationalImageAnimationInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, lastImage}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    ok.


new(Image, AnimationBehaviorFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, AnimationBehaviorFactory),
    This.

'$init'(This, Image, AnimationBehaviorFactory) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), 0, 0, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        case (erlang:get({This, lastImage}) =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            AndroidImageInterface = erlang:get({This, lastImage}),
            (fun(Target_N66055) -> (erlang:get({Target_N66055, '$class'})):recycle(Target_N66055) end)((erlang:get({AndroidImageInterface, '$class'})):getBitmap(AndroidImageInterface));
            false -> ok
        end,
        Scale = (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):getScaleImage(Target_N66098, Image) end)('ScreenRelationalUtil':getInstance()),
        erlang:put({This, lastImage}, (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):createImage(Target_N66163, 'GameFeatureImageCacheFactory':getInstance(), (erlang:get({This, '$class'})):getImage(This), Scale, Scale, false) end)('ImageScaleUtil':getInstance())).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        'ImageAnimation':new(erlang:get({This, lastImage}), (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):getOrCreateInstance(Target_N66355) end)(erlang:get({This, animationBehaviorFactory})));
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

