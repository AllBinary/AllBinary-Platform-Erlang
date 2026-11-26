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

-module('VectorExplosionAnimationFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_implements(['ProceduralAnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, vectorExplosionGenerator}, 'VectorExplosionGenerator':getInstance()),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


new(BasicColor, AnimationBehaviorFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColor, AnimationBehaviorFactory),
    This.

'$init'(This, BasicColor, AnimationBehaviorFactory) ->
    init_fields(This),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        VectorRotationAnimationInterface = AnimationInterface,
        Frame = (erlang:get({VectorRotationAnimationInterface, '$class'})):getFrame(VectorRotationAnimationInterface),
        FramePoints = (erlang:get({VectorRotationAnimationInterface, '$class'})):getPoints(VectorRotationAnimationInterface, Frame),
        Points = (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):getInstance(Target_N66111, FramePoints, 6, erlang:get({erlang:get({This, vectorExplosionGenerator}), 'ROTATION'})) end)(erlang:get({This, vectorExplosionGenerator})),
        'VectorRotationAnimation':new(Points, (erlang:get({This, '$class'})):getBasicColorP(This), (fun(Target_N66226) -> (erlang:get({Target_N66226, '$class'})):getOrCreateInstance(Target_N66226) end)(erlang:get({This, animationBehaviorFactory}))).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

