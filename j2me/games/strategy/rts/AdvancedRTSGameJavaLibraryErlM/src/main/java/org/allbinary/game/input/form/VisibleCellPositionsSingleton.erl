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
% package org.allbinary.game.input.form
% import javax.microedition.lcdui.game.SimpleTiledLayer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.building.event.BuildingEventListenerInterface
% import org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.graphics.CellPosition
% import org.allbinary.layer.event.ScrollMapEvent
% import org.allbinary.layer.event.ScrollMapEventHandler
% import org.allbinary.layer.event.ScrollMapEventListenerInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings

-module('VisibleCellPositionsSingleton').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BuildingEventListenerInterface
% implements ScrollMapEventListenerInterface
-allbinary_implements(['BuildingEventListenerInterface', 'ScrollMapEventListenerInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'VisibleCellPositionsSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, stationaryVisibleCellPositions}, erlang:get({'NullUtil':getInstance(), 'NULL_SHORT_ARRAY_ARRAY'})),
    erlang:put({This, visibleCellPositions}, erlang:get({'NullUtil':getInstance(), 'NULL_SHORT_ARRAY_ARRAY'})),
    erlang:put({This, currentlyVisibleCellPositions}, erlang:get({'NullUtil':getInstance(), 'NULL_SHORT_ARRAY_ARRAY'})),
    erlang:put({This, 'ALL_VISIBLE_TILEDLAYER'}, 'SimpleTiledLayer':new(0, 0, 0, 0)),
    erlang:put({This, simpleTiledLayer}, erlang:get({This, 'ALL_VISIBLE_TILEDLAYER'})),
    erlang:put({This, paintSimpleTiledLayer}, erlang:get({This, 'ALL_VISIBLE_TILEDLAYER'})),
    allbinary_java:init_field(This, currentIndex, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('VisibleCellPositionsSingleton', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):addListenerInterface(Target_N66514, This) end)('LocalPlayerBuildingEventHandler':getInstance()),
        (fun(Target_N66548) -> (erlang:get({Target_N66548, '$class'})):addListenerInterface(Target_N66548, This) end)('ScrollMapEventHandler':getInstance()).

init(This, SimpleTiledLayer) ->
        erlang:put({This, paintSimpleTiledLayer}, erlang:get({This, 'ALL_VISIBLE_TILEDLAYER'})),
        erlang:put({This, currentIndex}, 0),
        Rows = (erlang:get({SimpleTiledLayer, '$class'})):getRows(SimpleTiledLayer),
        Columns = (erlang:get({SimpleTiledLayer, '$class'})):getColumns(SimpleTiledLayer),
        erlang:put({This, stationaryVisibleCellPositions}, array:new(Rows, {default, array:new(Columns, {default, 0})})),
        erlang:put({This, visibleCellPositions}, array:new(Rows, {default, array:new(Columns, {default, 0})})),
        erlang:put({This, currentlyVisibleCellPositions}, array:new(Rows, {default, array:new(Columns, {default, 0})})),
        (erlang:get({This, '$class'})):setSimpleTiledLayer(This, SimpleTiledLayer).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onBuildingEvent(This, Event) ->
        erlang:put({This, paintSimpleTiledLayer}, erlang:get({This, simpleTiledLayer})).

% throws Exception
onMoveEvent(This, ScrollMapEvent) ->
        (erlang:get({This, '$class'})):move(This, (erlang:get({ScrollMapEvent, '$class'})):getDx(ScrollMapEvent), (erlang:get({ScrollMapEvent, '$class'})):getDy(ScrollMapEvent)).

addStationaryCellPositions(This, List) ->
        lists:foreach(fun(Index) ->
            CellPosition = (erlang:get({List, '$class'})):get(List, Index),
            erlang:put({This, stationaryVisibleCellPositions}, array:set((erlang:get({CellPosition, '$class'})):getRow(CellPosition), array:set((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, stationaryVisibleCellPositions}))) + 1, array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, stationaryVisibleCellPositions}))), erlang:get({This, stationaryVisibleCellPositions})))
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

removeStationaryCellPositions(This, List) ->
        lists:foreach(fun(Index) ->
            CellPosition = (erlang:get({List, '$class'})):get(List, Index),
            erlang:put({This, stationaryVisibleCellPositions}, array:set((erlang:get({CellPosition, '$class'})):getRow(CellPosition), array:set((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, stationaryVisibleCellPositions}))) - 1, array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, stationaryVisibleCellPositions}))), erlang:get({This, stationaryVisibleCellPositions})))
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

update(This) ->
        case (erlang:get({This, currentIndex}) =:= 0) of
            true ->
            Temp = erlang:get({This, currentlyVisibleCellPositions}),
            erlang:put({This, currentlyVisibleCellPositions}, erlang:get({This, visibleCellPositions})),
            erlang:put({This, visibleCellPositions}, Temp),
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    erlang:put({This, visibleCellPositions}, array:set(Index, array:set(Index2, array:get(Index2, array:get(Index, erlang:get({This, stationaryVisibleCellPositions}))), array:get(Index, erlang:get({This, visibleCellPositions}))), erlang:get({This, visibleCellPositions})))
                end, lists:seq((array:size(array:get(0, erlang:get({This, visibleCellPositions}))) - 1), 0, -1))
            end, lists:seq((array:size(erlang:get({This, visibleCellPositions})) - 1), 0, -1));
            false -> ok
        end,
        erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) + 1),
        case (erlang:get({This, currentIndex}) > 10) of
            true ->
            erlang:put({This, currentIndex}, 0);
            false -> ok
        end.

shouldProcess(This) ->
        try
        case (erlang:get({This, currentIndex}) =:= 0) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addCellPositions(This, List) ->
        lists:foreach(fun(Index) ->
            CellPosition = (erlang:get({List, '$class'})):get(List, Index),
            erlang:put({This, visibleCellPositions}, array:set((erlang:get({CellPosition, '$class'})):getRow(CellPosition), array:set((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, visibleCellPositions}))) + 1, array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, visibleCellPositions}))), erlang:get({This, visibleCellPositions})))
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

isVisible(This, CellPosition) ->
        try
        case (array:get((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), erlang:get({This, visibleCellPositions}))) > 0) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

move(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        (fun(Target_N68820) -> (erlang:get({Target_N68820, '$class'})):moveDXY(Target_N68820, Dx, Dy) end)((erlang:get({This, '$class'})):getSimpleTiledLayer(This)).

paint(This, Graphics) ->
        (fun(Target_N68920) -> (erlang:get({Target_N68920, '$class'})):paint(Target_N68920, Graphics, erlang:get({This, currentlyVisibleCellPositions})) end)(erlang:get({This, paintSimpleTiledLayer})).

setSimpleTiledLayer(This, SimpleTiledLayer) ->
        erlang:put({This, simpleTiledLayer}, SimpleTiledLayer).

getSimpleTiledLayer(This) ->
        erlang:get({This, simpleTiledLayer}).

