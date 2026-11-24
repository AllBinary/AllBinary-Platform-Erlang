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
    put({?MODULE, 'EXT'}, ".unq"),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, newFile, undefined),
    put({This, id}, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

initialize(This, Value) when is_integer(Value) ->
        try
            (get({get({This, newFile}), '$class'})):createNewFile(get({This, newFile})),
            IdData = (fun(Target_N66210) -> (get({Target_N66210, '$class'})):getInstanceForAbFile(Target_N66210, get({This, newFile})) end)('DataOutputStreamFactory':getInstance()),
            (get({IdData, '$class'})):writeLong(IdData, Value)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66310) -> (get({Target_N66310, '$class'})):contains(Target_N66310, get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "initialize", E);
                false -> ok
            end
        end.

% throws Exception
setFile(This, FilePathName, Name) when (is_list(FilePathName) orelse FilePathName =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        put({This, newFile}, 'AbFile':createAbFile(FilePathName)).

% throws IOException
getNext(This) ->
        try
        put({local, idData}, undefined),
        put({local, idOutData}, undefined),
        try
            IdFile = 'AbFileInputStream':createFromAbFile(get({This, newFile})),
            put({local, idData}, 'AbDataInputStream':new(IdFile)),
            put({This, id}, (get({get({local, idData}), '$class'})):readLong(get({local, idData}))),
            IdOutFile = 'AbFileOutputStream':createFromAbFile(get({This, newFile})),
            put({local, idOutData}, 'AbDataOutputStream':new(IdOutFile)),
            (get({get({local, idOutData}), '$class'})):writeLong(get({local, idOutData}), (get({This, id}) + 1)),
            IdLong = get({This, id}),
            throw({'$return', (get({IdLong, '$class'})):toString(IdLong)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67223) -> (get({Target_N67223, '$class'})):contains(Target_N67223, get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "getNext", E);
                false -> ok
            end,
            throw({'$return', "Error"})
        after
            (fun(Target_N66759) -> (get({Target_N66759, '$class'})):close(Target_N66759, get({local, idData})) end)('StreamUtil':getInstance()),
            (fun(Target_N66798) -> (get({Target_N66798, '$class'})):close(Target_N66798, get({local, idOutData})) end)('StreamUtil':getInstance())
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

