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
% package org.allbinary.servlet
% import java.io.ByteArrayOutputStream
% import java.io.IOException
% import java.io.InputStream
% import javax.servlet.ServletException
% import javax.servlet.http.HttpServlet
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.http.HttpServletResponse
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.CloudStreamUtil
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('MagicalImageServlet').
-allbinary_package('org.allbinary.servlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpServlet']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpServlet', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
        erlang:put({local, ?MODULE, 'N66118', inputStream}, undefined),
        try
            (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):init(Target_N66311, Request) end)('BlisketServletUtil':getInstance()),
            RequestURI = (erlang:get({Request, '$class'})):getRequestURI(Request),
            File = 'AbFile':createAbFile(allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), RequestURI])),
            erlang:put({local, ?MODULE, 'N66118', inputStream}, (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):getFileAnyWhere(Target_N66498, File) end)('CloudStreamUtil':getInstance())),
            OutputStream = 'ByteArrayOutputStream':new(8000),
            ByteArray = (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):getByteArray(Target_N66606, erlang:get({local, ?MODULE, 'N66118', inputStream}), OutputStream, array:new(16384, {default, 0})) end)('StreamUtil':getInstance()),
            (erlang:get({Response, '$class'})):setContentType(Response, "image/jpeg;charset=utf-8"),
            (fun(Target_N66715) -> (erlang:get({Target_N66715, '$class'})):write(Target_N66715, ByteArray) end)((erlang:get({Response, '$class'})):getOutputStream(Response))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):contains(Target_N66766, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66825) -> (erlang:get({Target_N66825, '$class'})):put(Target_N66825, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processRequest()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        after
            (fun(Target_N66167) -> (erlang:get({Target_N66167, '$class'})):close(Target_N66167, (erlang:get({Response, '$class'})):getOutputStream(Response)) end)('StreamUtil':getInstance()),
            case (not (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):close(Target_N66218, erlang:get({local, ?MODULE, 'N66118', inputStream})) end)('StreamUtil':getInstance())) of
                true ->
                (erlang:get({Response, '$class'})):sendError(Response, erlang:get(allbinary_java:static_key('HttpServletResponse', 'SC_NOT_FOUND')));
                false -> ok
            end
        end.

% throws ServletException, IOException
doGet(This, Request, Response) ->
        (erlang:get({This, '$class'})):processRequest(This, Request, Response).

% throws ServletException, IOException
doPost(This, Request, Response) ->
        (erlang:get({This, '$class'})):processRequest(This, Request, Response).

getServletInfo(This) ->
        "Serves Up Image From Local or Cloud".

