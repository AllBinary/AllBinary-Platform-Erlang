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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.CircularIndexUtil
% import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.CellPositionsUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.util.BasicArrayListS
% import org.allbinary.util.BasicArrayListUtil

-module('GeographicMapCellPositionArea').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapCellPositionAreaBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapCellPositionAreaBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, cellPositionsUtil}, 'CellPositionsUtil':getInstance()),
    erlang:put({This, layerCoveringCellPositionsUtil}, 'LayerCoveringCellPositionsUtil':getInstance()),
    erlang:put({This, reusableOccupyingGeographicMapCellPositionList}, 'BasicArrayListS':new(4)),
    erlang:put({This, reusableSurroundingGeographicMapCellPositionList}, 'BasicArrayListS':new(12)),
    erlang:put({This, surroundingCircularIndexUtil}, 'CircularIndexUtil':createInstance(0)),
    allbinary_java:init_field(This, layerInterface, undefined),
    erlang:put({This, 'LIST'}, (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):getImmutableInstance(Target_N66199) end)('BasicArrayListUtil':getInstance())),
    erlang:put({This, occupyingGeographicMapCellPositionList}, erlang:get({This, 'LIST'})),
    erlang:put({This, surroundingGeographicMapCellPositionList}, erlang:get({This, 'LIST'})),
    ok.


new(LayerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface),
    This.

'$init'(This, LayerInterface) ->
    'GeographicMapCellPositionAreaBase':'$init'(This),
    init_fields(This),
        erlang:put({This, layerInterface}, LayerInterface).

% throws Exception
update(This, GeographicMapInterface) ->
        erlang:put({This, occupyingGeographicMapCellPositionList}, (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):getAllXY(Target_N66434, GeographicMapInterface, erlang:get({This, layerInterface}), (fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):getXP(Target_N66473) end)(erlang:get({This, layerInterface})), (fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):getYP(Target_N66492) end)(erlang:get({This, layerInterface})), erlang:get({This, reusableOccupyingGeographicMapCellPositionList})) end)(erlang:get({This, layerCoveringCellPositionsUtil}))),
        erlang:put({This, surroundingGeographicMapCellPositionList}, (fun(Target_N66548) -> (erlang:get({Target_N66548, '$class'})):getAllSurrounding(Target_N66548, GeographicMapInterface, erlang:get({This, occupyingGeographicMapCellPositionList}), erlang:get({This, reusableSurroundingGeographicMapCellPositionList})) end)(erlang:get({This, cellPositionsUtil}))),
        (fun(Target_N66605) -> (erlang:get({Target_N66605, '$class'})):setSize(Target_N66605, (fun(Target_N66625) -> (erlang:get({Target_N66625, '$class'})):size(Target_N66625) end)(erlang:get({This, surroundingGeographicMapCellPositionList}))) end)(erlang:get({This, surroundingCircularIndexUtil})).

getOccupyingGeographicMapCellPositionList(This) ->
        erlang:get({This, occupyingGeographicMapCellPositionList}).

getSurroundingGeographicMapCellPositionList(This) ->
        erlang:get({This, surroundingGeographicMapCellPositionList}).

getNextSurroundingGeographicMapCellPosition(This) ->
        GeographicMapCellPosition = (fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):get(Target_N66862, (fun(Target_N66882) -> (erlang:get({Target_N66882, '$class'})):getIndex(Target_N66882) end)(erlang:get({This, surroundingCircularIndexUtil}))) end)(erlang:get({This, surroundingGeographicMapCellPositionList})),
        (fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):next(Target_N66931) end)(erlang:get({This, surroundingCircularIndexUtil})),
        GeographicMapCellPosition.

