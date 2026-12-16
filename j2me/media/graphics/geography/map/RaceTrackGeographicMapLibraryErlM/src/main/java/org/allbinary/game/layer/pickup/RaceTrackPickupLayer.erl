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
% package org.allbinary.game.layer.pickup
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.view.TileLayerPositionIntoViewPosition
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.event.ViewPositionEventHandler

-module('RaceTrackPickupLayer').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PickupLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PickupLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "RaceTrackPickupLayer"),
    ok.

init_fields(This) ->
    erlang:put({This, 'viewPositionEventHandler_pRaceTrackPickupLayer'}, 'ViewPositionEventHandler':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'PickupLayer':'$init'(This, erlang:get(allbinary_java:static_key('RaceTrackPickupLayer', 'NAME')), erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), 0, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')), (fun(Target_N65980) -> (erlang:get({Target_N65980, '$class'})):getInstance(Target_N65980, 0) end)('NullAnimationFactory':getFactoryInstance()), 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), 0, 0), 'TileLayerPositionIntoViewPosition':new()),
        init_fields(This).

setTiledLayer(This, TiledLayer) ->
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        (erlang:get({ViewPosition, '$class'})):setTiledLayer(ViewPosition, TiledLayer),
        (fun(Target_N66247) -> (erlang:get({Target_N66247, '$class'})):addListener(Target_N66247, This) end)(erlang:get({This, 'viewPositionEventHandler_pRaceTrackPickupLayer'})).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        'PickupLayer':setDestroyed(This, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):removeListener(Target_N66378, This) end)(erlang:get({This, 'viewPositionEventHandler_pRaceTrackPickupLayer'}));
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'PickupLayer':setDestroyed(This, Argument1).

