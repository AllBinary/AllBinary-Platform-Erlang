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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface
% import org.allbinary.layer.AllBinaryLayer

-module('GeographicMapCellPositionTracking').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'previousGeographicMapCellPosition_pGeographicMapCellPositionTracking'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'newGeographicMapCellPosition_pGeographicMapCellPositionTracking'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'currentCellType_pGeographicMapCellPositionTracking'}, erlang:get(allbinary_java:static_key('GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'))),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getCurrentOverCellType(This, GeographicMap) ->
        GeographicMapCellPosition = erlang:get({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'}),
        case (GeographicMapCellPosition =/= erlang:get({This, 'previousGeographicMapCellPosition_pGeographicMapCellPositionTracking'})) of
            true ->
            erlang:put({This, 'currentCellType_pGeographicMapCellPositionTracking'}, (erlang:get({GeographicMap, '$class'})):getCellTypeAt(GeographicMap, GeographicMapCellPosition));
            false -> ok
        end,
        erlang:get({This, 'currentCellType_pGeographicMapCellPositionTracking'}).

% throws Exception
updateStart(This, GameCanvasInterface, Layer) ->
        try
        case (GameCanvasInterface =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            GeographicMapCompositeInterface = (erlang:get({GameCanvasInterface, '$class'})):getLayerManager(GameCanvasInterface),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            erlang:put({This, 'newGeographicMapCellPosition_pGeographicMapCellPositionTracking'}, (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, ((erlang:get({Layer, '$class'})):getXP(Layer) + (erlang:get({Layer, '$class'})):getHalfWidth(Layer)), ((erlang:get({Layer, '$class'})):getYP(Layer) + (erlang:get({Layer, '$class'})):getHalfHeight(Layer)))),
            case (erlang:get({This, 'newGeographicMapCellPosition_pGeographicMapCellPositionTracking'}) =/= erlang:get({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'})) of
                true ->
                erlang:put({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'}, erlang:get({This, 'newGeographicMapCellPosition_pGeographicMapCellPositionTracking'})),
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateEnd(This) ->
        try
        case (erlang:get({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'}) =/= erlang:get({This, 'previousGeographicMapCellPosition_pGeographicMapCellPositionTracking'})) of
            true ->
            erlang:put({This, 'previousGeographicMapCellPosition_pGeographicMapCellPositionTracking'}, erlang:get({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'})),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getPreviousGeographicMapCellPosition(This) ->
        erlang:get({This, 'previousGeographicMapCellPosition_pGeographicMapCellPositionTracking'}).

getCurrentGeographicMapCellPosition(This) ->
        erlang:get({This, 'currentGeographicMapCellPosition_pGeographicMapCellPositionTracking'}).

