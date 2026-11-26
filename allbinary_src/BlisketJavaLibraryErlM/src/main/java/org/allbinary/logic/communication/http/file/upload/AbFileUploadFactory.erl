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
% import java.util.ArrayList
% import java.util.List
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.logic.communication.http.AbFileItemFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.apache.commons.fileupload.FileItemIterator
% import org.apache.commons.fileupload.FileItemStream
% import org.apache.commons.fileupload.FileItemUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbFileUploadFactory').
-allbinary_package('org.allbinary.logic.communication.http.file.upload').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbFileUploadFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbFileUploadFactory', instance)).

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
getFileItemStreamList(This, HttpServletRequest) ->
        try
        try
            FileUpload = 'AbFileUpload':new('AbFileItemFactory':new()),
            Iterator = (erlang:get({FileUpload, '$class'})):getItemIterator(FileUpload, HttpServletRequest),
            Items = 'ArrayList':new(),
            (fun Loop() -> case (erlang:get({Iterator, '$class'})):hasNext(Iterator) of true ->
                FileItemStream = (erlang:get({Iterator, '$class'})):next(Iterator),
                'HttpFileUploadUtil':log__LFileItemStream_2(FileItemStream),
                FileItem = 'AbFileItem':new((erlang:get({FileItemStream, '$class'})):getName(FileItemStream), (erlang:get({FileItemStream, '$class'})):getFieldName(FileItemStream), (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):getBytes(Target_N66411, FileItemStream) end)('FileItemUtil':getInstance())),
                (erlang:get({Items, '$class'})):add(Items, FileItem),
                Loop();
            false -> ok end end)(),
            throw({'$return', Items})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):contains(Target_N66541, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):put(Target_N66650, erlang:get({CommonStrings, 'EXCEPTION'}), This, "get()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getFileItemList(This, HttpServletRequest) ->
        try
        try
            AbFileUpload = 'AbFileUpload':new('AbFileItemFactory':new()),
            throw({'$return', (erlang:get({AbFileUpload, '$class'})):parseRequest(AbFileUpload, HttpServletRequest)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N66960) -> (erlang:get({Target_N66960, '$class'})):contains(Target_N66960, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67019) -> (erlang:get({Target_N67019, '$class'})):put(Target_N67019, erlang:get({CommonStrings, 'EXCEPTION'}), This, "get()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

