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
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.media.ScaleProperties

-module('VectorRotationAnimationInterfaceFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, currentPoints}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY_ARRAY'})),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


new(CurrentPoints, BasicColor, AnimationBehaviorFactory) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CurrentPoints, BasicColor, AnimationBehaviorFactory),
    This.

'$init'(This, CurrentPoints, BasicColor, AnimationBehaviorFactory) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
    init_fields(This),
        erlang:put({This, currentPoints}, CurrentPoints),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        'VectorRotationAnimation':new(erlang:get({This, currentPoints}), (erlang:get({This, '$class'})):getBasicColorP(This), (fun(Target_N66088) -> (erlang:get({Target_N66088, '$class'})):getOrCreateInstance(Target_N66088) end)(erlang:get({This, animationBehaviorFactory}))).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setInitialScale(This, ScaleProperties) ->
        ok.

