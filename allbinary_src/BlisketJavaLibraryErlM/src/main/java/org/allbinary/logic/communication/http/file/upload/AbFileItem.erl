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
% package org.allbinary.logic.communication.http.file.upload
% import java.io.File
% import java.io.IOException
% import java.io.InputStream
% import java.io.OutputStream
% import java.io.UnsupportedEncodingException
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.apache.commons.fileupload.FileItem
% import org.apache.commons.fileupload.FileItemHeaders
% import org.apache.commons.fileupload.FileItemUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbFileItem').
-allbinary_package('org.allbinary.logic.communication.http.file.upload').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements FileItem
-allbinary_implements(['FileItem']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, fieldName, undefined),
    allbinary_java:init_field(This, byteArray, undefined),
    ok.


new(Name, FieldName, ByteArray) when (is_list(Name) orelse Name =:= undefined), (is_list(FieldName) orelse FieldName =:= undefined), (is_tuple(ByteArray) orelse ByteArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, FieldName, ByteArray),
    This.

'$init'(This, Name, FieldName, ByteArray) when (is_list(Name) orelse Name =:= undefined), (is_list(FieldName) orelse FieldName =:= undefined), (is_tuple(ByteArray) orelse ByteArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, fieldName}, FieldName),
        erlang:put({This, byteArray}, ByteArray).

% throws IOException
getInputStream(This) ->
        erlang:error({'IOException', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

getContentType(This) ->
        undefined.

getName(This) ->
        erlang:get({This, name}).

isInMemory(This) ->
        true.

getSize(This) ->
        array:size(erlang:get({This, byteArray})).

get(This) ->
        erlang:get({This, byteArray}).

% throws UnsupportedEncodingException
getString(This, Encoding) when (is_list(Encoding) orelse Encoding =:= undefined) ->
        allbinary_java:to_string(erlang:get({This, byteArray}), Encoding).

getString(This) ->
        try
        try
            throw({'$return', (fun(Target_N66851) -> (erlang:get({Target_N66851, '$class'})):getString(Target_N66851, erlang:get({This, byteArray})) end)('FileItemUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):contains(Target_N66905, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):put(Target_N66964, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getString", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
write(This, File) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(File, 'AbFile')), write__LAbFile_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N67096} -> apply(?MODULE, AllBinaryOverload_N67096, [This, File]);
        false -> write__LFile_2(This, File)
    end
% unreachable Java overload write(AbFile file) has the same guards as an earlier clause
.

% throws Exception
write__LFile_2(This, File) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
write__LAbFile_2(This, File) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).


delete(This) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), "delete()").

getFieldName(This) ->
        erlang:get({This, fieldName}).

setFieldName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, fieldName}, Name).

isFormField(This) ->
        try
        case (fun(Target_N67484) -> (erlang:get({Target_N67484, '$class'})):isEmpty(Target_N67484, erlang:get({This, fieldName})) end)('StringValidationUtil':getInstance()) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setFormField(This, State) when is_boolean(State) ->
        ok.

% throws IOException
getOutputStream(This) ->
        erlang:error({'IOException', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

getHeaders(This) ->
        erlang:error({'RuntimeException', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

setHeaders(This, Fih) ->
        erlang:error({'RuntimeException', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

