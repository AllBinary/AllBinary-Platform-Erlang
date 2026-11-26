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
% package admin.taghelpers
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.order.Order
% import org.allbinary.business.user.commerce.inventory.order.OrderInterface
% import org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, request, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, propertiesHashMap}, PropertiesHashMap),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        StoreName = (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        case (not (fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):isEmpty(Target_N66850, StoreName) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false -> ok
        end,
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext}))).

setPaymentGateway(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67049', paymentGatewayBoolean}, false),
            erlang:put({local, ?MODULE, 'N67049', orderInterface}, (fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):getOrder(Target_N67119) end)(erlang:get({This, weblisketSession}))),
            RequestPaymentGateway = (fun(Target_N67168) -> (erlang:get({Target_N67168, '$class'})):getParameter(Target_N67168, (fun(Target_N67188) -> (erlang:get({Target_N67188, '$class'})):toString(Target_N67188) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))) end)(erlang:get({This, request})),
            case (not (fun(Target_N67250) -> (erlang:get({Target_N67250, '$class'})):isEmpty(Target_N67250, RequestPaymentGateway) end)('StringValidationUtil':getInstance())) of
                true ->
                (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):setPaymentMethod(Target_N67294, RequestPaymentGateway) end)(erlang:get({This, weblisketSession})),
                (fun(Target_N67328) -> (erlang:get({Target_N67328, '$class'})):setPaymentMethod(Target_N67328, RequestPaymentGateway) end)(erlang:get({local, ?MODULE, 'N67049', orderInterface})),
                erlang:put({local, ?MODULE, 'N67049', paymentGatewayBoolean}, true);
                false -> ok
            end,
            PaymentGatewayEntityInterface = 'PaymentGatewayEntityFactory':getInstance(),
            PaymentTypeVector = (erlang:get({PaymentGatewayEntityInterface, '$class'})):findPaymentTypeVectorByStore(PaymentGatewayEntityInterface, (fun(Target_N67479) -> (erlang:get({Target_N67479, '$class'})):getStoreName(Target_N67479) end)(erlang:get({This, weblisketSession}))),
            case ((erlang:get({PaymentTypeVector, '$class'})):size(PaymentTypeVector) =:= 1) of
                true ->
                PaymentType = (erlang:get({PaymentTypeVector, '$class'})):get(PaymentTypeVector, 0),
                PaymentGatewayInterface = (erlang:get({PaymentGatewayEntityInterface, '$class'})):getPaymentGatewayInterface(PaymentGatewayEntityInterface, (fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):getStoreName(Target_N67642) end)(erlang:get({This, weblisketSession})), PaymentType),
                PaymentGateway = (erlang:get({PaymentGatewayInterface, '$class'})):getName(PaymentGatewayInterface),
                (fun(Target_N67742) -> (erlang:get({Target_N67742, '$class'})):setPaymentMethod(Target_N67742, PaymentGateway) end)(erlang:get({This, weblisketSession})),
                (fun(Target_N67776) -> (erlang:get({Target_N67776, '$class'})):setPaymentMethod(Target_N67776, PaymentGateway) end)(erlang:get({local, ?MODULE, 'N67049', orderInterface})),
                erlang:put({local, ?MODULE, 'N67049', paymentGatewayBoolean}, true);
                false -> ok
            end,
            case (fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):contains(Target_N67843, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N67049', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N67941) -> (erlang:get({Target_N67941, '$class'})):append(Target_N67941, "Successfully set PaymentGateway Order: ") end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                (fun(Target_N67968) -> (erlang:get({Target_N67968, '$class'})):append(Target_N67968, (fun(Target_N67985) -> (erlang:get({Target_N67985, '$class'})):getId(Target_N67985) end)(erlang:get({local, ?MODULE, 'N67049', orderInterface}))) end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                (fun(Target_N68007) -> (erlang:get({Target_N68007, '$class'})):append(Target_N68007, " to: ") end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                (fun(Target_N68034) -> (erlang:get({Target_N68034, '$class'})):append(Target_N68034, (fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):getPaymentMethod(Target_N68051) end)(erlang:get({local, ?MODULE, 'N67049', orderInterface}))) end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                (fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):putF(Target_N68073, (fun(Target_N68093) -> (erlang:get({Target_N68093, '$class'})):toString(Target_N68093) end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})), This, "setPaymentGateway()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N67049', paymentGatewayBoolean})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):contains(Target_N68149, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N67049', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N68247) -> (erlang:get({Target_N68247, '$class'})):append(Target_N68247, "Failed to set PaymentGateway for Order: ") end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                try
                    erlang:put({local, ?MODULE, 'N67049', orderInterface}, (fun(Target_N68290) -> (erlang:get({Target_N68290, '$class'})):getOrder(Target_N68290) end)(erlang:get({This, weblisketSession}))),
                    case (erlang:get({local, ?MODULE, 'N67049', orderInterface}) =/= undefined) of
                        true ->
                        (fun(Target_N68352) -> (erlang:get({Target_N68352, '$class'})):append(Target_N68352, (fun(Target_N68369) -> (erlang:get({Target_N68369, '$class'})):getId(Target_N68369) end)(erlang:get({local, ?MODULE, 'N67049', orderInterface}))) end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                        (fun(Target_N68391) -> (erlang:get({Target_N68391, '$class'})):append(Target_N68391, " to: ") end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})),
                        (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):append(Target_N68418, (fun(Target_N68435) -> (erlang:get({Target_N68435, '$class'})):getPaymentMethod(Target_N68435) end)(erlang:get({local, ?MODULE, 'N67049', orderInterface}))) end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer}));
                        false -> ok
                    end
                catch _:Ex when Ex =/= '$break', Ex =/= '$continue', (not is_tuple(Ex) orelse element(1, Ex) =/= '$return') ->
                    (fun(Target_N68472) -> (erlang:get({Target_N68472, '$class'})):append(Target_N68472, " Exception Getting") end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer}))
                end,
                (fun(Target_N68521) -> (erlang:get({Target_N68521, '$class'})):put(Target_N68521, (fun(Target_N68541) -> (erlang:get({Target_N68541, '$class'})):toString(Target_N68541) end)(erlang:get({local, ?MODULE, 'N67049', stringBuffer})), This, "setPaymentGateway()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

process(This) ->
        try
        try
            Order = (fun(Target_N68669) -> (erlang:get({Target_N68669, '$class'})):getOrder(Target_N68669) end)(erlang:get({This, weblisketSession})),
            (erlang:get({Order, '$class'})):setStoreName(Order, (fun(Target_N68724) -> (erlang:get({Target_N68724, '$class'})):getName(Target_N68724) end)(erlang:get({This, storeFrontInterface}))),
            Result = (fun(Target_N68757) -> (erlang:get({Target_N68757, '$class'})):process(Target_N68757, (fun(Target_N68782) -> (erlang:get({Target_N68782, '$class'})):getUserName(Target_N68782) end)(erlang:get({This, weblisketSession})), Order) end)('OrderProcessorUtil':getInstance()),
            case (fun(Target_N68842) -> (erlang:get({Target_N68842, '$class'})):contains(Target_N68842, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68901) -> (erlang:get({Target_N68901, '$class'})):putF(Target_N68901, allbinary_java:string_concat(["Successfully Processed Order: ", Result]), This, "processOrder()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Failed to Process Order: "),
            try
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69080) -> (erlang:get({Target_N69080, '$class'})):getId(Target_N69080) end)((fun(Target_N69087) -> (erlang:get({Target_N69087, '$class'})):getOrder(Target_N69087) end)(erlang:get({This, weblisketSession}))))
            catch _:Ex when Ex =/= '$break', Ex =/= '$continue', (not is_tuple(Ex) orelse element(1, Ex) =/= '$return') ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Exception Getting Id")
            end,
            Error = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N69224) -> (erlang:get({Target_N69224, '$class'})):contains(Target_N69224, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69283) -> (erlang:get({Target_N69283, '$class'})):put(Target_N69283, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

