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
% import javax.servlet.jsp.JspTagException
% import javax.servlet.jsp.tagext.TagSupport
% import admin.taghelpers.StoreFrontsHelperFactory
% import admin.taghelpers.StoreFrontsRequestHelperFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontsTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TableTag':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):setTagHelperFactory(This, 'StoreFrontsHelperFactory':new()),
        (get({This, '$class'})):setTagRequestHelperFactory(This, 'StoreFrontsRequestHelperFactory':new()).

% throws LicensingException
generateSelect(This) ->
        try
        try
            AnyType = (fun(Target_N66108) -> (get({Target_N66108, '$class'})):getInstance(Target_N66108, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)((get({This, '$class'})):getTagHelperFactoryInterface(This)),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "generateSelect", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
install(This) ->
        try
        try
            AnyType = (fun(Target_N66606) -> (get({Target_N66606, '$class'})):getInstance(Target_N66606, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)((get({This, '$class'})):getTagRequestHelperFactoryInterface(This)),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "install", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
sendStoreCreatedEmails(This) ->
        try
        try
            AnyType = (fun(Target_N67104) -> (get({Target_N67104, '$class'})):getInstance(Target_N67104, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)((get({This, '$class'})):getTagRequestHelperFactoryInterface(This)),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "sendStoreCreatedEmails", undefined),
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
            case (get({This, '$class'})):isEnabled(This) of
                true ->
                case ((get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    StoreFrontData = 'StoreFrontData':getInstance(),
                    case ((fun(Target_N67687) -> (get({Target_N67687, '$class'})):compareTo(Target_N67687, get({StoreFrontData, 'SELECT'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N68066) -> (get({Target_N68066, '$class'})):print(Target_N68066, (get({This, '$class'})):generateSelect(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                        false ->
                        case ((fun(Target_N67737) -> (get({Target_N67737, '$class'})):compareTo(Target_N67737, get({StoreFrontData, 'INSTALL'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N67883) -> (get({Target_N67883, '$class'})):put(Target_N67883, "current", (get({This, '$class'})):getCurrent(This)) end)((get({This, '$class'})):getPropertiesHashMap(This)),
                        (fun(Target_N67924) -> (get({Target_N67924, '$class'})):put(Target_N67924, "total", (get({This, '$class'})):getTotal(This)) end)((get({This, '$class'})):getPropertiesHashMap(This)),
                        case ((fun(Target_N67969) -> (get({Target_N67969, '$class'})):intValue(Target_N67969) end)((get({This, '$class'})):getCurrent(This)) =:= (fun(Target_N67988) -> (get({Target_N67988, '$class'})):intValue(Target_N67988) end)((get({This, '$class'})):getTotal(This))) of
                            true ->
                            throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))});
                            false -> ok
                        end,
                        (get({This, '$class'})):install(This);
                        false ->
                        case ((fun(Target_N67787) -> (get({Target_N67787, '$class'})):compareTo(Target_N67787, get({StoreFrontData, 'INSTALL_COMPLETE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (get({This, '$class'})):sendStoreCreatedEmails(This);
                        false ->
                        throw({'$return', 'TableTag':doStartTag(This)})
                    end
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

