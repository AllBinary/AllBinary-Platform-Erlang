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
% package org.allbinary.game.ag.layer.pickup
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
% import org.allbinary.game.layer.pickup.PickupLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.tick.TickableInterface
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.view.ViewPosition

-module('FallingPickupLayer').
-allbinary_package('org.allbinary.game.ag.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TickableInterface
-allbinary_super(['PickupLayer']).
-allbinary_implements(['TickableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PickupLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "FallingPickupLayer"),
    ok.

init_fields(This) ->
    ok.


new(RemoteInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo),
    This.

'$init'(This, RemoteInfo) ->
        'PickupLayer':'$init'(This, erlang:get(allbinary_java:static_key('FallingPickupLayer', 'NAME')), RemoteInfo, 0, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')), (fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):getInstance(Target_N65976, 0) end)('NullAnimationFactory':getFactoryInstance()), 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), 0, 0), 'ViewPosition':getInstanceD()),
        init_fields(This).

processTick(This, AllBinaryLayerManager) ->
        (erlang:get({This, '$class'})):setPosition(This, erlang:get({This, x}), (erlang:get({This, y}) + 1), erlang:get({This, z})).

implmentsTickableInterface(This) ->
        true.

