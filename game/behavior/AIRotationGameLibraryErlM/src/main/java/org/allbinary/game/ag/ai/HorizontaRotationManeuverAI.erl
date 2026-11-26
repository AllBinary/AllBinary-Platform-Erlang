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
% import javax.microedition.lcdui.Canvas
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
        AngleIncrementInfo = (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):getAngleIncrementInfo(Target_N66609) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        (erlang:get({RotationAnimationInterfaceCompositeInterface, '$class'})):setFrame(RotationAnimationInterfaceCompositeInterface, (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):intValue(Target_N66669) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))).

transition(This) ->
        RotationAnimationInterface = erlang:get({This, rotationAnimationInterface}),
        AngleIncrementInfo = (fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):getAngleIncrementInfo(Target_N66834) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        RotationAnimationInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        (erlang:get({RotationAnimationInterfaceCompositeInterface, '$class'})):setFrame(RotationAnimationInterfaceCompositeInterface, (fun(Target_N66955) -> (erlang:get({Target_N66955, '$class'})):intValue(Target_N66955) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))),
        AllbinaryLayer = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        (erlang:get({AllbinaryLayer, '$class'})):setPosition(AllbinaryLayer, (erlang:get({AllbinaryLayer, '$class'})):getXP(AllbinaryLayer), 1, (erlang:get({AllbinaryLayer, '$class'})):getZP(AllbinaryLayer)).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        RotationAnimationInterface = (erlang:get({This, rotationAnimationInterface})),
        AngleIncrementInfo = (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):getAngleIncrementInfo(Target_N67206) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        Frame = (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):getFrame(Target_N67264) end)(erlang:get({This, rotationAnimationInterface})),
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        case ((((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) - (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)) =< 0) andalso (Frame =:= (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):intValue(Target_N67405) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'})))) of
            true ->
            (erlang:get({This, '$class'})):reverse(This),
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case ((((erlang:get({OwnerLayerInterface, '$class'})):getX2(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)) > (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) andalso (Frame =:= (fun(Target_N67596) -> (erlang:get({Target_N67596, '$class'})):intValue(Target_N67596) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'})))) of
            true ->
            (erlang:get({This, '$class'})):reverse(This),
            (erlang:get({This, '$class'})):accelerate(This),
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        Index = (fun(Target_N67693) -> (erlang:get({Target_N67693, '$class'})):getIndex(Target_N67693) end)(erlang:get({This, circularIndexUtil})),
        case (((Index rem erlang:get({This, currentSpeedDivisor})) =:= 0) andalso ((Index rem 2) =:= 0)) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'UP'))),
            (fun(Target_N67833) -> (erlang:get({Target_N67833, '$class'})):limitMaxXYVelocity(Target_N67833, allbinary_java:divide((fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):getMaxForwardVelocity(Target_N67857) end)(erlang:get({This, velocityInterface})), erlang:get({This, currentSpeedDivisor}))) end)(erlang:get({This, velocityInterface}));
            false -> ok
        end,
        (fun(Target_N67897) -> (erlang:get({Target_N67897, '$class'})):next(Target_N67897) end)(erlang:get({This, circularIndexUtil})),
        case (Frame =:= (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):intValue(Target_N67932) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'}))) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')));
            false ->
            case (Frame =:= (fun(Target_N67972) -> (erlang:get({Target_N67972, '$class'})):intValue(Target_N67972) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'KEY_POUND')));
            false -> ok
        end
        end.

reverse(This) ->
        RotationAnimationInterface = erlang:get({This, rotationAnimationInterface}),
        AngleIncrementInfo = (fun(Target_N68234) -> (erlang:get({Target_N68234, '$class'})):getAngleIncrementInfo(Target_N68234) end)((erlang:get({RotationAnimationInterface, '$class'})):getAngleInfoP(RotationAnimationInterface)),
        Frame = (fun(Target_N68292) -> (erlang:get({Target_N68292, '$class'})):getFrame(Target_N68292) end)(erlang:get({This, rotationAnimationInterface})),
        case (Frame =:= (fun(Target_N68338) -> (erlang:get({Target_N68338, '$class'})):intValue(Target_N68338) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N68147', rotationAnimationInterfaceCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
            (fun(Target_N68611) -> (erlang:get({Target_N68611, '$class'})):setFrame(Target_N68611, (fun(Target_N68628) -> (erlang:get({Target_N68628, '$class'})):intValue(Target_N68628) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))) end)(erlang:get({local, ?MODULE, 'N68147', rotationAnimationInterfaceCompositeInterface})),
            (fun(Target_N68658) -> (erlang:get({Target_N68658, '$class'})):zero(Target_N68658) end)(erlang:get({This, baseVelocityInterface}));
            false ->
            case (Frame =:= (fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):intValue(Target_N68378) end)(erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N68147', rotationAnimationInterfaceCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
            (fun(Target_N68472) -> (erlang:get({Target_N68472, '$class'})):setFrame(Target_N68472, (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):intValue(Target_N68489) end)(erlang:get({AngleIncrementInfo, 'LEFT_FRAME'}))) end)(erlang:get({local, ?MODULE, 'N68147', rotationAnimationInterfaceCompositeInterface})),
            (fun(Target_N68519) -> (erlang:get({Target_N68519, '$class'})):zero(Target_N68519) end)(erlang:get({This, baseVelocityInterface}));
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
        erlang:put({local, ?MODULE, 'N68774', y}, (erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface)),
        case (((erlang:get({OwnerLayerInterface, '$class'})):getY2(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface)) > (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)) of
            true ->
            erlang:put({local, ?MODULE, 'N68774', y}, 0);
            false ->
            erlang:put({local, ?MODULE, 'N68774', y}, (erlang:get({local, ?MODULE, 'N68774', y}) + ((erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface) + 1)))
        end,
        (erlang:get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, (erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface), erlang:get({local, ?MODULE, 'N68774', y}), (erlang:get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface)).

getId(This) ->
        erlang:get(allbinary_java:static_key('ArtificialIntelligence', 'AI_ID')).

