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
% package org.allbinary.game.ag.ai
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.RotationAnimationInterface
% import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface
% import org.allbinary.game.ag.ai.tactical.LurchAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.math.AngleIncrementInfo

-module('LurchRotationAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LurchAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LurchAI', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, rotationAnimationInterface, undefined),
    ok.


new(OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput),
    This.

'$init'(This, OwnerLayerInterface, GameInput) ->
        'LurchAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        RotationAnimationInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({This, rotationAnimationInterface}, (erlang:get({RotationAnimationInterfaceCompositeInterface, '$class'})):getRotationAnimationInterface(RotationAnimationInterfaceCompositeInterface)),
        (erlang:get({This, '$class'})):update(This).

reverse(This) ->
        'LurchAI':reverse(This),
        (erlang:get({This, '$class'})):update(This).

update(This) ->
        case (erlang:get({This, currentRelativeAngle}) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66081', rotationAnimationInterface}, erlang:get({This, rotationAnimationInterface})),
            erlang:put({local, ?MODULE, 'N66081', angleIncrementInfo}, (fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):getAngleIncrementInfo(Target_N66442) end)((fun(Target_N66449) -> (erlang:get({Target_N66449, '$class'})):getAngleInfoP(Target_N66449) end)(erlang:get({local, ?MODULE, 'N66081', rotationAnimationInterface})))),
            erlang:put({local, ?MODULE, 'N66081', rotationAnimationInterfaceCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
            (fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):setFrame(Target_N66542, (fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):intValue(Target_N66559) end)(erlang:get({erlang:get({local, ?MODULE, 'N66081', angleIncrementInfo}), 'RIGHT_FRAME'}))) end)(erlang:get({local, ?MODULE, 'N66081', rotationAnimationInterfaceCompositeInterface}));
            false ->
            case (erlang:get({This, currentRelativeAngle}) =:= 180) of
            true ->
            erlang:put({local, ?MODULE, 'N66081', rotationAnimationInterface}, erlang:get({This, rotationAnimationInterface})),
            erlang:put({local, ?MODULE, 'N66081', angleIncrementInfo}, (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):getAngleIncrementInfo(Target_N66215) end)((fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):getAngleInfoP(Target_N66222) end)(erlang:get({local, ?MODULE, 'N66081', rotationAnimationInterface})))),
            erlang:put({local, ?MODULE, 'N66081', rotationAnimationInterfaceCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
            (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):setFrame(Target_N66315, (fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):intValue(Target_N66332) end)(erlang:get({erlang:get({local, ?MODULE, 'N66081', angleIncrementInfo}), 'LEFT_FRAME'}))) end)(erlang:get({local, ?MODULE, 'N66081', rotationAnimationInterfaceCompositeInterface}));
            false -> ok
        end
        end.

