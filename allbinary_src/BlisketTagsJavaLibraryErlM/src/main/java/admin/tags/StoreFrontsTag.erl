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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TableTag':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'StoreFrontsHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'StoreFrontsRequestHelperFactory':new()).

% throws LicensingException
generateSelect(This) ->
        try
        try
            AnyType = (fun(Target_N66108) -> (erlang:get({Target_N66108, '$class'})):getInstance(Target_N66108, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagHelperFactoryInterface(This)),
            Method = (fun(Target_N66176) -> (erlang:get({Target_N66176, '$class'})):getMethod(Target_N66176, "generateSelect", undefined) end)(erlang:get({AnyType, '$class'})),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
install(This) ->
        try
        try
            AnyType = (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):getInstance(Target_N66606, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagRequestHelperFactoryInterface(This)),
            Method = (fun(Target_N66674) -> (erlang:get({Target_N66674, '$class'})):getMethod(Target_N66674, "install", undefined) end)(erlang:get({AnyType, '$class'})),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
sendStoreCreatedEmails(This) ->
        try
        try
            AnyType = (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):getInstance(Target_N67104, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagRequestHelperFactoryInterface(This)),
            Method = (fun(Target_N67172) -> (erlang:get({Target_N67172, '$class'})):getMethod(Target_N67172, "sendStoreCreatedEmails", undefined) end)(erlang:get({AnyType, '$class'})),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (erlang:get({This, '$class'})):isEnabled(This) of
                true ->
                case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    StoreFrontData = 'StoreFrontData':getInstance(),
                    case ((fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):compareTo(Target_N67687, erlang:get({StoreFrontData, 'SELECT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N68066) -> (erlang:get({Target_N68066, '$class'})):print(Target_N68066, (erlang:get({This, '$class'})):generateSelect(This)) end)((fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):getOut(Target_N68073) end)(erlang:get({This, pageContext})));
                        false ->
                        case ((fun(Target_N67737) -> (erlang:get({Target_N67737, '$class'})):compareTo(Target_N67737, erlang:get({StoreFrontData, 'INSTALL'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N67883) -> (erlang:get({Target_N67883, '$class'})):put(Target_N67883, "current", (erlang:get({This, '$class'})):getCurrent(This)) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                        (fun(Target_N67924) -> (erlang:get({Target_N67924, '$class'})):put(Target_N67924, "total", (erlang:get({This, '$class'})):getTotal(This)) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                        case ((fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):intValue(Target_N67969) end)((erlang:get({This, '$class'})):getCurrent(This)) =:= (fun(Target_N67988) -> (erlang:get({Target_N67988, '$class'})):intValue(Target_N67988) end)((erlang:get({This, '$class'})):getTotal(This))) of
                            true ->
                            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))});
                            false -> ok
                        end,
                        (erlang:get({This, '$class'})):install(This);
                        false ->
                        case ((fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):compareTo(Target_N67787, erlang:get({StoreFrontData, 'INSTALL_COMPLETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (erlang:get({This, '$class'})):sendStoreCreatedEmails(This);
                        false ->
                        throw({'$return', 'TableTag':doStartTag(This)})
                    end
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

