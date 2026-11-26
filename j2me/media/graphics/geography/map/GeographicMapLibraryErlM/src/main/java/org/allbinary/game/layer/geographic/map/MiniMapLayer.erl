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
% import org.allbinary.graphics.Rectangle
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
    allbinary_java:init_field(This, geographicMapCellPositionFactory, undefined),
    allbinary_java:init_field(This, list, undefined),
    allbinary_java:init_field(This, basicColorList, undefined),
    allbinary_java:init_field(This, positionList, undefined),
    allbinary_java:init_field(This, animationInterface, undefined),
    ok.


new(GeographicMapInterface, ViewPosition) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface, ViewPosition),
    This.

'$init'(This, GeographicMapInterface, ViewPosition) ->
        'AllBinaryLayer':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 'Rectangle':new((fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):createXY(Target_N66610, 0, (erlang:get({ViewPosition, '$class'})):getY(ViewPosition)) end)('PointFactory':getInstance()), (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):getWidth(Target_N66657) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)), (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):getHeight(Target_N66681) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface))), ViewPosition),
        init_fields(This),
        erlang:put({This, allBinaryTiledLayer}, (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)),
        erlang:put({This, geographicMapCellPositionFactory}, (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface)),
        erlang:put({This, animationInterface}, 'CircleFilledAnimation':new((fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):getCellWidth(Target_N66824) end)(erlang:get({This, allBinaryTiledLayer})), (fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):getCellHeight(Target_N66843) end)(erlang:get({This, allBinaryTiledLayer})), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
        erlang:put({This, list}, 'BasicArrayListD':new()),
        erlang:put({This, basicColorList}, 'BasicArrayListD':new()),
        erlang:put({This, positionList}, 'BasicArrayListD':new()),
        (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):addListener(Target_N66993, This) end)('GeographicMapCellPositionEventHandler':getInstance()),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        (fun(Target_N67120) -> (erlang:get({Target_N67120, '$class'})):setPosition(Target_N67120, erlang:get({This, x}), erlang:get({This, y}), erlang:get({This, z})) end)(erlang:get({This, allBinaryTiledLayer})).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onRemoveGeographicMapCellPositionEvent(This, GeographicMapCellPositionEvent) ->
        ColorCompositeInterface = (erlang:get({GeographicMapCellPositionEvent, '$class'})):getSource(GeographicMapCellPositionEvent),
        Index = (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):indexOf(Target_N67405, ColorCompositeInterface) end)(erlang:get({This, list})),
        case (Index >= 0) of
            true ->
            (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):removeAt(Target_N67475, Index) end)(erlang:get({This, list})),
            (fun(Target_N67509) -> (erlang:get({Target_N67509, '$class'})):removeAt(Target_N67509, Index) end)(erlang:get({This, basicColorList})),
            (fun(Target_N67543) -> (erlang:get({Target_N67543, '$class'})):removeAt(Target_N67543, Index) end)(erlang:get({This, positionList}));
            false -> ok
        end.

% throws Exception
onGeographicMapCellPositionEvent(This, GeographicMapCellPositionEvent) ->
        ColorCompositeInterface = (erlang:get({GeographicMapCellPositionEvent, '$class'})):getSource(GeographicMapCellPositionEvent),
        erlang:put({local, ?MODULE, 'N67647', layerIndex}, (-1)),
        Size = (fun(Target_N67764) -> (erlang:get({Target_N67764, '$class'})):size(Target_N67764) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N67647', nextColorCompositeInterface}, undefined),
        try lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67647', nextColorCompositeInterface}, (fun(Target_N67848) -> (erlang:get({Target_N67848, '$class'})):get(Target_N67848, Index) end)(erlang:get({This, list}))),
            case (erlang:get({local, ?MODULE, 'N67647', nextColorCompositeInterface}) =:= ColorCompositeInterface) of
                true ->
                erlang:put({local, ?MODULE, 'N67647', layerIndex}, Index),
                throw('$break');
                false -> ok
            end
        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
        GeographicMapCellPosition = (fun(Target_N68033) -> (erlang:get({Target_N68033, '$class'})):getInstance(Target_N68033, (erlang:get({GeographicMapCellPositionEvent, '$class'})):getGeographicMapCellPosition(GeographicMapCellPositionEvent)) end)(erlang:get({This, geographicMapCellPositionFactory})),
        Point = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
        case (erlang:get({local, ?MODULE, 'N67647', layerIndex}) =:= (-1)) of
            true ->
            (fun(Target_N68216) -> (erlang:get({Target_N68216, '$class'})):add(Target_N68216, ColorCompositeInterface) end)(erlang:get({This, list})),
            BasicColor = (erlang:get({ColorCompositeInterface, '$class'})):getBasicColorP(ColorCompositeInterface),
            (fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):add(Target_N68293, BasicColor) end)(erlang:get({This, basicColorList})),
            (fun(Target_N68327) -> (erlang:get({Target_N68327, '$class'})):add(Target_N68327, Point) end)(erlang:get({This, positionList})),
            erlang:put({local, ?MODULE, 'N67647', layerIndex}, ((fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):size(Target_N68377) end)(erlang:get({This, basicColorList})) - 1));
            false ->
            (fun(Target_N68163) -> (erlang:get({Target_N68163, '$class'})):set(Target_N68163, erlang:get({local, ?MODULE, 'N67647', layerIndex}), Point) end)(erlang:get({This, positionList}))
        end.

paintDots(This, Graphics) ->
        LocalPositionList = erlang:get({This, positionList}),
        LocalBasicColorList = erlang:get({This, basicColorList}),
        Length = (erlang:get({LocalPositionList, '$class'})):size(LocalPositionList),
        erlang:put({local, ?MODULE, 'N68476', point}, undefined),
        erlang:put({local, ?MODULE, 'N68476', basicColor}, undefined),
        erlang:put({local, ?MODULE, 'N68476', index}, Length),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68476', index}, erlang:get({local, ?MODULE, 'N68476', index}) - 1), erlang:get({local, ?MODULE, 'N68476', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N68476', point}, (erlang:get({LocalPositionList, '$class'})):get(LocalPositionList, erlang:get({local, ?MODULE, 'N68476', index}))),
            erlang:put({local, ?MODULE, 'N68476', basicColor}, (erlang:get({LocalBasicColorList, '$class'})):get(LocalBasicColorList, erlang:get({local, ?MODULE, 'N68476', index}))),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N68818) -> (erlang:get({Target_N68818, '$class'})):intValue(Target_N68818) end)(erlang:get({local, ?MODULE, 'N68476', basicColor}))),
            (fun(Target_N68840) -> (erlang:get({Target_N68840, '$class'})):setBasicColorP(Target_N68840, erlang:get({local, ?MODULE, 'N68476', basicColor})) end)(erlang:get({This, animationInterface})),
            (fun(Target_N68878) -> (erlang:get({Target_N68878, '$class'})):paintXY(Target_N68878, Graphics, ((fun(Target_N68910) -> (erlang:get({Target_N68910, '$class'})):getX(Target_N68910) end)(erlang:get({local, ?MODULE, 'N68476', point})) + erlang:get({This, x})), ((fun(Target_N68946) -> (erlang:get({Target_N68946, '$class'})):getY(Target_N68946) end)(erlang:get({local, ?MODULE, 'N68476', point})) + erlang:get({This, y}))) end)(erlang:get({This, animationInterface})),
            Loop();
        false -> ok end end)().

paint(This, Graphics) ->
        (fun(Target_N69088) -> (erlang:get({Target_N69088, '$class'})):paint(Target_N69088, Graphics) end)(erlang:get({This, allBinaryTiledLayer})),
        (erlang:get({This, '$class'})):paintDots(This, Graphics).

