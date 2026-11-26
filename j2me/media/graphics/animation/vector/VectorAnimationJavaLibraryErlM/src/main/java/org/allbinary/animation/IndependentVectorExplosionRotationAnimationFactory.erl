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
% import org.allbinary.logic.NullUtil
% import org.allbinary.vector.VectorInfo

-module('IndependentVectorExplosionRotationAnimationFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_implements(['ProceduralAnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, framePoints}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY_ARRAY'})),
    allbinary_java:init_field(This, vectorInfo, undefined),
    allbinary_java:init_field(This, basicColor, undefined),
    allbinary_java:init_field(This, vectorAnimationFactoryInterface, undefined),
    erlang:put({This, vectorExplosionGenerator}, 'VectorExplosionGenerator':getInstance()),
    ok.


new(VectorInfo, BasicColor, VectorAnimationFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, VectorInfo, BasicColor, VectorAnimationFactoryInterface),
    This.

'$init'(This, VectorInfo, BasicColor, VectorAnimationFactoryInterface) ->
    init_fields(This),
        erlang:put({This, vectorInfo}, VectorInfo),
        erlang:put({This, basicColor}, BasicColor),
        erlang:put({This, vectorAnimationFactoryInterface}, VectorAnimationFactoryInterface),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        erlang:put({This, framePoints}, (fun(Target_N66036) -> (erlang:get({Target_N66036, '$class'})):getInstance(Target_N66036, erlang:get({This, vectorInfo})) end)('VectorRotationGenerator':getInstance())).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        erlang:put({local, ?MODULE, 'N66154', frame}, 0),
        case (AnimationInterface =/= undefined) of
            true ->
            RotationAnimationInterface = AnimationInterface,
            erlang:put({local, ?MODULE, 'N66154', frame}, (erlang:get({RotationAnimationInterface, '$class'})):getFrame(RotationAnimationInterface));
            false -> ok
        end,
        Points = (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):getInstance(Target_N66307, array:get(erlang:get({local, ?MODULE, 'N66154', frame}), erlang:get({This, framePoints})), 6, erlang:get({erlang:get({This, vectorExplosionGenerator}), 'ROTATION'})) end)(erlang:get({This, vectorExplosionGenerator})),
        (fun(Target_N66405) -> (erlang:get({Target_N66405, '$class'})):getInstance(Target_N66405, Points, erlang:get({This, basicColor})) end)(erlang:get({This, vectorAnimationFactoryInterface})).

