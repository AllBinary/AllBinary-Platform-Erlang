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
% import admin.taghelpers.StoreFrontHelperFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTagSupport']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTagSupport', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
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

setCommand(This, Command) when (is_list(Command) orelse Command =:= undefined) ->
        put({This, command}, Command);
setCommand(This, Argument1) ->
    'CustomTagSupport':setCommand(This, Argument1).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, storeName}, Value);
setStoreName(This, Argument1) ->
    'CustomTagSupport':setStoreName(This, Argument1).

% throws LicensingException
getCurrentLocation(This) ->
        try
        try
            AnyType = (fun(Target_N66315) -> (get({Target_N66315, '$class'})):getInstance(Target_N66315, get({This, propertiesHashMap}), get({This, pageContext})) end)('StoreFrontHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "getCurrentLocation", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
getCurrentHomeLocation(This) ->
        try
        try
            AnyType = (fun(Target_N66817) -> (get({Target_N66817, '$class'})):getInstance(Target_N66817, get({This, propertiesHashMap}), get({This, pageContext})) end)('StoreFrontHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "getCurrentHomeLocation", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (get({This, command}) =/= undefined) of
                true ->
                put({This, propertiesHashMap}, (fun(Target_N67353) -> (get({Target_N67353, '$class'})):createHashMap(Target_N67353) end)('StdUtil':getInstance())),
                (get({get({This, propertiesHashMap}), '$class'})):put(get({This, propertiesHashMap}), get({'StoreFrontData':getInstance(), 'NAME'}), get({This, storeName})),
                case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'GETCURRENTLOCATION'))) =:= 0) of
                    true ->
                    (fun(Target_N67598) -> (get({Target_N67598, '$class'})):print(Target_N67598, (get({This, '$class'})):getCurrentLocation(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'GETCURRENTHOMELOCATION'))) =:= 0) of
                    true ->
                    (fun(Target_N67548) -> (get({Target_N67548, '$class'})):print(Target_N67548, (get({This, '$class'})):getCurrentHomeLocation(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                    false -> ok
                end
                end;
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

