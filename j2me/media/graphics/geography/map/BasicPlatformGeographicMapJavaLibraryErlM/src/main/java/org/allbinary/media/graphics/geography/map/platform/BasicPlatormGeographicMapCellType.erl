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
% package org.allbinary.media.graphics.geography.map.platform
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListS

-module('BasicPlatormGeographicMapCellType').
-allbinary_package('org.allbinary.media.graphics.geography.map.platform').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, types, undefined),
    ok.


createType(Type) when is_integer(Type) ->
        Types = 'BasicArrayListS':new(1),
        (erlang:get({Types, '$class'})):add(Types, (fun(Target_N65843) -> (erlang:get({Target_N65843, '$class'})):getAt(Target_N65843, Type) end)('SmallIntegerSingletonFactory':getInstance())),
        BasicPlatormGeographicMapCellType = 'BasicPlatormGeographicMapCellType':new(Types),
        BasicPlatormGeographicMapCellType.

new(Types) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Types),
    This.

'$init'(This, Types) ->
    init_fields(This),
        Size = (erlang:get({Types, '$class'})):size(Types),
        erlang:put({local, ?MODULE, 'N66003', typeArray}, array:new(Size, {default, 0})),
        erlang:put({local, ?MODULE, 'N66003', typeAsInteger}, undefined),
        erlang:put({local, ?MODULE, 'N66003', type}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66003', typeAsInteger}, ((erlang:get({Types, '$class'})):get(Types, Index))),
            erlang:put({local, ?MODULE, 'N66003', type}, (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):intValue(Target_N66252) end)(erlang:get({local, ?MODULE, 'N66003', typeAsInteger}))),
            'GeographicMapCellType':new(erlang:get({local, ?MODULE, 'N66003', type}), 0),
            erlang:put({local, ?MODULE, 'N66003', typeArray}, array:set(Index, erlang:get({local, ?MODULE, 'N66003', type}), erlang:get({local, ?MODULE, 'N66003', typeArray})))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, types}, erlang:get({local, ?MODULE, 'N66003', typeArray})).

isType(This, Type) ->
        (erlang:get({This, '$class'})):hasType(This, (erlang:get({Type, '$class'})):getType(Type)).

hasType(This, Type) when is_integer(Type) ->
        try
        Size = array:size(erlang:get({This, types})),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, types})) =:= Type) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

