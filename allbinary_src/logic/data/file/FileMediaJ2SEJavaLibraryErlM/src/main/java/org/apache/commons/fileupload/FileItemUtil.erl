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
    put({?MODULE, instance}, 'FileItemUtil':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'DEFAULT_CHARSET'}, "ISO-8859-1"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('FileItemUtil', instance)).

% throws Exception
getString(This, ByteArray) when (is_tuple(ByteArray) orelse ByteArray =:= undefined) ->
        allbinary_java:to_string(ByteArray, get({This, 'DEFAULT_CHARSET'}));
% throws Exception
getString(This, FileItem) ->
        allbinary_java:to_string((get({This, '$class'})):getBytes(This, FileItem), get({This, 'DEFAULT_CHARSET'})).


% throws Exception
getBytes(This, FileItem) ->
        try
        StreamUtil = 'StreamUtil':getInstance(),
        put({local, inputStream}, undefined),
        put({local, outputStream}, undefined),
        try
            put({local, inputStream}, (get({FileItem, '$class'})):openStream(FileItem)),
            put({local, outputStream}, 'ByteArrayOutputStream':new()),
            case (get({FileItem, '$class'})):isFormField(FileItem) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["FileItemStream FieldName: ", (get({FileItem, '$class'})):getFieldName(FileItem)]), This, "write()");
                false ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Uploaded File FieldName: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({FileItem, '$class'})):getFieldName(FileItem)),
                (get({StringBuffer, '$class'})):append(StringBuffer, " name = "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({FileItem, '$class'})):getName(FileItem)),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "write()")
            end,
            put({local, outputStream}, (get({StreamUtil, '$class'})):get(StreamUtil, get({local, inputStream}), get({local, outputStream}), array:new(16384, {default, 0}))),
            throw({'$return', (get({get({local, outputStream}), '$class'})):toByteArray(get({local, outputStream}))})
        after
            (get({StreamUtil, '$class'})):close(StreamUtil, get({local, outputStream})),
            (get({StreamUtil, '$class'})):close(StreamUtil, get({local, inputStream}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
write(This, FileItem, File) ->
        (get({FileItem, '$class'})):write(FileItem, 'AbFileNativeUtil':get(File)).

