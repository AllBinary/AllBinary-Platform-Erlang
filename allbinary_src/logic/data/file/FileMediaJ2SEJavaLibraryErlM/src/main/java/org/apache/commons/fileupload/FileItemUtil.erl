% Generated Code Do Not Modify
% package org.apache.commons.fileupload
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.AbFileNativeUtil
% import org.allbinary.logic.string.StringMaker

-module('FileItemUtil').
-allbinary_package('org.apache.commons.fileupload').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FileItemUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'DEFAULT_CHARSET'}, "ISO-8859-1"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('FileItemUtil', instance)).

% throws Exception
getString(This, ByteArray) when (is_tuple(ByteArray) orelse ByteArray =:= undefined) ->
        allbinary_java:to_string(ByteArray, erlang:get({This, 'DEFAULT_CHARSET'}));
% throws Exception
getString(This, FileItem) ->
        allbinary_java:to_string((erlang:get({This, '$class'})):getBytes(This, FileItem), erlang:get({This, 'DEFAULT_CHARSET'})).


% throws Exception
getBytes(This, FileItem) ->
        try
        StreamUtil = 'StreamUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66190', inputStream}, undefined),
        erlang:put({local, ?MODULE, 'N66190', outputStream}, undefined),
        try
            erlang:put({local, ?MODULE, 'N66190', inputStream}, (erlang:get({FileItem, '$class'})):openStream(FileItem)),
            erlang:put({local, ?MODULE, 'N66190', outputStream}, 'ByteArrayOutputStream':new()),
            case (erlang:get({FileItem, '$class'})):isFormField(FileItem) of
                true ->
                (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):putF(Target_N66701, allbinary_java:string_concat(["FileItemStream FieldName: ", (erlang:get({FileItem, '$class'})):getFieldName(FileItem)]), This, "write()") end)(erlang:get({This, logUtil}));
                false ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Uploaded File FieldName: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getFieldName(FileItem)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " name = "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getName(FileItem)),
                (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):putF(Target_N66645, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "write()") end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N66190', outputStream}, (erlang:get({StreamUtil, '$class'})):get(StreamUtil, erlang:get({local, ?MODULE, 'N66190', inputStream}), erlang:get({local, ?MODULE, 'N66190', outputStream}), array:new(16384, {default, 0}))),
            throw({'$return', (fun(Target_N66845) -> (erlang:get({Target_N66845, '$class'})):toByteArray(Target_N66845) end)(erlang:get({local, ?MODULE, 'N66190', outputStream}))})
        after
            (erlang:get({StreamUtil, '$class'})):close(StreamUtil, erlang:get({local, ?MODULE, 'N66190', outputStream})),
            (erlang:get({StreamUtil, '$class'})):close(StreamUtil, erlang:get({local, ?MODULE, 'N66190', inputStream}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
write(This, FileItem, File) ->
        (erlang:get({FileItem, '$class'})):write(FileItem, 'AbFileNativeUtil':get(File)).

