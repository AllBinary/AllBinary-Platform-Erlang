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
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderItemsRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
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
            (fun(Target_N66561) -> (get({Target_N66561, '$class'})):setStatus(Target_N66561, get({This, id}), get({This, groupId}), get({local, newStatus})) end)('OrderItemsEntityFactory':getInstance()),
            case (fun(Target_N66622) -> (get({Target_N66622, '$class'})):contains(Target_N66622, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "setOrderStatus(newStatus)");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view order table",
            case (fun(Target_N66780) -> (get({Target_N66780, '$class'})):contains(Target_N66780, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus(newStatus)", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
setOrderStatus(This, Argument1) ->
    'TagHelper':setOrderStatus(This, Argument1).

setOrderStatus(This) ->
        try
        try
            Success = allbinary_java:string_concat(["Status successfully set to: ", get({This, status})]),
            (fun(Target_N67041) -> (get({Target_N67041, '$class'})):setStatus(Target_N67041, get({This, id}), get({This, groupId}), get({This, status})) end)('OrderItemsEntityFactory':getInstance()),
            case (fun(Target_N67105) -> (get({Target_N67105, '$class'})):contains(Target_N67105, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "setOrderStatus(newStatus)");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view order table",
            case (fun(Target_N67263) -> (get({Target_N67263, '$class'})):contains(Target_N67263, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus(newStatus)", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

