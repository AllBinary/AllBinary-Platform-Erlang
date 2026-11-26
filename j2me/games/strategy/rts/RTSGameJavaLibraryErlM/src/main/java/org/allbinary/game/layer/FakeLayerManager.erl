% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot  
% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import org.allbinary.game.GameInfo
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface

-module('FakeLayerManager').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GeographicMapCompositeInterface
-allbinary_super(['AllBinaryGameLayerManager']).
-allbinary_implements(['GeographicMapCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryGameLayerManager', Function, Arguments).

init_fields(This) ->
    erlang:put({This, geographicMapInterfaceArray}, erlang:get(allbinary_java:static_key('BasicGeographicMap', 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY'))),
    erlang:put({This, cachedGeographicMapCellTypes}, erlang:get(allbinary_java:static_key('GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'))),
    ok.


new(GameInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameInfo),
    This.

'$init'(This, GameInfo) ->
        'AllBinaryGameLayerManager':'$init'(This, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}), GameInfo),
        init_fields(This).

getGeographicMapInterface(This) ->
        erlang:get({This, geographicMapInterfaceArray}).

setGeographicMapInterface(This, GeographicMapInterfaceArray) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        erlang:put({This, geographicMapInterfaceArray}, GeographicMapInterfaceArray),
        erlang:put({This, cachedGeographicMapCellTypes}, array:new(array:size(erlang:get({This, geographicMapInterfaceArray})), {default, undefined}));
setGeographicMapInterface(This, Argument1) ->
    'AllBinaryGameLayerManager':setGeographicMapInterface(This, Argument1).

geographicMapCellTypeArray(This) ->
        erlang:get({This, cachedGeographicMapCellTypes}).

