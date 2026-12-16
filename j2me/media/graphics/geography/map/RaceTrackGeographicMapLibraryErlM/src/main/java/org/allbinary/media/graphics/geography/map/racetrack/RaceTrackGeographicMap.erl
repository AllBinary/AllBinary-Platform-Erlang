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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory

-module('RaceTrackGeographicMap').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseRaceTrackGeographicMap']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseRaceTrackGeographicMap', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'customMapGenerator_pRaceTrackGeographicMap', undefined),
    ok.


new(RaceTrackInfo, RaceTrackData, TiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory, CustomMapGeneratorBaseFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RaceTrackInfo, RaceTrackData, TiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory, CustomMapGeneratorBaseFactory),
    This.

'$init'(This, RaceTrackInfo, RaceTrackData, TiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory, CustomMapGeneratorBaseFactory) ->
        'BaseRaceTrackGeographicMap':'$init'(This, RaceTrackInfo, RaceTrackData, (erlang:get({TiledLayerFactoryInterface, '$class'})):getInstance(TiledLayerFactoryInterface, RaceTrackInfo, RaceTrackData), (fun(Target_N65898) -> (erlang:get({Target_N65898, '$class'})):getInstance(Target_N65898, RaceTrackInfo, RaceTrackData, TiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface, GeographicMapCellTypeFactory) end)('BasicGeographicMapFactory':new()), GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory),
        init_fields(This),
        erlang:put({This, 'customMapGenerator_pRaceTrackGeographicMap'}, (erlang:get({CustomMapGeneratorBaseFactory, '$class'})):create(CustomMapGeneratorBaseFactory, This)).

getCustomMapGenerator(This) ->
        erlang:get({This, 'customMapGenerator_pRaceTrackGeographicMap'}).

% throws Exception
isValid(This, GeographicMapCellPosition) ->
        try
        CustomMapArray = (fun(Target_N66296) -> (erlang:get({Target_N66296, '$class'})):getCustomMapArray(Target_N66296) end)(erlang:get({This, 'customMapGenerator_pRaceTrackGeographicMap'})),
        case ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) >= array:size(array:get(0, CustomMapArray))) of
            true ->
            erlang:put({local, ?MODULE, 'N66270', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):append(Target_N66800, "Column: ") end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66827) -> (erlang:get({Target_N66827, '$class'})):appendint(Target_N66827, trunc((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition))) end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66866) -> (erlang:get({Target_N66866, '$class'})):append(Target_N66866, " not in: ") end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):appendint(Target_N66893, array:size(array:get(0, CustomMapArray))) end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):putF(Target_N66940, (fun(Target_N66960) -> (erlang:get({Target_N66960, '$class'})):toString(Target_N66960) end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil})),
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) =:= array:size(array:get(0, CustomMapArray))) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false ->
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) > array:size(CustomMapArray)) of
            true ->
            erlang:put({local, ?MODULE, 'N66270', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):append(Target_N66479, "Row: ") end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):appendint(Target_N66506, trunc((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition))) end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66545) -> (erlang:get({Target_N66545, '$class'})):append(Target_N66545, " not in: ") end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):appendint(Target_N66572, array:size(CustomMapArray)) end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})),
            (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):putF(Target_N66611, (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):toString(Target_N66631) end)(erlang:get({local, ?MODULE, 'N66270', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil})),
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) =:= array:size(CustomMapArray)) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false -> ok
        end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

