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
% package org.allbinary.game.layer.geographic.map
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.animation.vector.CircleFilledAnimation
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.ColorCompositeInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent
% import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler
% import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface
% import org.allbinary.view.ViewPositionBase

-module('MiniMapLayer').
-allbinary_package('org.allbinary.game.layer.geographic.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GeographicMapCellPositionEventListenerInterface
-allbinary_super(['AllBinaryLayer']).
-allbinary_implements(['GeographicMapCellPositionEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, allBinaryTiledLayer, undefined),
    allbinary_java:init_field(This, 'geographicMapCellPositionFactory_pMiniMapLayer', undefined),
    allbinary_java:init_field(This, 'list_pMiniMapLayer', undefined),
    allbinary_java:init_field(This, 'basicColorList_pMiniMapLayer', undefined),
    allbinary_java:init_field(This, 'positionList_pMiniMapLayer', undefined),
    allbinary_java:init_field(This, 'animationInterface_pMiniMapLayer', undefined),
    ok.


new(GeographicMapInterface, ViewPosition) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface, ViewPosition),
    This.

'$init'(This, GeographicMapInterface, ViewPosition) ->
        'AllBinaryLayer':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 'GameRectangle':new((fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):createXY(Target_N66612, 0, (erlang:get({ViewPosition, '$class'})):getY(ViewPosition)) end)('PointFactory':getInstance()), (fun(Target_N66659) -> (erlang:get({Target_N66659, '$class'})):getWidth(Target_N66659) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)), (fun(Target_N66683) -> (erlang:get({Target_N66683, '$class'})):getHeight(Target_N66683) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface))), ViewPosition),
        init_fields(This),
        erlang:put({This, allBinaryTiledLayer}, (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)),
        erlang:put({This, 'geographicMapCellPositionFactory_pMiniMapLayer'}, (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface)),
        erlang:put({This, 'animationInterface_pMiniMapLayer'}, 'CircleFilledAnimation':new((fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):getCellWidth(Target_N66826) end)(erlang:get({This, allBinaryTiledLayer})), (fun(Target_N66845) -> (erlang:get({Target_N66845, '$class'})):getCellHeight(Target_N66845) end)(erlang:get({This, allBinaryTiledLayer})), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
        erlang:put({This, 'list_pMiniMapLayer'}, 'BasicArrayListD':new()),
        erlang:put({This, 'basicColorList_pMiniMapLayer'}, 'BasicArrayListD':new()),
        erlang:put({This, 'positionList_pMiniMapLayer'}, 'BasicArrayListD':new()),
        (fun(Target_N66995) -> (erlang:get({Target_N66995, '$class'})):addListener(Target_N66995, This) end)('GeographicMapCellPositionEventHandler':getInstance()),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        (fun(Target_N67122) -> (erlang:get({Target_N67122, '$class'})):setPosition(Target_N67122, erlang:get({This, x}), erlang:get({This, y}), erlang:get({This, z})) end)(erlang:get({This, allBinaryTiledLayer})).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onRemoveGeographicMapCellPositionEvent(This, GeographicMapCellPositionEvent) ->
        ColorCompositeInterface = (erlang:get({GeographicMapCellPositionEvent, '$class'})):getSource(GeographicMapCellPositionEvent),
        Index = (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):indexOf(Target_N67407, ColorCompositeInterface) end)(erlang:get({This, 'list_pMiniMapLayer'})),
        case (Index >= 0) of
            true ->
            (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):removeAt(Target_N67477, Index) end)(erlang:get({This, 'list_pMiniMapLayer'})),
            (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):removeAt(Target_N67511, Index) end)(erlang:get({This, 'basicColorList_pMiniMapLayer'})),
            (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):removeAt(Target_N67545, Index) end)(erlang:get({This, 'positionList_pMiniMapLayer'}));
            false -> ok
        end.

% throws Exception
onGeographicMapCellPositionEvent(This, GeographicMapCellPositionEvent) ->
        ColorCompositeInterface = (erlang:get({GeographicMapCellPositionEvent, '$class'})):getSource(GeographicMapCellPositionEvent),
        erlang:put({local, ?MODULE, 'N67649', layerIndex}, (-1)),
        Size = (fun(Target_N67766) -> (erlang:get({Target_N67766, '$class'})):size(Target_N67766) end)(erlang:get({This, 'list_pMiniMapLayer'})),
        erlang:put({local, ?MODULE, 'N67649', nextColorCompositeInterface}, undefined),
        try lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67649', nextColorCompositeInterface}, (fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):get(Target_N67850, Index) end)(erlang:get({This, 'list_pMiniMapLayer'}))),
            case (erlang:get({local, ?MODULE, 'N67649', nextColorCompositeInterface}) =:= ColorCompositeInterface) of
                true ->
                erlang:put({local, ?MODULE, 'N67649', layerIndex}, Index),
                throw('$break');
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)) catch throw:'$break' -> ok end,
        GeographicMapCellPosition = (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):getInstance(Target_N68035, (erlang:get({GeographicMapCellPositionEvent, '$class'})):getGeographicMapCellPosition(GeographicMapCellPositionEvent)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pMiniMapLayer'})),
        Point = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
        case (erlang:get({local, ?MODULE, 'N67649', layerIndex}) =:= (-1)) of
            true ->
            (fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):add(Target_N68218, ColorCompositeInterface) end)(erlang:get({This, 'list_pMiniMapLayer'})),
            BasicColor = (erlang:get({ColorCompositeInterface, '$class'})):getBasicColorP(ColorCompositeInterface),
            (fun(Target_N68295) -> (erlang:get({Target_N68295, '$class'})):add(Target_N68295, BasicColor) end)(erlang:get({This, 'basicColorList_pMiniMapLayer'})),
            (fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):add(Target_N68329, Point) end)(erlang:get({This, 'positionList_pMiniMapLayer'})),
            erlang:put({local, ?MODULE, 'N67649', layerIndex}, ((fun(Target_N68379) -> (erlang:get({Target_N68379, '$class'})):size(Target_N68379) end)(erlang:get({This, 'basicColorList_pMiniMapLayer'})) - 1));
            false ->
            (fun(Target_N68165) -> (erlang:get({Target_N68165, '$class'})):set(Target_N68165, erlang:get({local, ?MODULE, 'N67649', layerIndex}), Point) end)(erlang:get({This, 'positionList_pMiniMapLayer'}))
        end.

paintDots(This, Graphics) ->
        LocalPositionList = erlang:get({This, 'positionList_pMiniMapLayer'}),
        LocalBasicColorList = erlang:get({This, 'basicColorList_pMiniMapLayer'}),
        Length = (erlang:get({LocalPositionList, '$class'})):size(LocalPositionList),
        erlang:put({local, ?MODULE, 'N68478', point}, undefined),
        erlang:put({local, ?MODULE, 'N68478', basicColor}, undefined),
        erlang:put({local, ?MODULE, 'N68478', index}, Length),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68478', index}, erlang:get({local, ?MODULE, 'N68478', index}) - 1), erlang:get({local, ?MODULE, 'N68478', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N68478', point}, (erlang:get({LocalPositionList, '$class'})):get(LocalPositionList, erlang:get({local, ?MODULE, 'N68478', index}))),
            erlang:put({local, ?MODULE, 'N68478', basicColor}, (erlang:get({LocalBasicColorList, '$class'})):get(LocalBasicColorList, erlang:get({local, ?MODULE, 'N68478', index}))),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N68820) -> (erlang:get({Target_N68820, '$class'})):intValue(Target_N68820) end)(erlang:get({local, ?MODULE, 'N68478', basicColor}))),
            (fun(Target_N68842) -> (erlang:get({Target_N68842, '$class'})):setBasicColorP(Target_N68842, erlang:get({local, ?MODULE, 'N68478', basicColor})) end)(erlang:get({This, 'animationInterface_pMiniMapLayer'})),
            (fun(Target_N68880) -> (erlang:get({Target_N68880, '$class'})):paintXY(Target_N68880, Graphics, ((fun(Target_N68912) -> (erlang:get({Target_N68912, '$class'})):getX(Target_N68912) end)(erlang:get({local, ?MODULE, 'N68478', point})) + erlang:get({This, x})), ((fun(Target_N68948) -> (erlang:get({Target_N68948, '$class'})):getY(Target_N68948) end)(erlang:get({local, ?MODULE, 'N68478', point})) + erlang:get({This, y}))) end)(erlang:get({This, 'animationInterface_pMiniMapLayer'})),
            Loop();
        false -> ok end end)().

paint(This, Graphics) ->
        (fun(Target_N69090) -> (erlang:get({Target_N69090, '$class'})):paint(Target_N69090, Graphics) end)(erlang:get({This, allBinaryTiledLayer})),
        (erlang:get({This, '$class'})):paintDots(This, Graphics).

