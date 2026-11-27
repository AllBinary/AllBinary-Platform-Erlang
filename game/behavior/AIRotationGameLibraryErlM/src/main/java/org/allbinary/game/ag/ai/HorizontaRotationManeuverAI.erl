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
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.ai.ArtificialIntelligence
% import org.allbinary.ai.ArtificialIntelligenceTransitionInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.RotationAnimationInterface
% import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.game.physics.velocity.VelocityInterface
% import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.math.AngleIncrementInfo
% import org.allbinary.util.CircularIndexUtil

-module('HorizontaRotationManeuverAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ArtificialIntelligenceTransitionInterface
-allbinary_super(['BasicAI']).
-allbinary_implements(['ArtificialIntelligenceTransitionInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstanceAt(10, 'Integer':'MAX_VALUE'())),
    erlang:put({This, currentSpeedDivisor}, 5),
    allbinary_java:init_field(This, rotationAnimationInterface, undefined),
    allbinary_java:init_field(This, baseVelocityInterface, undefined),
    allbinary_java:init_field(This, velocityInterface, undefined),
    ok.


new(OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput),
    This.

'$init'(This, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        RotationAnimationInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({This, rotationAnimationInterface}, (erlang:get({RotationAnimationInterfaceCompositeInterface, '$class'})):getRotationAnimationInterface(RotationAnimationInterfaceCompositeInterface)),
        VelocityInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({This, baseVelocityInterface}, (erlang:get({VelocityInterfaceCompositeInterface, '$class'})):getVelocityProperties(VelocityInterfaceCompositeInterface)),
        erlang:put({This, velocityInterface}, erlang:get({This, baseVelocityInterface})),
        RotationAnimationInterface = erlang:get({This, rotationAnimationInterface}),
        AngleIncrementInfo = (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):getAngleIncrementInfo(Target_N66610) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        (erlang:get({RotationAnimationInterfaceCompositeInterface, '$class'})):setFrame(RotationAnimationInterfaceCompositeInterface, (fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):intValue(Target_N66670) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))).

transition(This) ->
        RotationAnimationInterface = erlang:get({This, rotationAnimationInterface}),
        AngleIncrementInfo = (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):getAngleIncrementInfo(Target_N66835) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        RotationAnimationInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        (erlang:get({RotationAnimationInterfaceCompositeInterface, '$class'})):setFrame(RotationAnimationInterfaceCompositeInterface, (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):intValue(Target_N66956) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))),
        AllbinaryLayer = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        (erlang:get({AllbinaryLayer, '$class'})):setPosition(AllbinaryLayer, (erlang:get({AllbinaryLayer, '$class'})):getXP(AllbinaryLayer), 1, (erlang:get({AllbinaryLayer, '$class'})):getZP(AllbinaryLayer)).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        RotationAnimationInterface = (erlang:get({This, rotationAnimationInterface})),
        AngleIncrementInfo = (fun(Target_N67207) -> (erlang:get({Target_N67207, '$class'})):getAngleIncrementInfo(Target_N67207) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        Frame = (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):getFrame(Target_N67265) end)(erlang:get({This, rotationAnimationInterface})),
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        case ((((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) - (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)) =< 0) andalso (Frame =:= (fun(Target_N67406) -> (erlang:get({Target_N67406, '$class'})):intValue(Target_N67406) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'})))) of
            true ->
            (erlang:get({This, '$class'})):reverse(This),
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case ((((erlang:get({OwnerLayerInterface, '$class'})):getX2(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)) > (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) andalso (Frame =:= (fun(Target_N67597) -> (erlang:get({Target_N67597, '$class'})):intValue(Target_N67597) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'})))) of
            true ->
            (erlang:get({This, '$class'})):reverse(This),
            (erlang:get({This, '$class'})):accelerate(This),
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        Index = (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):getIndex(Target_N67694) end)(erlang:get({This, circularIndexUtil})),
        case (((Index rem erlang:get({This, currentSpeedDivisor})) =:= 0) andalso ((Index rem 2) =:= 0)) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'UP'))),
            (fun(Target_N67835) -> (erlang:get({Target_N67835, '$class'})):limitMaxXYVelocity(Target_N67835, allbinary_java:divide((fun(Target_N67859) -> (erlang:get({Target_N67859, '$class'})):getMaxForwardVelocity(Target_N67859) end)(erlang:get({This, velocityInterface})), erlang:get({This, currentSpeedDivisor}))) end)(erlang:get({This, velocityInterface}));
            false -> ok
        end,
        (fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):next(Target_N67899) end)(erlang:get({This, circularIndexUtil})),
        case (Frame =:= (fun(Target_N67934) -> (erlang:get({Target_N67934, '$class'})):intValue(Target_N67934) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'}))) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')));
            false ->
            case (Frame =:= (fun(Target_N67974) -> (erlang:get({Target_N67974, '$class'})):intValue(Target_N67974) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_POUND')));
            false -> ok
        end
        end.

reverse(This) ->
        RotationAnimationInterface = erlang:get({This, rotationAnimationInterface}),
        AngleIncrementInfo = (fun(Target_N68238) -> (erlang:get({Target_N68238, '$class'})):getAngleIncrementInfo(Target_N68238) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        Frame = (fun(Target_N68296) -> (erlang:get({Target_N68296, '$class'})):getFrame(Target_N68296) end)(erlang:get({This, rotationAnimationInterface})),
        case (Frame =:= (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):intValue(Target_N68342) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N68151', rotationAnimationInterfaceCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
            (fun(Target_N68615) -> (erlang:get({Target_N68615, '$class'})):setFrame(Target_N68615, (fun(Target_N68632) -> (erlang:get({Target_N68632, '$class'})):intValue(Target_N68632) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))) end)(erlang:get({local, ?MODULE, 'N68151', rotationAnimationInterfaceCompositeInterface})),
            (fun(Target_N68662) -> (erlang:get({Target_N68662, '$class'})):zero(Target_N68662) end)(erlang:get({This, baseVelocityInterface}));
            false ->
            case (Frame =:= (fun(Target_N68382) -> (erlang:get({Target_N68382, '$class'})):intValue(Target_N68382) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N68151', rotationAnimationInterfaceCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
            (fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):setFrame(Target_N68476, (fun(Target_N68493) -> (erlang:get({Target_N68493, '$class'})):intValue(Target_N68493) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'}))) end)(erlang:get({local, ?MODULE, 'N68151', rotationAnimationInterfaceCompositeInterface})),
            (fun(Target_N68523) -> (erlang:get({Target_N68523, '$class'})):zero(Target_N68523) end)(erlang:get({This, baseVelocityInterface}));
            false -> ok
        end
        end.

accelerate(This) ->
        case (erlang:get({This, currentSpeedDivisor}) > 1) of
            true ->
            erlang:put({This, currentSpeedDivisor}, erlang:get({This, currentSpeedDivisor}) - 1);
            false -> ok
        end.

drop(This) ->
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({local, ?MODULE, 'N68778', y}, (erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface)),
        case (((erlang:get({OwnerLayerInterface, '$class'})):getY2(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface)) > (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)) of
            true ->
            erlang:put({local, ?MODULE, 'N68778', y}, 0);
            false ->
            erlang:put({local, ?MODULE, 'N68778', y}, (erlang:get({local, ?MODULE, 'N68778', y}) + ((erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface) + 1)))
        end,
        (erlang:get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, (erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface), erlang:get({local, ?MODULE, 'N68778', y}), (erlang:get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface)).

getId(This) ->
        erlang:get(allbinary_java:static_key('ArtificialIntelligence', 'AI_ID')).

