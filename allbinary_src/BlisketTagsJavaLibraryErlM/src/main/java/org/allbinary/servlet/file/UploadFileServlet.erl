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
% package org.allbinary.servlet.file
% import java.io.IOException
% import java.io.InputStream
% import java.util.HashMap
% import javax.servlet.ServletException
% import javax.servlet.http.HttpServlet
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.http.HttpServletResponse
% import admin.taghelpers.AuthenticationHelper
% import admin.taghelpers.AuthenticationHelperFactory
% import admin.taghelpers.AuthenticationHelperUtil
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.file.upload.FileUploadData
% import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil
% import org.allbinary.logic.communication.http.request.HttpRequestUtil
% import org.allbinary.logic.communication.http.request.MultipartRequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbFileOutputStream
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.servlet.BlisketServletUtil
% import org.allbinary.string.CommonStrings
% import org.apache.commons.fileupload.FileItem
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UploadFileServlet').
-allbinary_package('org.allbinary.servlet.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpServlet']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpServlet', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, requestHashMap, undefined),
    allbinary_java:init_field(This, fileName, undefined),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'HttpServlet':'$init'(This),
    init_fields(This).


% throws ServletException, IOException
processRequest(This, Request, Response) ->
        try
        erlang:put({local, ?MODULE, 'N66527', isError}, false),
        InputStream = undefined,
        try
            (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):init(Target_N66728, Request) end)('BlisketServletUtil':getInstance()),
            erlang:put({This, requestHashMap}, (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):toHashMap(Target_N66786) end)('MultipartRequestParams':new(Request))),
            FilePath = (fun(Target_N66833) -> (erlang:get({Target_N66833, '$class'})):get(Target_N66833, erlang:get({'FileUploadData':getInstance(), 'UPLOAD_TO_FILE_PATH'})) end)(erlang:get({This, requestHashMap})),
            case (FilePath =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66527', isError}, true),
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND'))),
                throw({'$return', ok});
                false -> ok
            end,
            HashMap = (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):createHashMap(Target_N67005) end)('StdUtil':getInstance()),
            AuthenticationHelper = (fun(Target_N67063) -> (erlang:get({Target_N67063, '$class'})):getInstance(Target_N67063, HashMap, Request) end)('AuthenticationHelperFactory':new()),
            case (erlang:get({AuthenticationHelper, '$class'})):isAuthenticated(AuthenticationHelper) of
                true ->
                case (fun(Target_N67229) -> (erlang:get({Target_N67229, '$class'})):isAuthorized(Target_N67229, AuthenticationHelper, FilePath) end)('AuthenticationHelperUtil':getInstance()) of
                    true ->
                    (erlang:get({This, '$class'})):saveFile(This, FilePath),
                    (erlang:get({Response, '$class'})):setContentType(Response, "text/plain"),
                    (fun(Target_N67408) -> (erlang:get({Target_N67408, '$class'})):write(Target_N67408, (erlang:get({"OK!", '$class'})):getBytes("OK!")) end)((erlang:get({Response, '$class'})):getOutputStream(Response));
                    false ->
                    erlang:put({local, ?MODULE, 'N66527', isError}, true),
                    (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_UNAUTHORIZED')), "You are not Authorized")
                end;
                false ->
                erlang:put({local, ?MODULE, 'N66527', isError}, true),
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_UNAUTHORIZED')), "Please Login")
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67473) -> (erlang:get({Target_N67473, '$class'})):contains(Target_N67473, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):put(Target_N67532, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processRequest()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66527', isError}, true),
            (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND')))
        after
            case (not erlang:get({local, ?MODULE, 'N66527', isError})) of
                true ->
                (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):close(Target_N66624, (erlang:get({Response, '$class'})):getOutputStream(Response)) end)('StreamUtil':getInstance());
                false -> ok
            end,
            case (not (fun(Target_N66678) -> (erlang:get({Target_N66678, '$class'})):close(Target_N66678, InputStream) end)('StreamUtil':getInstance())) of
                true ->
                ok;
                false -> ok
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
saveFile(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67747', filePath}, FilePath),
        erlang:put({local, ?MODULE, 'N67747', fileOutputStream}, undefined),
        try
            FileItem = (fun(Target_N67861) -> (erlang:get({Target_N67861, '$class'})):get(Target_N67861, erlang:get({'FileUploadData':getInstance(), 'FILE_DATA'})) end)(erlang:get({This, requestHashMap})),
            case ((FileItem =/= undefined) andalso ((erlang:get({FileItem, '$class'})):getSize(FileItem) > 1)) of
                true ->
                erlang:put({This, fileName}, (fun(Target_N68004) -> (erlang:get({Target_N68004, '$class'})):generateFileName(Target_N68004, (erlang:get({FileItem, '$class'})):getName(FileItem)) end)('HttpRequestUtil':getInstance())),
                case (lists:suffix("/", erlang:get({local, ?MODULE, 'N67747', filePath})) orelse lists:suffix("\\", erlang:get({local, ?MODULE, 'N67747', filePath}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67747', filePath}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67747', filePath}), erlang:get({This, fileName})]));
                    false -> ok
                end,
                File = 'AbFile':createAbFile(allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), erlang:get({local, ?MODULE, 'N67747', filePath})])),
                case (fun(Target_N68237) -> (erlang:get({Target_N68237, '$class'})):contains(Target_N68237, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Uploaded File: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, fileName})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " New File: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getPath(File)),
                    (fun(Target_N68469) -> (erlang:get({Target_N68469, '$class'})):putF(Target_N68469, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "saveFile()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                'HttpFileUploadUtil':log(FileItem),
                ByteArray = (erlang:get({FileItem, '$class'})):get(FileItem),
                case (erlang:get({File, '$class'})):isFile(File) of
                    true ->
                    (erlang:get({File, '$class'})):delete(File),
                    (erlang:get({File, '$class'})):createNewFile(File);
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67747', fileOutputStream}, 'AbFileOutputStream':createFromAbFile(File)),
                (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):write(Target_N68718, ByteArray) end)(erlang:get({local, ?MODULE, 'N67747', fileOutputStream}));
                false -> ok
            end
        after
            case (erlang:get({local, ?MODULE, 'N67747', fileOutputStream}) =/= undefined) of
                true ->
                (fun(Target_N67820) -> (erlang:get({Target_N67820, '$class'})):close(Target_N67820) end)(erlang:get({local, ?MODULE, 'N67747', fileOutputStream}));
                false -> ok
            end
        end;
saveFile(This, Argument1) ->
    'HttpServlet':saveFile(This, Argument1).

% throws ServletException, IOException
doGet(This, Request, Response) ->
        (erlang:get({This, '$class'})):processRequest(This, Request, Response).

% throws ServletException, IOException
doPost(This, Request, Response) ->
        (erlang:get({This, '$class'})):processRequest(This, Request, Response).

getServletInfo(This) ->
        "Upload Cloud Files".

