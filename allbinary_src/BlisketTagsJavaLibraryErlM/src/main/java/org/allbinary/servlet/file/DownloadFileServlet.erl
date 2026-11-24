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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.CloudStreamUtil
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.servlet.BlisketServletUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DownloadFileServlet').
-allbinary_package('org.allbinary.servlet.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpServlet']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpServlet', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, 'DOWNLOAD'}, "download"),
    put({This, 'DEFAULT_BUFFER_SIZE'}, 16384),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'HttpServlet':'$init'(This),
    init_fields(This).


% throws ServletException, IOException
processRequest(This, Request, Response) ->
        try
        put({local, inputStream}, undefined),
        try
            (fun(Target_N66540) -> (get({Target_N66540, '$class'})):init(Target_N66540, Request) end)('BlisketServletUtil':getInstance()),
            RequestPath = (get({Request, '$class'})):getRequestURI(Request),
            case (RequestPath =:= undefined) of
                true ->
                (get({Response, '$class'})):sendError(Response, get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND'))),
                throw({'$return', ok});
                false -> ok
            end,
            BeginIndex = allbinary_java:index_of(RequestPath, get({This, 'DOWNLOAD'})),
            put({local, filePath}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (BeginIndex >= 0) of
                true ->
                put({local, filePath}, string:slice(RequestPath, (BeginIndex + string:length(get({This, 'DOWNLOAD'})))));
                false ->
                (get({Response, '$class'})):sendError(Response, get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND')))
            end,
            File = 'AbFile':createAbFile(allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), get({local, filePath})])),
            case (not (get({File, '$class'})):exists(File)) of
                true ->
                (get({Response, '$class'})):sendError(Response, get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND'))),
                throw({'$return', ok});
                false -> ok
            end,
            HashMap = (fun(Target_N67098) -> (get({Target_N67098, '$class'})):createHashMap(Target_N67098) end)('StdUtil':getInstance()),
            AuthenticationHelper = (fun(Target_N67156) -> (get({Target_N67156, '$class'})):getInstance(Target_N67156, HashMap, Request) end)('AuthenticationHelperFactory':new()),
            case (get({AuthenticationHelper, '$class'})):isAuthenticated(AuthenticationHelper) of
                true ->
                case (fun(Target_N67301) -> (get({Target_N67301, '$class'})):isAuthorized(Target_N67301, AuthenticationHelper, get({local, filePath})) end)('AuthenticationHelperUtil':getInstance()) of
                    true ->
                    put({local, inputStream}, (fun(Target_N67414) -> (get({Target_N67414, '$class'})):getFile(Target_N67414, File) end)('CloudStreamUtil':getInstance())),
                    put({local, contentType}, (fun(Target_N67462) -> (get({Target_N67462, '$class'})):getMimeType(Target_N67462, (get({File, '$class'})):getName(File)) end)((get({This, '$class'})):getServletContext(This))),
                    case (get({local, contentType}) =:= undefined) of
                        true ->
                        put({local, contentType}, "application/octet-stream");
                        false -> ok
                    end,
                    (get({Response, '$class'})):reset(Response),
                    (get({Response, '$class'})):setBufferSize(Response, get({This, 'DEFAULT_BUFFER_SIZE'})),
                    (get({Response, '$class'})):setContentType(Response, get({local, contentType})),
                    (get({Response, '$class'})):setHeader(Response, "Content-Length", allbinary_java:to_string((get({File, '$class'})):length(File))),
                    StringBuffer = 'StringMaker':new(),
                    (get({StringBuffer, '$class'})):append(StringBuffer, "attachment; filename=\""),
                    (get({StringBuffer, '$class'})):append(StringBuffer, (get({File, '$class'})):getName(File)),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({'CommonSeps':getInstance(), 'QUOTE'})),
                    (get({Response, '$class'})):setHeader(Response, "Content-Disposition", (get({StringBuffer, '$class'})):toString(StringBuffer)),
                    (fun(Target_N67910) -> (get({Target_N67910, '$class'})):get(Target_N67910, get({local, inputStream}), (get({Response, '$class'})):getOutputStream(Response), array:new(16348, {default, 0})) end)('StreamUtil':getInstance());
                    false ->
                    (get({Response, '$class'})):sendError(Response, get(allbinary_java:static_key('HttpServletResponse', 'SC_UNAUTHORIZED')), "You are not Authorized")
                end;
                false ->
                (get({Response, '$class'})):sendError(Response, get(allbinary_java:static_key('HttpServletResponse', 'SC_UNAUTHORIZED')), "Please Login")
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68006) -> (get({Target_N68006, '$class'})):contains(Target_N68006, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "processRequest()", E);
                false -> ok
            end,
            (get({Response, '$class'})):sendError(Response, get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND')))
        after
            (fun(Target_N66439) -> (get({Target_N66439, '$class'})):close(Target_N66439, (get({Response, '$class'})):getOutputStream(Response)) end)('StreamUtil':getInstance()),
            case (not (fun(Target_N66490) -> (get({Target_N66490, '$class'})):close(Target_N66490, get({local, inputStream})) end)('StreamUtil':getInstance())) of
                true ->
                ok;
                false -> ok
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws ServletException, IOException
doGet(This, Request, Response) ->
        (get({This, '$class'})):processRequest(This, Request, Response).

% throws ServletException, IOException
doPost(This, Request, Response) ->
        (get({This, '$class'})):processRequest(This, Request, Response).

getServletInfo(This) ->
        "Serves Up Cloud Files".

