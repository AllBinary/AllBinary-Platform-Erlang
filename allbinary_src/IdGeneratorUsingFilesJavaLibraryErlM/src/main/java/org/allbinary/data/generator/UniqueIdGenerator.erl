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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbDataInputStream
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.AbFileOutputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.string.CommonStrings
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
    allbinary_java:init_field(This, newFile, undefined),
    erlang:put({This, id}, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

initialize(This, Value) when is_integer(Value) ->
        try
            (fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):createNewFile(Target_N66172) end)(erlang:get({This, newFile})),
            IdData = (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):getInstanceForAbFile(Target_N66210, erlang:get({This, newFile})) end)('DataOutputStreamFactory':getInstance()),
            (erlang:get({IdData, '$class'})):writeLong(IdData, Value)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):contains(Target_N66310, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):put(Target_N66419, erlang:get({CommonStrings, 'EXCEPTION'}), This, "initialize", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
setFile(This, FilePathName, Name) when (is_list(FilePathName) orelse FilePathName =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, newFile}, 'AbFile':createAbFile(FilePathName)).

% throws IOException
getNext(This) ->
        try
        erlang:put({local, ?MODULE, 'N66680', idData}, undefined),
        erlang:put({local, ?MODULE, 'N66680', idOutData}, undefined),
        try
            IdFile = 'AbFileInputStream':createFromAbFile(erlang:get({This, newFile})),
            erlang:put({local, ?MODULE, 'N66680', idData}, 'AbDataInputStream':new(IdFile)),
            erlang:put({This, id}, (fun(Target_N66963) -> (erlang:get({Target_N66963, '$class'})):readLong(Target_N66963) end)(erlang:get({local, ?MODULE, 'N66680', idData}))),
            IdOutFile = 'AbFileOutputStream':createFromAbFile(erlang:get({This, newFile})),
            erlang:put({local, ?MODULE, 'N66680', idOutData}, 'AbDataOutputStream':new(IdOutFile)),
            (fun(Target_N67088) -> (erlang:get({Target_N67088, '$class'})):writeLong(Target_N67088, (erlang:get({This, id}) + 1)) end)(erlang:get({local, ?MODULE, 'N66680', idOutData})),
            IdLong = erlang:get({This, id}),
            throw({'$return', (erlang:get({IdLong, '$class'})):toString(IdLong)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):contains(Target_N67223, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):put(Target_N67332, erlang:get({CommonStrings, 'EXCEPTION'}), This, "getNext", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error"})
        after
            (fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):close(Target_N66759, erlang:get({local, ?MODULE, 'N66680', idData})) end)('StreamUtil':getInstance()),
            (fun(Target_N66798) -> (erlang:get({Target_N66798, '$class'})):close(Target_N66798, erlang:get({local, ?MODULE, 'N66680', idOutData})) end)('StreamUtil':getInstance())
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

