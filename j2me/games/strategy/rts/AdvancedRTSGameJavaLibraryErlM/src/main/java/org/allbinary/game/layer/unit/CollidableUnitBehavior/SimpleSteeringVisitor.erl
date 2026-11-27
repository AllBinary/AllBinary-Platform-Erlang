% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.unit.CollidableUnitBehavior
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.layer.SteeringVisitor
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.CollidableRTSBehavior
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.TiledLayerUtil
% import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.string.CommonStrings
% import org.allbinary.game.layer.unit.CollidableUnitBehavior

-module('SimpleSteeringVisitor').
-allbinary_package('org.allbinary.game.layer.unit.CollidableUnitBehavior').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SteeringVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SteeringVisitor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


visit(This, AnyType) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            OwnerLayer = AnyType,
            case ((fun(Target_N66331) -> (erlang:get({Target_N66331, '$class'})):size(Target_N66331) end)((erlang:get({This, '$class'})):getList(This)) > 0) of
                true ->
                AllbinaryLayer = (fun(Target_N66381) -> (erlang:get({Target_N66381, '$class'})):get(Target_N66381, 0) end)((erlang:get({This, '$class'})):getList(This)),
                Clear = (fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):steer(Target_N66447, OwnerLayer, AllbinaryLayer) end)(erlang:get({This, jouter})),
                case Clear of
                    true ->
                    (fun(Target_N66513) -> (erlang:get({Target_N66513, '$class'})):clear(Target_N66513) end)((erlang:get({This, '$class'})):getList(This)),
                    throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})});
                    false -> ok
                end,
                throw({'$return', erlang:get({'BooleanFactory':getInstance(), 'TRUE'})});
                false -> ok
            end,
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, "visit", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    'SteeringVisitor':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

