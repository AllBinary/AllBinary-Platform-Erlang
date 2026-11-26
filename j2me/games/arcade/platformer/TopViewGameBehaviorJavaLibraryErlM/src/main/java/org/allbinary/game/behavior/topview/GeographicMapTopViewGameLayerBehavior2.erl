% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.behavior.topview
% import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.physics.acceleration.GravityUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

-module('GeographicMapTopViewGameLayerBehavior2').
-allbinary_package('org.allbinary.game.behavior.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapTopViewLayerBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapTopViewLayerBehavior', Function, Arguments).

init_fields(This) ->
    erlang:put({This, gravityUtil}, 'GravityUtil':getInstance()),
    erlang:put({This, geographicMapBehavior}, 'MultiGeographicMapBehavior':new()),
    allbinary_java:init_field(This, autoStepBlocks, false),
    allbinary_java:init_field(This, offsetY, 0),
    erlang:put({This, previousGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    ok.


new(MaxGravityActionIndex, AutoStepBlocks, OffsetY) when is_integer(MaxGravityActionIndex), is_boolean(AutoStepBlocks), is_integer(OffsetY) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxGravityActionIndex, AutoStepBlocks, OffsetY),
    This.

'$init'(This, MaxGravityActionIndex, AutoStepBlocks, OffsetY) when is_integer(MaxGravityActionIndex), is_boolean(AutoStepBlocks), is_integer(OffsetY) ->
        'GeographicMapTopViewLayerBehavior':'$init'(This, MaxGravityActionIndex),
        init_fields(This),
        erlang:put({This, autoStepBlocks}, AutoStepBlocks),
        erlang:put({This, offsetY}, OffsetY).

% throws Exception
gravity(This, VelocityProperties, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):getCellTypeAt(Target_N66347, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) end)(erlang:get({This, geographicMapBehavior})),
            HasSolidBlock = (erlang:get({This, '$class'})):hasSolidBlock(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray),
            case (not HasSolidBlock) of
                true ->
                (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):process(Target_N66481, VelocityProperties, erlang:get({erlang:get({This, gravityUtil}), 'GAME_GRAVITY_VELOCITY'})) end)(erlang:get({This, gravityUtil})),
                (erlang:get({VelocityProperties, '$class'})):limitXYToForwardAndReverseMaxVelocity(VelocityProperties),
                (erlang:get({This, '$class'})):gravity(This);
                false ->
                ok
            end;
            false -> ok
        end;
gravity(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':gravity(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getPositionTopLeft(This, GeographicMapInterfaceArray, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        XCellPosition = ((erlang:get({Layer, '$class'})):getXP(Layer) + (-X)),
        YCellPosition = ((erlang:get({Layer, '$class'})):getYP(Layer) + (-Y)),
        (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):getCellPositionAtXYNoThrow(Target_N66867, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getPositionTopLeft(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':getPositionTopLeft(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getPositionTopRight(This, GeographicMapInterfaceArray, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        XCellPosition = (((erlang:get({Layer, '$class'})):getXP(Layer) + (-X)) + (erlang:get({Layer, '$class'})):getWidth(Layer)),
        YCellPosition = ((erlang:get({Layer, '$class'})):getYP(Layer) + (-Y)),
        (fun(Target_N67204) -> (erlang:get({Target_N67204, '$class'})):getCellPositionAtXYNoThrow(Target_N67204, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getPositionTopRight(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':getPositionTopRight(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getPositionBottomLeft(This, GeographicMapInterfaceArray, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        XCellPosition = ((erlang:get({Layer, '$class'})):getXP(Layer) + (-X)),
        YCellPosition = (((erlang:get({Layer, '$class'})):getYP(Layer) + (-Y)) + (erlang:get({Layer, '$class'})):getHeight(Layer)),
        (fun(Target_N67541) -> (erlang:get({Target_N67541, '$class'})):getCellPositionAtXYNoThrow(Target_N67541, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getPositionBottomLeft(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':getPositionBottomLeft(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getPositionBottomRight(This, GeographicMapInterfaceArray, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        XCellPosition = (((erlang:get({Layer, '$class'})):getXP(Layer) + (-X)) + (erlang:get({Layer, '$class'})):getWidth(Layer)),
        YCellPosition = (((erlang:get({Layer, '$class'})):getYP(Layer) + (-Y)) + (erlang:get({Layer, '$class'})):getHeight(Layer)),
        (fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):getCellPositionAtXYNoThrow(Target_N67899, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getPositionBottomRight(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':getPositionBottomRight(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getLeftPosition(This, GeographicMapInterfaceArray, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        XCellPosition = (erlang:get({Layer, '$class'})):getXP(Layer),
        YCellPosition = ((erlang:get({Layer, '$class'})):getYP(Layer) + (erlang:get({Layer, '$class'})):getHeight(Layer)),
        (fun(Target_N68196) -> (erlang:get({Target_N68196, '$class'})):getCellPositionAtXYNoThrow(Target_N68196, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getLeftPosition(This, Argument1, Argument2) ->
    'GeographicMapTopViewLayerBehavior':getLeftPosition(This, Argument1, Argument2).

% throws Exception
getRightPosition(This, GeographicMapInterfaceArray, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        XCellPosition = ((erlang:get({Layer, '$class'})):getXP(Layer) + (erlang:get({Layer, '$class'})):getWidth(Layer)),
        YCellPosition = ((erlang:get({Layer, '$class'})):getYP(Layer) + (erlang:get({Layer, '$class'})):getHeight(Layer)),
        (fun(Target_N68474) -> (erlang:get({Target_N68474, '$class'})):getCellPositionAtXYNoThrow(Target_N68474, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getRightPosition(This, Argument1, Argument2) ->
    'GeographicMapTopViewLayerBehavior':getRightPosition(This, Argument1, Argument2).

% throws Exception
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        try
        erlang:put({local, ?MODULE, 'N68607', geographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        TopLeftGeographicMapCellPosition = (erlang:get({This, '$class'})):getPositionTopLeft(This, GeographicMapInterfaceArray, Layer, X, Y),
        erlang:put({local, ?MODULE, 'N68607', geographicMapCellPosition}, (erlang:get({This, '$class'})):getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, TopLeftGeographicMapCellPosition, VelocityProperties, Layer)),
        case (erlang:get({local, ?MODULE, 'N68607', geographicMapCellPosition}) =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))});
            false -> ok
        end,
        TopRightGeographicMapCellPosition = (erlang:get({This, '$class'})):getPositionTopRight(This, GeographicMapInterfaceArray, Layer, X, Y),
        erlang:put({local, ?MODULE, 'N68607', geographicMapCellPosition}, (erlang:get({This, '$class'})):getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, TopRightGeographicMapCellPosition, VelocityProperties, Layer)),
        case (erlang:get({local, ?MODULE, 'N68607', geographicMapCellPosition}) =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))});
            false -> ok
        end,
        BottomLeftGeographicMapCellPosition = (erlang:get({This, '$class'})):getPositionBottomLeft(This, GeographicMapInterfaceArray, Layer, X, Y),
        erlang:put({local, ?MODULE, 'N68607', geographicMapCellPosition}, (erlang:get({This, '$class'})):getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, BottomLeftGeographicMapCellPosition, VelocityProperties, Layer)),
        case (erlang:get({local, ?MODULE, 'N68607', geographicMapCellPosition}) =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))});
            false -> ok
        end,
        BottomRightGeographicMapCellPosition = (erlang:get({This, '$class'})):getPositionBottomRight(This, GeographicMapInterfaceArray, Layer, X, Y),
        erlang:put({local, ?MODULE, 'N68607', geographicMapCellPosition}, (erlang:get({This, '$class'})):getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, BottomRightGeographicMapCellPosition, VelocityProperties, Layer)),
        case (erlang:get({local, ?MODULE, 'N68607', geographicMapCellPosition}) =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            ok;
            false ->
            ok
        end,
        erlang:get({local, ?MODULE, 'N68607', geographicMapCellPosition})
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GeographicMapTopViewLayerBehavior':getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        try
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            PossibleStepGeographicMapCellPosition = GeographicMapCellPosition,
            TiledLayer = (fun(Target_N69799) -> (erlang:get({Target_N69799, '$class'})):getAllBinaryTiledLayer(Target_N69799) end)(array:get(0, GeographicMapInterfaceArray)),
            case (((((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getColumn(PossibleStepGeographicMapCellPosition) > 0) andalso ((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getRow(PossibleStepGeographicMapCellPosition) > 0)) andalso ((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getColumn(PossibleStepGeographicMapCellPosition) < (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer))) andalso ((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getRow(PossibleStepGeographicMapCellPosition) < (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer))) of
                true ->
                (fun(Target_N69993) -> (erlang:get({Target_N69993, '$class'})):getCellTypeAt(Target_N69993, GeographicMapInterfaceArray, GeographicMapCellTypeArray, PossibleStepGeographicMapCellPosition) end)(erlang:get({This, geographicMapBehavior})),
                HasSolidBlock = (erlang:get({This, '$class'})):hasSolidBlock(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray),
                HasOffMap = (erlang:get({This, '$class'})):isOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray),
                case (HasSolidBlock orelse HasOffMap) of
                    true ->
                    erlang:put({This, previousGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
                    throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))});
                    false ->
                    erlang:put({This, previousGeographicMapCellPosition}, PossibleStepGeographicMapCellPosition),
                    throw({'$return', PossibleStepGeographicMapCellPosition})
                end;
                false -> ok
            end;
            false ->
            ok
        end,
        erlang:put({This, previousGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GeographicMapTopViewLayerBehavior':getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
moveAndLand(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            TopViewCharacterInterface = (Layer),
            (erlang:get({TopViewCharacterInterface, '$class'})):terrainMove(TopViewCharacterInterface, GeographicMapInterfaceArray, GeographicMapCellTypeArray, X, Y);
            false ->
            ok
        end;
moveAndLand(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'GeographicMapTopViewLayerBehavior':moveAndLand(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

% throws Exception
move(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        try
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y),
        (erlang:get({This, '$class'})):moveAndLand(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer, X, Y),
        case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
move(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GeographicMapTopViewLayerBehavior':move(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
left(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getLeftPosition(This, GeographicMapInterfaceArray, Layer),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            PossibleStepGeographicMapCellPosition = (fun(Target_N71499) -> (erlang:get({Target_N71499, '$class'})):getAt(Target_N71499, (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) - 1)) end)((fun(Target_N71506) -> (erlang:get({Target_N71506, '$class'})):getGeographicMapCellPositionFactory(Target_N71506) end)(array:get(0, GeographicMapInterfaceArray))),
            (fun(Target_N71594) -> (erlang:get({Target_N71594, '$class'})):getCellTypeAt(Target_N71594, GeographicMapInterfaceArray, GeographicMapCellTypeArray, PossibleStepGeographicMapCellPosition) end)(erlang:get({This, geographicMapBehavior})),
            HasSolidBlock = (erlang:get({This, '$class'})):hasSolidBlock(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray),
            case HasSolidBlock of
                true ->
                case erlang:get({This, autoStepBlocks}) of
                    true ->
                    erlang:put({local, ?MODULE, 'N71372', topViewCharacterInterface}, (Layer)),
                    (fun(Target_N71924) -> (erlang:get({Target_N71924, '$class'})):leftp(Target_N71924) end)(erlang:get({local, ?MODULE, 'N71372', topViewCharacterInterface}));
                    false ->
                    (fun(Target_N71824) -> (erlang:get({Target_N71824, '$class'})):setint(Target_N71824, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties))
                end;
                false ->
                erlang:put({local, ?MODULE, 'N71372', topViewCharacterInterface}, (Layer)),
                (fun(Target_N71778) -> (erlang:get({Target_N71778, '$class'})):leftp(Target_N71778) end)(erlang:get({local, ?MODULE, 'N71372', topViewCharacterInterface}))
            end;
            false -> ok
        end;
left(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':left(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
right(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getRightPosition(This, GeographicMapInterfaceArray, Layer),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            PossibleStepGeographicMapCellPosition = (fun(Target_N72225) -> (erlang:get({Target_N72225, '$class'})):getAt(Target_N72225, (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) - 1)) end)((fun(Target_N72232) -> (erlang:get({Target_N72232, '$class'})):getGeographicMapCellPositionFactory(Target_N72232) end)(array:get(0, GeographicMapInterfaceArray))),
            (fun(Target_N72320) -> (erlang:get({Target_N72320, '$class'})):getCellTypeAt(Target_N72320, GeographicMapInterfaceArray, GeographicMapCellTypeArray, PossibleStepGeographicMapCellPosition) end)(erlang:get({This, geographicMapBehavior})),
            HasSolidBlock = (erlang:get({This, '$class'})):hasSolidBlock(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray),
            case HasSolidBlock of
                true ->
                case erlang:get({This, autoStepBlocks}) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72098', topViewCharacterInterface}, (Layer)),
                    (fun(Target_N72650) -> (erlang:get({Target_N72650, '$class'})):rightp(Target_N72650) end)(erlang:get({local, ?MODULE, 'N72098', topViewCharacterInterface}));
                    false ->
                    (fun(Target_N72550) -> (erlang:get({Target_N72550, '$class'})):setint(Target_N72550, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties))
                end;
                false ->
                erlang:put({local, ?MODULE, 'N72098', topViewCharacterInterface}, (Layer)),
                (fun(Target_N72504) -> (erlang:get({Target_N72504, '$class'})):rightp(Target_N72504) end)(erlang:get({local, ?MODULE, 'N72098', topViewCharacterInterface}))
            end;
            false -> ok
        end;
right(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':right(This, Argument1, Argument2, Argument3, Argument4).

