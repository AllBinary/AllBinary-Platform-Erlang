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
% package org.allbinary.game.ag.ai.scroller
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.util.ABHashtable

-module('BasePatrolAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'MAX_DISTANCE'}, (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):getAt(Target_N65893, 2) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({?MODULE, 'DIRECTION_ARRAY'}, (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):getAt(Target_N65962, 3) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({?MODULE, 'FIRING_DISTANCE'}, (fun(Target_N66031) -> (erlang:get({Target_N66031, '$class'})):getAt(Target_N66031, 4) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({?MODULE, 'SPEED'}, (fun(Target_N66096) -> (erlang:get({Target_N66096, '$class'})):getAt(Target_N66096, 5) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, maxDistance, undefined),
    allbinary_java:init_field(This, currentDistance, 0),
    allbinary_java:init_field(This, xTotalDistance, 0),
    erlang:put({This, lastKeyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))),
    erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, maxDistance}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('BasePatrolAI', 'MAX_DISTANCE')))),
        erlang:put({This, currentDistance}, (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):intValue(Target_N66435) end)(erlang:get({This, maxDistance}))).

update(This) ->
        (erlang:get({This, '$class'})):updateTotalDistance(This),
        (erlang:get({This, '$class'})):changeDirectionIfReachedPacingAreaMax(This).

updateTotalDistance(This) ->
        VelocityInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        VelocityProperties = (erlang:get({VelocityInterfaceCompositeInterface, '$class'})):getVelocityProperties(VelocityInterfaceCompositeInterface),
        erlang:put({This, xTotalDistance}, (erlang:get({This, xTotalDistance}) + (fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):getScaled(Target_N66763) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties)))).

changeDirectionIfReachedPacingAreaMax(This) ->
        MathUtil = 'MathUtil':getInstance(),
        TotalDistance = (erlang:get({MathUtil, '$class'})):abs(MathUtil, erlang:get({This, xTotalDistance})),
        case (TotalDistance > erlang:get({This, currentDistance})) of
            true ->
            (erlang:get({This, '$class'})):nextDirection(This);
            false -> ok
        end.

nextDirection(This) ->
        case (erlang:get({This, lastKeyDirection}) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
            true ->
            erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))),
            erlang:put({This, lastKeyDirection}, erlang:get({This, keyDirection})),
            erlang:put({This, xTotalDistance}, 0);
            false ->
            case (erlang:get({This, lastKeyDirection}) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
            true ->
            erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))),
            erlang:put({This, lastKeyDirection}, erlang:get({This, keyDirection})),
            erlang:put({This, xTotalDistance}, 0);
            false -> ok
        end
        end.

disable(This) ->
        ok.

