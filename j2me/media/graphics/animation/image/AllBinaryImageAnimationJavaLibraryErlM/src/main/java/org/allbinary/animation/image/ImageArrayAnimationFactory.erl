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
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.media.ScaleProperties

-module('ImageArrayAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, dx}, 0),
    erlang:put({This, dy}, 0),
    allbinary_java:init_field(This, imageArray, undefined),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


new(ImageArray, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageArray, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, ImageArray, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
    init_fields(This),
        erlang:put({This, imageArray}, ImageArray),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        case ((erlang:get({This, dx}) =/= 0) orelse (erlang:get({This, dy}) =/= 0)) of
            true ->
            throw({'$return', 'AdjustedImageArrayAnimation':new(erlang:get({This, imageArray}), erlang:get({This, dx}), erlang:get({This, dy}), (fun(Target_N66319) -> (erlang:get({Target_N66319, '$class'})):getOrCreateInstance(Target_N66319) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'ImageArrayAnimation':new(erlang:get({This, imageArray}), 'AnimationBehavior':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setInitialScale(This, ScaleProperties) ->
        ok.

