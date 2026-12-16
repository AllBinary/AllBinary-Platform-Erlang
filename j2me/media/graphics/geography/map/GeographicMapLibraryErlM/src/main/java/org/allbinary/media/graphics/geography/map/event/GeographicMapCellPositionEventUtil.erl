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
% package org.allbinary.media.graphics.geography.map.event
% import org.allbinary.graphics.CellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking

-module('GeographicMapCellPositionEventUtil').
-allbinary_package('org.allbinary.media.graphics.geography.map.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil', undefined),
    erlang:put({This, 'geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil'}, 'GeographicMapCellPositionEventHandler':getInstance()),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
    init_fields(This),
        erlang:put({This, 'geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil'}, 'GeographicMapCellPositionEvent':new(AnyType, erlang:get({'CellPositionFactory':getInstance(), 'NONE'}))).

% throws Exception
update(This, GeographicMapCellPositionTracking) ->
        (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):setGeographicMapCellPosition(Target_N65867, (erlang:get({GeographicMapCellPositionTracking, '$class'})):getCurrentGeographicMapCellPosition(GeographicMapCellPositionTracking)) end)(erlang:get({This, 'geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil'})),
        (fun(Target_N65909) -> (erlang:get({Target_N65909, '$class'})):fireEvent(Target_N65909, erlang:get({This, 'geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil'})) end)(erlang:get({This, 'geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil'})).

% throws Exception
remove(This, GeographicMapCellPositionTracking) ->
        (fun(Target_N66002) -> (erlang:get({Target_N66002, '$class'})):setGeographicMapCellPosition(Target_N66002, (erlang:get({GeographicMapCellPositionTracking, '$class'})):getCurrentGeographicMapCellPosition(GeographicMapCellPositionTracking)) end)(erlang:get({This, 'geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil'})),
        (fun(Target_N66044) -> (erlang:get({Target_N66044, '$class'})):fireRemoveEvent(Target_N66044, erlang:get({This, 'geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil'})) end)(erlang:get({This, 'geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil'})).

