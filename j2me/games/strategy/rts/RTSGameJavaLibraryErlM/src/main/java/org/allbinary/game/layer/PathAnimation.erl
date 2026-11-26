% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.util.BasicArrayList

-module('PathAnimation').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, linePathAnimation, undefined),
    allbinary_java:init_field(This, pathFindingLayer, undefined),
    erlang:put({This, allBinaryGameLayerManagerP}, 'AllBinaryGameLayerManager':getNullInstance()),
    erlang:put({This, startColor}, erlang:get({'BasicColorFactory':getInstance(), 'RED'})),
    erlang:put({This, middleColor}, erlang:get({'BasicColorFactory':getInstance(), 'BLUE'})),
    erlang:put({This, endColor}, erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})),
    ok.


new(PathFindingLayer, LinePathAnimation) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PathFindingLayer, LinePathAnimation),
    This.

'$init'(This, PathFindingLayer, LinePathAnimation) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, pathFindingLayer}, PathFindingLayer),
        erlang:put({This, linePathAnimation}, LinePathAnimation).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        erlang:put({This, allBinaryGameLayerManagerP}, AllBinaryGameLayerManager).

% throws Exception
nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
            WaypointBehaviorBase = (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):getWaypointBehavior(Target_N66654) end)(erlang:get({This, pathFindingLayer})),
            case (WaypointBehaviorBase =/= undefined) of
                true ->
                GeographicMapCellHistory = (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentGeographicMapCellHistory(WaypointBehaviorBase),
                List = (erlang:get({GeographicMapCellHistory, '$class'})):getTracked(GeographicMapCellHistory),
                Size = (erlang:get({List, '$class'})):size(List),
                case (Size > 0) of
                    true ->
                    GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
                    GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
                    TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
                    erlang:put({local, ?MODULE, 'N66620', geographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
                    erlang:put({local, ?MODULE, 'N66620', nextPoint}, undefined),
                    erlang:put({local, ?MODULE, 'N66620', point}, undefined),
                    Start = (Size - 2),
                    lists:foreach(fun(Index) ->
                        case (Index =:= Start) of
                            true ->
                            (erlang:get({This, '$class'})):setBasicColorP(This, erlang:get({This, startColor})),
                            (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):setBasicColorP3(Target_N67486, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil}));
                            false ->
                            case (erlang:get({GeographicMapCellHistory, '$class'})):isVisited(GeographicMapCellHistory, erlang:get({local, ?MODULE, 'N66620', geographicMapCellPosition})) of
                            true ->
                            (erlang:get({This, '$class'})):setBasicColorP(This, erlang:get({This, endColor})),
                            (fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):setBasicColorP3(Target_N67389, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil}));
                            false ->
                            (erlang:get({This, '$class'})):setBasicColorP(This, erlang:get({This, middleColor})),
                            (fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):setBasicColorP3(Target_N67297, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil}))
                        end
                        end,
                        erlang:put({local, ?MODULE, 'N66620', geographicMapCellPosition}, (erlang:get({List, '$class'})):get(List, Index)),
                        erlang:put({local, ?MODULE, 'N66620', point}, (fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):getMidPoint(Target_N67613) end)(erlang:get({local, ?MODULE, 'N66620', geographicMapCellPosition}))),
                        erlang:put({local, ?MODULE, 'N66620', geographicMapCellPosition}, (erlang:get({List, '$class'})):get(List, (Index + 1))),
                        erlang:put({local, ?MODULE, 'N66620', nextPoint}, (fun(Target_N67715) -> (erlang:get({Target_N67715, '$class'})):getMidPoint(Target_N67715) end)(erlang:get({local, ?MODULE, 'N66620', geographicMapCellPosition}))),
                        (fun(Target_N67740) -> (erlang:get({Target_N67740, '$class'})):paint(Target_N67740, Graphics, erlang:get({local, ?MODULE, 'N66620', point}), erlang:get({local, ?MODULE, 'N66620', nextPoint}), TiledLayer) end)(erlang:get({This, linePathAnimation}))
                    end, lists:seq(0, (Size - 1) - 1));
                    false -> ok
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):putF(Target_N67891, "Cleared Target", This, erlang:get({'CanvasStrings':getInstance(), 'PAINT'})) end)(erlang:get({This, logUtil}))
        end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

