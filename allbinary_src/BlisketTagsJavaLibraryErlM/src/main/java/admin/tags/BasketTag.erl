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
% import admin.taghelpers.BasketHelperFactory
% import admin.taghelpers.BasketRequestHelperFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.user.commerce.inventory.basket.BasketData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasketTag').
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
isBasketEmpty(This) ->
        try
        try
            AnyType = (fun(Target_N66355) -> (get({Target_N66355, '$class'})):getInstance(Target_N66355, get({This, propertiesHashMap}), get({This, pageContext})) end)('BasketHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "isBasketEmpty", undefined),
            EmptyBoolean = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
addItemToBasket(This) ->
        try
        try
            AnyType = (fun(Target_N66826) -> (get({Target_N66826, '$class'})):getInstance(Target_N66826, get({This, propertiesHashMap}), get({This, pageContext})) end)('BasketRequestHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "addItemToBasket", undefined),
            EmptyBoolean = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
removeItemFromBasket(This) ->
        try
        try
            AnyType = (fun(Target_N67328) -> (get({Target_N67328, '$class'})):getInstance(Target_N67328, get({This, propertiesHashMap}), get({This, pageContext})) end)('BasketRequestHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "removeItemFromBasket", undefined),
            EmptyBoolean = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
adjustBasket(This) ->
        try
        try
            AnyType = (fun(Target_N67830) -> (get({Target_N67830, '$class'})):getInstance(Target_N67830, get({This, propertiesHashMap}), get({This, pageContext})) end)('BasketRequestHelperFactory':new()),
            Method = (get({get({AnyType, '$class'}), '$class'})):getMethod(get({AnyType, '$class'}), "adjustBasket", undefined),
            EmptyBoolean = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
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
                put({This, propertiesHashMap}, (fun(Target_N68366) -> (get({Target_N68366, '$class'})):createHashMap(Target_N68366) end)('StdUtil':getInstance())),
                (get({get({This, propertiesHashMap}), '$class'})):put(get({This, propertiesHashMap}), get({'StoreFrontData':getInstance(), 'NAME'}), get({This, storeName})),
                case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('BasketData', 'INSERT'))) =:= 0) of
                    true ->
                    case (not (get({This, '$class'})):addItemToBasket(This)) of
                        true ->
                        (fun(Target_N68781) -> (get({Target_N68781, '$class'})):println(Target_N68781, "Item is not currently being sold.<p/>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                        false -> ok
                    end;
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('BasketData', 'DELETE'))) =:= 0) of
                    true ->
                    (get({This, '$class'})):removeItemFromBasket(This);
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('BasketData', 'ADJUST'))) =:= 0) of
                    true ->
                    (get({This, '$class'})):adjustBasket(This);
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('BasketData', 'ISEMPTY'))) =:= 0) of
                    true ->
                    case (get({This, '$class'})):isBasketEmpty(This) of
                        true ->
                        throw({'$return', get({This, 'EVAL_BODY_INCLUDE'})});
                        false ->
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false -> ok
                end
                end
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

