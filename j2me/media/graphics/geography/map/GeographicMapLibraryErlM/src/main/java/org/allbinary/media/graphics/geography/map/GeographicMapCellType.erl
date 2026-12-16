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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('GeographicMapCellType').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'}, 'GeographicMapCellType':new('Integer':'MIN_VALUE'(), 0)),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, 'type_pGeographicMapCellType', 0),
    ok.


new(Type, Reset) when is_integer(Type), is_integer(Reset) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, Reset),
    This.

'$init'(This, Type, Reset) when is_integer(Type), is_integer(Reset) ->
    init_fields(This),
        erlang:put({This, 'type_pGeographicMapCellType'}, Type),
        case (Type =/= 'Integer':'MIN_VALUE'()) of
            true ->
            GeographicMapCellTypeFactory = 'GeographicMapCellTypeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N65877', geographicMapCellTypeArray}, (erlang:get({GeographicMapCellTypeFactory, '$class'})):getGeographicMapCellTypeArray(GeographicMapCellTypeFactory)),
            case ((array:get(Type, erlang:get({local, ?MODULE, 'N65877', geographicMapCellTypeArray})) =:= undefined) orelse (Reset =:= 1)) of
                true ->
                OutArrayOld_N66180 = erlang:get({local, ?MODULE, 'N65877', geographicMapCellTypeArray}),
            erlang:put({local, ?MODULE, 'N65877', geographicMapCellTypeArray}, array:set(Type, This, erlang:get({local, ?MODULE, 'N65877', geographicMapCellTypeArray}))), allbinary_java:publish_array_update(OutArrayOld_N66180, erlang:get({local, ?MODULE, 'N65877', geographicMapCellTypeArray}));
                false ->
                case (Reset =/= (-1)) of
                    true ->
                    erlang:error({'RuntimeException'});
                    false -> ok
                end
            end;
            false -> ok
        end.

getType(This) ->
        erlang:get({This, 'type_pGeographicMapCellType'}).

toString(This) ->
        (fun(Target_N66328) -> (erlang:get({Target_N66328, '$class'})):toString(Target_N66328) end)((fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):getAt(Target_N66335, erlang:get({This, 'type_pGeographicMapCellType'})) end)('SmallIntegerSingletonFactory':getInstance())).

