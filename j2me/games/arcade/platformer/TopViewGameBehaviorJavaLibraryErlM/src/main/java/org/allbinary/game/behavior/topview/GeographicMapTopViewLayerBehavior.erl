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
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory
% import org.allbinary.util.BasicArrayList

-module('GeographicMapTopViewLayerBehavior').
-allbinary_package('org.allbinary.game.behavior.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TopViewGameLayerBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TopViewGameLayerBehavior', Function, Arguments).

init_fields(This) ->
    ok.


new(MaxGravityActionIndex) when is_integer(MaxGravityActionIndex) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxGravityActionIndex),
    This.

'$init'(This, MaxGravityActionIndex) when is_integer(MaxGravityActionIndex) ->
        'TopViewGameLayerBehavior':'$init'(This, MaxGravityActionIndex),
        init_fields(This).

% throws Exception
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'TopViewGameLayerBehavior':getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'TopViewGameLayerBehavior':getGeographicMapCellPositionIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPositionList, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'TopViewGameLayerBehavior':getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
gravity(This, VelocityProperties, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        ok;
gravity(This, Argument1, Argument2, Argument3, Argument4) ->
    'TopViewGameLayerBehavior':gravity(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
left(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        ok;
left(This, Argument1, Argument2, Argument3, Argument4) ->
    'TopViewGameLayerBehavior':left(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
move(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        false;
move(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'TopViewGameLayerBehavior':move(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
moveAndLand(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        ok;
moveAndLand(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'TopViewGameLayerBehavior':moveAndLand(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

% throws Exception
right(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        ok;
right(This, Argument1, Argument2, Argument3, Argument4) ->
    'TopViewGameLayerBehavior':right(This, Argument1, Argument2, Argument3, Argument4).

hasSolidBlock(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        try
        Size = array:size(GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N67367', basicTopViewGeographicMapCellTypeFactory}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67367', basicTopViewGeographicMapCellTypeFactory}, (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):getGeographicMapCellTypeFactory(Target_N67474) end)(array:get(Index, GeographicMapInterfaceArray))),
            case (fun(Target_N67516) -> (erlang:get({Target_N67516, '$class'})):isType(Target_N67516, array:get(Index, GeographicMapCellTypeArray)) end)(erlang:get({erlang:get({local, ?MODULE, 'N67367', basicTopViewGeographicMapCellTypeFactory}), 'BLOCK_CELL_TYPE'})) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
hasSolidBlock(This, Argument1, Argument2) ->
    'TopViewGameLayerBehavior':hasSolidBlock(This, Argument1, Argument2).

isOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        try
        Size = array:size(GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N67732', basicTopViewGeographicMapCellTypeFactory}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67732', basicTopViewGeographicMapCellTypeFactory}, (fun(Target_N67839) -> (erlang:get({Target_N67839, '$class'})):getGeographicMapCellTypeFactory(Target_N67839) end)(array:get(Index, GeographicMapInterfaceArray))),
            case (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):isType(Target_N67881, array:get(Index, GeographicMapCellTypeArray)) end)(erlang:get({erlang:get({local, ?MODULE, 'N67732', basicTopViewGeographicMapCellTypeFactory}), 'OFF_MAP_CELL_TYPE'})) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isOffMap(This, Argument1, Argument2) ->
    'TopViewGameLayerBehavior':isOffMap(This, Argument1, Argument2).

