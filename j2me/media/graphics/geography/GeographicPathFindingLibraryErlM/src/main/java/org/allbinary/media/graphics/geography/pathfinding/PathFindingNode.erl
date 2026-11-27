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
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.logic.NullUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.string.CommonLabels

-module('PathFindingNode').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, parent}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({This, geographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    ok.


new(Parent, GeographicMapCellPosition) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, GeographicMapCellPosition),
    This.

'$init'(This, Parent, GeographicMapCellPosition) ->
    init_fields(This),
        erlang:put({This, parent}, Parent),
        (erlang:get({This, '$class'})):setGeographicMapCellPositionP(This, GeographicMapCellPosition),
        case (erlang:get({This, geographicMapCellPosition}) =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            erlang:error({'Exception', "No GeographicMapCellPosition"});
            false -> ok
        end.

getParentP(This) ->
        erlang:get({This, parent}).

setGeographicMapCellPositionP(This, GeographicMapCellPosition) ->
        erlang:put({This, geographicMapCellPosition}, GeographicMapCellPosition).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Path: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):toString(Target_N66413) end)(erlang:get({This, geographicMapCellPosition}))),
        erlang:put({local, ?MODULE, 'N66223', pathFindingNode}, (erlang:get({This, '$class'})):getParentP(This)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66223', pathFindingNode}) =/= undefined) of true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):toString(Target_N66501) end)(erlang:get({erlang:get({local, ?MODULE, 'N66223', pathFindingNode}), geographicMapCellPosition}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            erlang:put({local, ?MODULE, 'N66223', pathFindingNode}, (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):getParentP(Target_N66590) end)(erlang:get({local, ?MODULE, 'N66223', pathFindingNode}))),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

