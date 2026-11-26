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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, subject, undefined),
    allbinary_java:init_field(This, body, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CustomTagSupport':'$init'(This),
    init_fields(This),
        ok.

setSubject(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, subject}, Value);
setSubject(This, Argument1) ->
    'CustomTagSupport':setSubject(This, Argument1).

setBody(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, body}, Value);
setBody(This, Argument1) ->
    'CustomTagSupport':setBody(This, Argument1).

send(This) ->
        try
        try
            PropertiesHashMap = (fun(Target_N66180) -> (erlang:get({Target_N66180, '$class'})):createHashMap(Target_N66180) end)('StdUtil':getInstance()),
            (erlang:get({PropertiesHashMap, '$class'})):put(PropertiesHashMap, "Subject", erlang:get({This, subject})),
            (erlang:get({PropertiesHashMap, '$class'})):put(PropertiesHashMap, "Body", erlang:get({This, body})),
            AnyType = (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):getInstance(Target_N66307, PropertiesHashMap, erlang:get({This, pageContext})) end)('BasicTextEmailHelperFactory':new()),
            Method = (fun(Target_N66376) -> (erlang:get({Target_N66376, '$class'})):getMethod(Target_N66376, "send", undefined) end)(erlang:get({AnyType, '$class'})),
            (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', "Email Sent"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to Send Email.",
            case (fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):contains(Target_N66514, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):put(Target_N66573, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "send()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):print(Target_N66708, (erlang:get({This, '$class'})):send(This)) end)((fun(Target_N66715) -> (erlang:get({Target_N66715, '$class'})):getOut(Target_N66715) end)(erlang:get({This, pageContext}))),
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

