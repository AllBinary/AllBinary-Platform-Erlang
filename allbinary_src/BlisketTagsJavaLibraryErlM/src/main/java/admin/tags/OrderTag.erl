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
% import javax.servlet.jsp.tagext.TagSupport
% import admin.taghelpers.OrderHelperFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderTag').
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
process(This) ->
        try
        try
            AnyType = (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):getInstance(Target_N66395, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('OrderHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
setPaymentGateway(This) ->
        try
        try
            AnyType = (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):getInstance(Target_N66959, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('OrderHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "setPaymentGateway", undefined),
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
            case (erlang:get({This, command}) =/= undefined) of
                true ->
                erlang:put({This, propertiesHashMap}, (fun(Target_N67538) -> (erlang:get({Target_N67538, '$class'})):createHashMap(Target_N67538) end)('StdUtil':getInstance())),
                (fun(Target_N67567) -> (erlang:get({Target_N67567, '$class'})):put(Target_N67567, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})) end)(erlang:get({This, propertiesHashMap})),
                case ((fun(Target_N67632) -> (erlang:get({Target_N67632, '$class'})):compareTo(Target_N67632, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESS'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):process(This);
                    false ->
                    case ((fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):compareTo(Target_N67682, (fun(Target_N67702) -> (erlang:get({Target_N67702, '$class'})):toString(Target_N67702) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case ((erlang:get({This, '$class'})):setPaymentGateway(This) =:= true) of
                        true ->
                        throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))});
                        false -> ok
                    end;
                    false -> ok
                end
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

