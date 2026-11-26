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
% import admin.taghelpers.CustomLoaderHelperFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomLoaderTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTagSupport']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTagSupport', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, webappPath, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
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

setCommand(This, Command) when (is_list(Command) orelse Command =:= undefined) ->
        erlang:put({This, command}, Command);
setCommand(This, Argument1) ->
    'CustomTagSupport':setCommand(This, Argument1).

setWebappPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, webappPath}, Value);
setWebappPath(This, Argument1) ->
    'CustomTagSupport':setWebappPath(This, Argument1).

% throws LicensingException
setCustomLoaderWebappPath(This) ->
        try
            AnyType = (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):getInstance(Target_N66275, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('CustomLoaderHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            MethodParams = array:from_list([erlang:get({erlang:get({This, webappPath}), '$class'})]),
            MethodArgs = array:from_list([erlang:get({This, webappPath})]),
            SetMethod = 'Class':getMethod(HelperClass, "setWebappPath", MethodParams),
            (erlang:get({SetMethod, '$class'})):invoke(SetMethod, AnyType, MethodArgs)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):contains(Target_N66824, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):putF(Target_N66883, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (erlang:get({This, command}) =/= undefined) of
                true ->
                erlang:put({This, propertiesHashMap}, (fun(Target_N66992) -> (erlang:get({Target_N66992, '$class'})):createHashMap(Target_N66992) end)('StdUtil':getInstance())),
                case ((fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):compareTo(Target_N67025, erlang:get(allbinary_java:static_key('GLOBALS2', 'SET'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setCustomLoaderWebappPath(This);
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

