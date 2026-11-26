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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.anyType.clazz.ClassUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.apache.commons.fileupload.FileItem
% import org.apache.commons.fileupload.FileItemStream
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HttpFileUploadUtil').
-allbinary_package('org.allbinary.logic.communication.http.file.upload').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HttpFileUploadUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('HttpFileUploadUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
isValid(This, AnyType) ->
        try
        case ((AnyType =/= undefined) andalso (not allbinary_java:instance_of(AnyType, 'String'))) of
            true ->
            case allbinary_java:instance_of(AnyType, 'FileItem') of
                true ->
                throw({'$return', true});
                false ->
                erlang:error({'Exception', allbinary_java:string_concat(["Object Not Instance Of FileItem but is: ", 'ClassUtil':viewAll(AnyType, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}))])})
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
log(FileItem) ->
        LogUtil = 'LogUtil':getInstance(),
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "FileItem Log:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Content Type:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getContentType(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Field Name:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getFieldName(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getName(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Size:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Not Calculated Yet"),
        case (fun(Target_N66901) -> (erlang:get({Target_N66901, '$class'})):contains(Target_N66901, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTP'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "log()");
            false -> ok
        end
% unreachable Java overload log(FileItem fileItem) has the same guards as an earlier clause
.

% throws Exception
log__LFileItemStream_2(FileItem) ->
        LogUtil = 'LogUtil':getInstance(),
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "FileItem Log:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Content Type:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getContentType(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Field Name:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getFieldName(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getName(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Size:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Not Calculated Yet"),
        case (fun(Target_N66901) -> (erlang:get({Target_N66901, '$class'})):contains(Target_N66901, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTP'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "log()");
            false -> ok
        end.

log__LFileItem_2(FileItem) ->
        LogUtil = 'LogUtil':getInstance(),
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "FileItem Log:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Content Type:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getContentType(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Field Name:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getFieldName(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name:"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileItem, '$class'})):getName(FileItem)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Size:"),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, trunc((erlang:get({FileItem, '$class'})):getSize(FileItem))),
        case (fun(Target_N67667) -> (erlang:get({Target_N67667, '$class'})):contains(Target_N67667, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "log()");
            false -> ok
        end.


