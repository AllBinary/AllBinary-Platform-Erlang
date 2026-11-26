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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, storeName, undefined),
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

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeName}, Value);
setStoreName(This, Argument1) ->
    'CustomTagSupport':setStoreName(This, Argument1).

% throws LicensingException
isBasketEmpty(This) ->
        try
        try
            AnyType = (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):getInstance(Target_N66355, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('BasketHelperFactory':new()),
            Method = (fun(Target_N66427) -> (erlang:get({Target_N66427, '$class'})):getMethod(Target_N66427, "isBasketEmpty", undefined) end)(erlang:get({AnyType, '$class'})),
            EmptyBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
addItemToBasket(This) ->
        try
        try
            AnyType = (fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):getInstance(Target_N66826, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('BasketRequestHelperFactory':new()),
            Method = (fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):getMethod(Target_N66898, "addItemToBasket", undefined) end)(erlang:get({AnyType, '$class'})),
            EmptyBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
removeItemFromBasket(This) ->
        try
        try
            AnyType = (fun(Target_N67328) -> (erlang:get({Target_N67328, '$class'})):getInstance(Target_N67328, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('BasketRequestHelperFactory':new()),
            Method = (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):getMethod(Target_N67400, "removeItemFromBasket", undefined) end)(erlang:get({AnyType, '$class'})),
            EmptyBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
adjustBasket(This) ->
        try
        try
            AnyType = (fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):getInstance(Target_N67830, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('BasketRequestHelperFactory':new()),
            Method = (fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):getMethod(Target_N67902, "adjustBasket", undefined) end)(erlang:get({AnyType, '$class'})),
            EmptyBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({EmptyBoolean, '$class'})):booleanValue(EmptyBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (erlang:get({This, command}) =/= undefined) of
                true ->
                erlang:put({This, propertiesHashMap}, (fun(Target_N68366) -> (erlang:get({Target_N68366, '$class'})):createHashMap(Target_N68366) end)('StdUtil':getInstance())),
                (fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):put(Target_N68395, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})) end)(erlang:get({This, propertiesHashMap})),
                case ((fun(Target_N68460) -> (erlang:get({Target_N68460, '$class'})):compareTo(Target_N68460, erlang:get(allbinary_java:static_key('BasketData', 'INSERT'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (not (erlang:get({This, '$class'})):addItemToBasket(This)) of
                        true ->
                        (fun(Target_N68781) -> (erlang:get({Target_N68781, '$class'})):println(Target_N68781, "Item is not currently being sold.<p/>") end)((fun(Target_N68788) -> (erlang:get({Target_N68788, '$class'})):getOut(Target_N68788) end)(erlang:get({This, pageContext})));
                        false -> ok
                    end;
                    false ->
                    case ((fun(Target_N68510) -> (erlang:get({Target_N68510, '$class'})):compareTo(Target_N68510, erlang:get(allbinary_java:static_key('BasketData', 'DELETE'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):removeItemFromBasket(This);
                    false ->
                    case ((fun(Target_N68560) -> (erlang:get({Target_N68560, '$class'})):compareTo(Target_N68560, erlang:get(allbinary_java:static_key('BasketData', 'ADJUST'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):adjustBasket(This);
                    false ->
                    case ((fun(Target_N68610) -> (erlang:get({Target_N68610, '$class'})):compareTo(Target_N68610, erlang:get(allbinary_java:static_key('BasketData', 'ISEMPTY'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (erlang:get({This, '$class'})):isBasketEmpty(This) of
                        true ->
                        throw({'$return', erlang:get({This, 'EVAL_BODY_INCLUDE'})});
                        false ->
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false -> ok
                end
                end
                end
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

