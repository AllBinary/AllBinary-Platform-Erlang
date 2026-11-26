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
% package taghelpers
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import admin.taghelpers.TagHelper
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderHistoryHelper').
-allbinary_package('taghelpers').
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
    allbinary_java:init_field(This, streetAddress, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, groupId, undefined),
    allbinary_java:init_field(This, status, undefined),
    allbinary_java:init_field(This, newStatus, undefined),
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
        erlang:put({This, newStatus}, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')))),
        case (StoreName =/= undefined) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false -> ok
        end,
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, id}, (fun(Target_N67114) -> (erlang:get({Target_N67114, '$class'})):getParameter(Target_N67114, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)(erlang:get({This, request}))),
        erlang:put({This, groupId}, (fun(Target_N67172) -> (erlang:get({Target_N67172, '$class'})):getParameter(Target_N67172, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP'))) end)(erlang:get({This, request}))),
        case (erlang:get({This, newStatus}) =:= undefined) of
            true ->
            erlang:put({This, newStatus}, (fun(Target_N67257) -> (erlang:get({Target_N67257, '$class'})):getParameter(Target_N67257, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))) end)(erlang:get({This, request})));
            false -> ok
        end.

setOrderStatus(This) ->
        try
        try
            Success = allbinary_java:string_concat(["Status successfully set to: ", erlang:get({This, status})]),
            OrderReviewInterface = 'OrderHistoryFactory':getInstance(erlang:get({This, id})),
            Status = (erlang:get({OrderReviewInterface, '$class'})):getStatus(OrderReviewInterface),
            case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED'))) =:= 0) of
                true ->
                throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Order ", erlang:get({This, id})]), " Already Cancelled<br/>"])});
                false ->
                case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED'))) =:= 0) of
                true ->
                throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Order ", erlang:get({This, id})]), " Already Shipped. You can't cancel a shipped order.<br/>"])});
                false ->
                case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING'))) =:= 0) of
                true ->
                throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Order ", erlang:get({This, id})]), " has been cancelled.<br/>"])});
                false ->
                case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED'))) =:= 0) of
                true ->
                throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Order ", erlang:get({This, id})]), " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"])});
                false ->
                case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING'))) =:= 0) of
                true ->
                OrderHistoryEntityInterface = 'OrderHistoryEntityFactory':getInstance(),
                (erlang:get({OrderHistoryEntityInterface, '$class'})):setStatus(OrderHistoryEntityInterface, erlang:get({This, id}), erlang:get({This, newStatus})),
                throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Order ", erlang:get({This, id})]), " has been cancelled.<br/>"])});
                false -> ok
            end
            end
            end
            end
            end,
            case (fun(Target_N68011) -> (erlang:get({Target_N68011, '$class'})):contains(Target_N68011, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68070) -> (erlang:get({Target_N68070, '$class'})):putF(Target_N68070, Success, This, "setOrderStatus()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Setting Order Status"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set order status",
            case (fun(Target_N68165) -> (erlang:get({Target_N68165, '$class'})):contains(Target_N68165, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68224) -> (erlang:get({Target_N68224, '$class'})):put(Target_N68224, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br/>"]), "Exception: "]), E]), "<br/>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

