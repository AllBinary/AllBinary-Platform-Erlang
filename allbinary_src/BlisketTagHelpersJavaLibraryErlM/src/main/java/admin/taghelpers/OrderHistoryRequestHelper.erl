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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, groupId, undefined),
    allbinary_java:init_field(This, status, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, id}, (fun(Target_N66589) -> (erlang:get({Target_N66589, '$class'})):getParameter(Target_N66589, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)(erlang:get({This, request}))),
        erlang:put({This, groupId}, (fun(Target_N66647) -> (erlang:get({Target_N66647, '$class'})):getParameter(Target_N66647, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP'))) end)(erlang:get({This, request}))),
        erlang:put({This, status}, (fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):getParameter(Target_N66705, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))) end)(erlang:get({This, request}))).

setOrderStatus(This) ->
        try
        try
            case ((fun(Target_N66785) -> (erlang:get({Target_N66785, '$class'})):compareTo(Target_N66785, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, groupId})) =/= 0) of
                true ->
                case (fun(Target_N66844) -> (erlang:get({Target_N66844, '$class'})):isEverythingShipped(Target_N66844, erlang:get({This, id})) end)('OrderItemsEntityFactory':getInstance()) of
                    true ->
                    erlang:put({This, status}, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')));
                    false ->
                    erlang:put({This, status}, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))
                end;
                false -> ok
            end,
            Success = allbinary_java:string_concat(["Status successfully set to: ", erlang:get({This, status})]),
            (fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):setStatus(Target_N67026, erlang:get({This, id}), erlang:get({This, status})) end)('OrderHistoryEntityFactory':getInstance()),
            case (fun(Target_N67079) -> (erlang:get({Target_N67079, '$class'})):contains(Target_N67079, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):putF(Target_N67138, "Success", This, "setOrderStatus()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set order status",
            case (fun(Target_N67233) -> (erlang:get({Target_N67233, '$class'})):contains(Target_N67233, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):put(Target_N67292, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setOrderStatus(This, NewStatus) when (is_list(NewStatus) orelse NewStatus =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67408', newStatus}, NewStatus),
        try
        try
            case (erlang:get({local, ?MODULE, 'N67408', newStatus}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67408', newStatus}, erlang:get({This, status}));
                false -> ok
            end,
            Success = allbinary_java:string_concat(["Status successfully set to: ", erlang:get({local, ?MODULE, 'N67408', newStatus})]),
            (fun(Target_N67519) -> (erlang:get({Target_N67519, '$class'})):setStatus(Target_N67519, erlang:get({This, id}), erlang:get({local, ?MODULE, 'N67408', newStatus})) end)('OrderHistoryEntityFactory':getInstance()),
            OrderHistory = (fun(Target_N67584) -> (erlang:get({Target_N67584, '$class'})):getOrder(Target_N67584, erlang:get({This, id})) end)('OrderHistoryEntityFactory':getInstance()),
            (fun(Target_N67641) -> (erlang:get({Target_N67641, '$class'})):process(Target_N67641) end)('OrderStatusEmail':new(erlang:get({This, abeClientInformation}), OrderHistory)),
            case (fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):contains(Target_N67687, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67746) -> (erlang:get({Target_N67746, '$class'})):putF(Target_N67746, "Success", This, "setOrderStatus()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view order table",
            case (fun(Target_N67841) -> (erlang:get({Target_N67841, '$class'})):contains(Target_N67841, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):put(Target_N67900, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus(newStatus)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
setOrderStatus(This, Argument1) ->
    'TagHelper':setOrderStatus(This, Argument1).

