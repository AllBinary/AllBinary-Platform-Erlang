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
% package org.allbinary.media.graphics.geography.map.racetrack
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType

-module('BaseRaceTrackGeographicMap').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RaceTrackGeographicMapInterface
-allbinary_super(['BasicGeographicMap']).
-allbinary_implements(['RaceTrackGeographicMapInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGeographicMap', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, 'raceTrackInfo_pBaseRaceTrackGeographicMap', undefined),
    allbinary_java:init_field(This, 'raceTrackData_pBaseRaceTrackGeographicMap', undefined),
    allbinary_java:init_field(This, 'miniGeographicMap_pBaseRaceTrackGeographicMap', undefined),
    ok.


new(RaceTrackInfo, RaceTrackData, TiledLayer, MiniGeographicMap, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RaceTrackInfo, RaceTrackData, TiledLayer, MiniGeographicMap, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory),
    This.

'$init'(This, RaceTrackInfo, RaceTrackData, TiledLayer, MiniGeographicMap, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory) ->
        'BasicGeographicMap':'$init'(This, (erlang:get({RaceTrackInfo, '$class'})):getId(RaceTrackInfo), (erlang:get({RaceTrackInfo, '$class'})):getName(RaceTrackInfo), (erlang:get({RaceTrackData, '$class'})):getCellTypeIdToGeographicMapCellTypeArray(RaceTrackData), TiledLayer, (erlang:get({RaceTrackInfo, '$class'})):getForegroundBasicColor(RaceTrackInfo), (erlang:get({RaceTrackInfo, '$class'})):getBackgroundBasicColor(RaceTrackInfo), GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory),
        init_fields(This),
        erlang:put({This, 'raceTrackInfo_pBaseRaceTrackGeographicMap'}, RaceTrackInfo),
        erlang:put({This, 'raceTrackData_pBaseRaceTrackGeographicMap'}, RaceTrackData),
        erlang:put({This, 'miniGeographicMap_pBaseRaceTrackGeographicMap'}, MiniGeographicMap),
        MiniTiledLayer = (fun(Target_N66377) -> (erlang:get({Target_N66377, '$class'})):getAllBinaryTiledLayer(Target_N66377) end)(erlang:get({This, 'miniGeographicMap_pBaseRaceTrackGeographicMap'})),
        case ((erlang:get({MiniTiledLayer, '$class'})):getColumns(MiniTiledLayer) =/= (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):getColumns(Target_N66435) end)((erlang:get({This, '$class'})):getGeographicMapCellPositionFactory(This))) of
            true ->
            erlang:put({local, ?MODULE, 'N66154', error}, (fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):toString(Target_N66478) end)((fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):appendint(Target_N66485, trunc((fun(Target_N66563) -> (erlang:get({Target_N66563, '$class'})):getColumns(Target_N66563) end)((erlang:get({This, '$class'})):getGeographicMapCellPositionFactory(This)))) end)((fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):append(Target_N66492, " != ") end)((fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):appendint(Target_N66499, trunc((erlang:get({MiniTiledLayer, '$class'})):getColumns(MiniTiledLayer))) end)((fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):append(Target_N66506, "RaceTrackMap has incorrect Mini Map columns: ") end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N66154', commonStrings}, 'CommonStrings':getInstance()),
            (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):putF(Target_N66654, erlang:get({erlang:get({local, ?MODULE, 'N66154', commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({local, ?MODULE, 'N66154', commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            erlang:error({'Exception', erlang:get({local, ?MODULE, 'N66154', error})});
            false -> ok
        end,
        case ((erlang:get({MiniTiledLayer, '$class'})):getRows(MiniTiledLayer) =/= (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):getRows(Target_N66765) end)((erlang:get({This, '$class'})):getGeographicMapCellPositionFactory(This))) of
            true ->
            erlang:put({local, ?MODULE, 'N66154', error}, "RaceTrackMap has incorrect Mini Map rows"),
            erlang:put({local, ?MODULE, 'N66154', commonStrings}, 'CommonStrings':getInstance()),
            (fun(Target_N66874) -> (erlang:get({Target_N66874, '$class'})):putF(Target_N66874, erlang:get({erlang:get({local, ?MODULE, 'N66154', commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({local, ?MODULE, 'N66154', commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            erlang:error({'Exception', erlang:get({local, ?MODULE, 'N66154', error})});
            false -> ok
        end.

getRaceTrackInfo(This) ->
        erlang:get({This, 'raceTrackInfo_pBaseRaceTrackGeographicMap'}).

setRaceTrackInfo(This, ARaceTrackInfo) ->
        erlang:put({This, 'raceTrackInfo_pBaseRaceTrackGeographicMap'}, ARaceTrackInfo).

setMiniBasicGeographicMap(This, MiniBasicGeographicMap) ->
        erlang:put({This, 'miniGeographicMap_pBaseRaceTrackGeographicMap'}, MiniBasicGeographicMap).

getMiniBasicGeographicMap(This) ->
        erlang:get({This, 'miniGeographicMap_pBaseRaceTrackGeographicMap'}).

getRaceTrackData(This) ->
        erlang:get({This, 'raceTrackData_pBaseRaceTrackGeographicMap'}).

setRaceTrackData(This, RaceTrackData) ->
        erlang:put({This, 'raceTrackData_pBaseRaceTrackGeographicMap'}, RaceTrackData).

getId(This) ->
        'BasicGeographicMap':getId(This).

getName(This) ->
        'BasicGeographicMap':getName(This).

reset(This) ->
        'BasicGeographicMap':reset(This).

getAllBinaryTiledLayer(This) ->
        'BasicGeographicMap':getAllBinaryTiledLayer(This).

getCellTypeFromMapCellTypeInt(This, CellTypeId) when is_integer(CellTypeId) ->
        'BasicGeographicMap':getCellTypeFromMapCellTypeInt(This, CellTypeId);
getCellTypeFromMapCellTypeInt(This, Argument1) ->
    'BasicGeographicMap':getCellTypeFromMapCellTypeInt(This, Argument1).

% throws Exception
getCellTypeAt(This, CellPosition) ->
        'BasicGeographicMap':getCellTypeAt(This, CellPosition).

getForegroundBasicColor(This) ->
        'BasicGeographicMap':getForegroundBasicColor(This).

getBackgroundBasicColor(This) ->
        'BasicGeographicMap':getBackgroundBasicColor(This).

