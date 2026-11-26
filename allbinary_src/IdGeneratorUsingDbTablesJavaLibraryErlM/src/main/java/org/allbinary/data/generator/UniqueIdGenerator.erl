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
% package org.allbinary.data.generator
% import java.io.IOException
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.generator.IdGeneratorEntity
% import org.allbinary.data.tables.generator.IdGeneratorEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UniqueIdGenerator').
-allbinary_package('org.allbinary.data.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements IdGeneratorInterface
-allbinary_implements(['IdGeneratorInterface']).

static_init() ->
    erlang:put({?MODULE, 'EXT'}, ".unq"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, idGeneratorEntity, undefined),
    allbinary_java:init_field(This, name, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, idGeneratorEntity}, 'IdGeneratorEntityFactory':getInstance()).

initialize(This, Value) when is_integer(Value) ->
        try
            Vector = 'BasicArrayListD':new(),
            (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, name})),
            (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):toString(Target_N66244) end)(allbinary_java:to_string(Value))),
            (fun(Target_N66285) -> (erlang:get({Target_N66285, '$class'})):insert(Target_N66285, Vector) end)(erlang:get({This, idGeneratorEntity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66331) -> (erlang:get({Target_N66331, '$class'})):contains(Target_N66331, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):put(Target_N66440, erlang:get({CommonStrings, 'EXCEPTION'}), This, "initialize", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
setFile(This, FilePathName, Name) when (is_list(FilePathName) orelse FilePathName =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

% throws IOException
getNext(This) ->
        try
        try
            IdLong = (fun(Target_N66684) -> (erlang:get({Target_N66684, '$class'})):get(Target_N66684, erlang:get({This, name})) end)(erlang:get({This, idGeneratorEntity})),
            NewValue = allbinary_java:to_string(((erlang:get({IdLong, '$class'})):longValue(IdLong) + 1)),
            (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):update(Target_N66807, erlang:get({This, name}), NewValue) end)(erlang:get({This, idGeneratorEntity})),
            throw({'$return', (erlang:get({IdLong, '$class'})):toString(IdLong)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66884) -> (erlang:get({Target_N66884, '$class'})):contains(Target_N66884, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):put(Target_N66993, erlang:get({CommonStrings, 'EXCEPTION'}), This, "getNext", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

