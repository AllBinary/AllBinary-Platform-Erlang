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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'DOWNLOAD'}, "download"),
    erlang:put({This, 'DEFAULT_BUFFER_SIZE'}, 16384),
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
        erlang:put({local, ?MODULE, 'N66390', inputStream}, undefined),
        try
            (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):init(Target_N66540, Request) end)('BlisketServletUtil':getInstance()),
            RequestPath = (erlang:get({Request, '$class'})):getRequestURI(Request),
            case (RequestPath =:= undefined) of
                true ->
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND'))),
                throw({'$return', ok});
                false -> ok
            end,
            BeginIndex = allbinary_java:index_of(RequestPath, erlang:get({This, 'DOWNLOAD'})),
            erlang:put({local, ?MODULE, 'N66390', filePath}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (BeginIndex >= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66390', filePath}, string:slice(RequestPath, (BeginIndex + string:length(erlang:get({This, 'DOWNLOAD'})))));
                false ->
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND')))
            end,
            File = 'AbFile':createAbFile(allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), erlang:get({local, ?MODULE, 'N66390', filePath})])),
            case (not (erlang:get({File, '$class'})):exists(File)) of
                true ->
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND'))),
                throw({'$return', ok});
                false -> ok
            end,
            HashMap = (fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):createHashMap(Target_N67098) end)('StdUtil':getInstance()),
            AuthenticationHelper = (fun(Target_N67156) -> (erlang:get({Target_N67156, '$class'})):getInstance(Target_N67156, HashMap, Request) end)('AuthenticationHelperFactory':new()),
            case (erlang:get({AuthenticationHelper, '$class'})):isAuthenticated(AuthenticationHelper) of
                true ->
                case (fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):isAuthorized(Target_N67301, AuthenticationHelper, erlang:get({local, ?MODULE, 'N66390', filePath})) end)('AuthenticationHelperUtil':getInstance()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66390', inputStream}, (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):getFile(Target_N67414, File) end)('CloudStreamUtil':getInstance())),
                    erlang:put({local, ?MODULE, 'N66390', contentType}, (fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):getMimeType(Target_N67462, (erlang:get({File, '$class'})):getName(File)) end)((erlang:get({This, '$class'})):getServletContext(This))),
                    case (erlang:get({local, ?MODULE, 'N66390', contentType}) =:= undefined) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66390', contentType}, "application/octet-stream");
                        false -> ok
                    end,
                    (erlang:get({Response, '$class'})):reset(Response),
                    (erlang:get({Response, '$class'})):setBufferSize(Response, erlang:get({This, 'DEFAULT_BUFFER_SIZE'})),
                    (erlang:get({Response, '$class'})):setContentType(Response, erlang:get({local, ?MODULE, 'N66390', contentType})),
                    (erlang:get({Response, '$class'})):setHeader(Response, "Content-Length", allbinary_java:to_string((erlang:get({File, '$class'})):length(File))),
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "attachment; filename=\""),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getName(File)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'QUOTE'})),
                    (erlang:get({Response, '$class'})):setHeader(Response, "Content-Disposition", (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
                    (fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):get(Target_N67910, erlang:get({local, ?MODULE, 'N66390', inputStream}), (erlang:get({Response, '$class'})):getOutputStream(Response), array:new(16348, {default, 0})) end)('StreamUtil':getInstance());
                    false ->
                    (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_UNAUTHORIZED')), "You are not Authorized")
                end;
                false ->
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_UNAUTHORIZED')), "Please Login")
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68006) -> (erlang:get({Target_N68006, '$class'})):contains(Target_N68006, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68065) -> (erlang:get({Target_N68065, '$class'})):put(Target_N68065, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processRequest()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND')))
        after
            (fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):close(Target_N66439, (erlang:get({Response, '$class'})):getOutputStream(Response)) end)('StreamUtil':getInstance()),
            case (not (fun(Target_N66490) -> (erlang:get({Target_N66490, '$class'})):close(Target_N66490, erlang:get({local, ?MODULE, 'N66390', inputStream})) end)('StreamUtil':getInstance())) of
                true ->
                ok;
                false -> ok
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws ServletException, IOException
doGet(This, Request, Response) ->
        (erlang:get({This, '$class'})):processRequest(This, Request, Response).

% throws ServletException, IOException
doPost(This, Request, Response) ->
        (erlang:get({This, '$class'})):processRequest(This, Request, Response).

getServletInfo(This) ->
        "Serves Up Cloud Files".

