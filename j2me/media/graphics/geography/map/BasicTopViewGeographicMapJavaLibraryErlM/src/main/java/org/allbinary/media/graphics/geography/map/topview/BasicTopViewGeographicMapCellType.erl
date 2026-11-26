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
% package org.allbinary.media.graphics.geography.map.topview
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListS

-module('BasicTopViewGeographicMapCellType').
-allbinary_package('org.allbinary.media.graphics.geography.map.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, cost, 0),
    allbinary_java:init_field(This, types, undefined),
    ok.


createType(Name, Type, Cost) when (is_list(Name) orelse Name =:= undefined), is_integer(Type), is_integer(Cost) ->
        Types = 'BasicArrayListS':new(1),
        (erlang:get({Types, '$class'})):add(Types, Type),
        'BasicTopViewGeographicMapCellType':new(Name, Types, Cost).

new(Name, Types, Cost) when (is_list(Name) orelse Name =:= undefined), is_integer(Cost) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Types, Cost),
    This.

'$init'(This, Name, Types, Cost) when (is_list(Name) orelse Name =:= undefined), is_integer(Cost) ->
    init_fields(This),
        Size = (erlang:get({Types, '$class'})):size(Types),
        erlang:put({local, ?MODULE, 'N66253', typeArray}, array:new(Size, {default, 0})),
        erlang:put({local, ?MODULE, 'N66253', typeAsInteger}, undefined),
        erlang:put({local, ?MODULE, 'N66253', type}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66253', typeAsInteger}, ((erlang:get({Types, '$class'})):get(Types, Index))),
            erlang:put({local, ?MODULE, 'N66253', type}, (fun(Target_N66502) -> (erlang:get({Target_N66502, '$class'})):intValue(Target_N66502) end)(erlang:get({local, ?MODULE, 'N66253', typeAsInteger}))),
            case (array:get(erlang:get({local, ?MODULE, 'N66253', type}), (fun(Target_N66538) -> (erlang:get({Target_N66538, '$class'})):getGeographicMapCellTypeArray(Target_N66538) end)('GeographicMapCellTypeFactory':getInstance())) =:= undefined) of
                true ->
                'RaceTrackGeographicMapCellType':new(Name, erlang:get({local, ?MODULE, 'N66253', type}), Cost, 0);
                false ->
                ok
            end,
            erlang:put({local, ?MODULE, 'N66253', typeArray}, array:set(Index, erlang:get({local, ?MODULE, 'N66253', type}), erlang:get({local, ?MODULE, 'N66253', typeArray})))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, name}, Name),
        erlang:put({This, cost}, Cost),
        erlang:put({This, types}, erlang:get({local, ?MODULE, 'N66253', typeArray})).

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

getTypes(This) ->
        erlang:get({This, types}).

toString(This) ->
        StringMaker = 'StringMaker':new(),
        Size = array:size(erlang:get({This, types})),
        lists:foreach(fun(Index) ->
            (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):append(Target_N67383, erlang:get({'CommonSeps':getInstance(), 'COMMA'})) end)((erlang:get({StringMaker, '$class'})):appendint(StringMaker, array:get(Index, erlang:get({This, types}))))
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringMaker, '$class'})):toString(StringMaker).

