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
% package admin.tags
% import java.lang.reflect.Method
% import java.util.HashMap
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.BasicTextEmailHelperFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import tags.CustomTagSupport
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicTextEmailTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTagSupport']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTagSupport', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, subject, undefined),
    allbinary_java:init_field(This, body, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CustomTagSupport':'$init'(This),
    init_fields(This),
        ok.

setSubject(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, subject}, Value);
setSubject(This, Argument1) ->
    'CustomTagSupport':setSubject(This, Argument1).

setBody(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, body}, Value);
setBody(This, Argument1) ->
    'CustomTagSupport':setBody(This, Argument1).

send(This) ->
        try
        try
            PropertiesHashMap = (fun(Target_N66180) -> (get({Target_N66180, '$class'})):createHashMap(Target_N66180) end)('StdUtil':getInstance()),
            (get({PropertiesHashMap, '$class'})):put(PropertiesHashMap, "Subject", get({This, subject})),
            (get({PropertiesHashMap, '$class'})):put(PropertiesHashMap, "Body", get({This, body})),
            AnyType = (fun(Target_N66307) -> (get({Target_N66307, '$class'})):getInstance(Target_N66307, PropertiesHashMap, get({This, pageContext})) end)('BasicTextEmailHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "send", undefined),
            (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', "Email Sent"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to Send Email.",
            case (fun(Target_N66514) -> (get({Target_N66514, '$class'})):contains(Target_N66514, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "send()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            (fun(Target_N66708) -> (get({Target_N66708, '$class'})):print(Target_N66708, (get({This, '$class'})):send(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
            throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

