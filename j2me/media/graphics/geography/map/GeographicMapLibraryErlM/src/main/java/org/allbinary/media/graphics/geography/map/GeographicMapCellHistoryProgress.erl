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
% import org.allbinary.logic.NullUtil

-module('GeographicMapCellHistoryProgress').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapCellHistoryProgressBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapCellHistoryProgressBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'totalVisitedArray_pGeographicMapCellHistoryProgress'}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
    erlang:put({This, 'geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress'}, erlang:get(allbinary_java:static_key('GeographicMapCellHistory', 'NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY'))),
    ok.


new(GeographicMapCellHistoryArray) when (is_tuple(GeographicMapCellHistoryArray) orelse GeographicMapCellHistoryArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapCellHistoryArray),
    This.

'$init'(This, GeographicMapCellHistoryArray) when (is_tuple(GeographicMapCellHistoryArray) orelse GeographicMapCellHistoryArray =:= undefined) ->
    'GeographicMapCellHistoryProgressBase':'$init'(This),
    init_fields(This),
        erlang:put({This, 'geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress'}, GeographicMapCellHistoryArray),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        erlang:put({This, 'totalVisitedArray_pGeographicMapCellHistoryProgress'}, array:new(array:size(erlang:get({This, 'geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress'})), {default, 0})).

isAnyProgress(This) ->
        erlang:put({local, ?MODULE, 'N65926', isProgressing}, false),
        Size = array:size(erlang:get({This, 'geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress'})),
        erlang:put({local, ?MODULE, 'N65926', currentTotalVisited}, 0),
        erlang:put({local, ?MODULE, 'N65926', totalVisited}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65926', totalVisited}, (fun(Target_N66072) -> (erlang:get({Target_N66072, '$class'})):getTotalVisited(Target_N66072) end)(array:get(Index, erlang:get({This, 'geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress'})))),
            erlang:put({local, ?MODULE, 'N65926', currentTotalVisited}, array:get(Index, erlang:get({This, 'totalVisitedArray_pGeographicMapCellHistoryProgress'}))),
            case (erlang:get({local, ?MODULE, 'N65926', currentTotalVisited}) < erlang:get({local, ?MODULE, 'N65926', totalVisited})) of
                true ->
                erlang:put({local, ?MODULE, 'N65926', isProgressing}, true),
                erlang:put({This, 'totalVisitedArray_pGeographicMapCellHistoryProgress'}, array:set(Index, erlang:get({local, ?MODULE, 'N65926', totalVisited}), erlang:get({This, 'totalVisitedArray_pGeographicMapCellHistoryProgress'})));
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N65926', isProgressing}).

