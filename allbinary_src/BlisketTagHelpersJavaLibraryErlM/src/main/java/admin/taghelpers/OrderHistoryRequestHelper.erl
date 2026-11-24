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
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderHistoryRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, groupId, undefined),
    allbinary_java:init_field(This, status, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, id}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderData', 'ID')))),
        put({This, groupId}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingMethodData', 'GROUP')))),
        put({This, status}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'STATUS')))).

setOrderStatus(This) ->
        try
        try
            case ((get({get({This, groupId}), '$class'})):compareTo(get({This, groupId}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})) =/= 0) of
                true ->
                case (fun(Target_N66844) -> (get({Target_N66844, '$class'})):isEverythingShipped(Target_N66844, get({This, id})) end)('OrderItemsEntityFactory':getInstance()) of
                    true ->
                    put({This, status}, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')));
                    false ->
                    put({This, status}, get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))
                end;
                false -> ok
            end,
            Success = allbinary_java:string_concat(["Status successfully set to: ", get({This, status})]),
            (fun(Target_N67026) -> (get({Target_N67026, '$class'})):setStatus(Target_N67026, get({This, id}), get({This, status})) end)('OrderHistoryEntityFactory':getInstance()),
            case (fun(Target_N67079) -> (get({Target_N67079, '$class'})):contains(Target_N67079, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Success", This, "setOrderStatus()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set order status",
            case (fun(Target_N67233) -> (get({Target_N67233, '$class'})):contains(Target_N67233, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setOrderStatus(This, NewStatus) when (is_list(NewStatus) orelse NewStatus =:= undefined) ->
        put({local, newStatus}, NewStatus),
        try
        try
            case (get({local, newStatus}) =:= undefined) of
                true ->
                put({local, newStatus}, get({This, status}));
                false -> ok
            end,
            Success = allbinary_java:string_concat(["Status successfully set to: ", get({local, newStatus})]),
            (fun(Target_N67519) -> (get({Target_N67519, '$class'})):setStatus(Target_N67519, get({This, id}), get({local, newStatus})) end)('OrderHistoryEntityFactory':getInstance()),
            OrderHistory = (fun(Target_N67584) -> (get({Target_N67584, '$class'})):getOrder(Target_N67584, get({This, id})) end)('OrderHistoryEntityFactory':getInstance()),
            (fun(Target_N67641) -> (get({Target_N67641, '$class'})):process(Target_N67641) end)('OrderStatusEmail':new(get({This, abeClientInformation}), OrderHistory)),
            case (fun(Target_N67687) -> (get({Target_N67687, '$class'})):contains(Target_N67687, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Success", This, "setOrderStatus()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view order table",
            case (fun(Target_N67841) -> (get({Target_N67841, '$class'})):contains(Target_N67841, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus(newStatus)", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
setOrderStatus(This, Argument1) ->
    'TagHelper':setOrderStatus(This, Argument1).

