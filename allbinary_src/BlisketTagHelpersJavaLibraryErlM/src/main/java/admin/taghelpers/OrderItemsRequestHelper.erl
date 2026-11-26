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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        erlang:put({This, id}, (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):getParameter(Target_N66277, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)(erlang:get({This, request}))),
        erlang:put({This, groupId}, (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):getParameter(Target_N66335, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP'))) end)(erlang:get({This, request}))),
        erlang:put({This, status}, (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):getParameter(Target_N66393, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))) end)(erlang:get({This, request}))).

setOrderStatus(This, NewStatus) when (is_list(NewStatus) orelse NewStatus =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66450', newStatus}, NewStatus),
        try
        try
            case (erlang:get({local, ?MODULE, 'N66450', newStatus}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66450', newStatus}, erlang:get({This, status}));
                false -> ok
            end,
            Success = allbinary_java:string_concat(["Status successfully set to: ", erlang:get({local, ?MODULE, 'N66450', newStatus})]),
            (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):setStatus(Target_N66561, erlang:get({This, id}), erlang:get({This, groupId}), erlang:get({local, ?MODULE, 'N66450', newStatus})) end)('OrderItemsEntityFactory':getInstance()),
            case (fun(Target_N66622) -> (erlang:get({Target_N66622, '$class'})):contains(Target_N66622, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):putF(Target_N66681, Success, This, "setOrderStatus(newStatus)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view order table",
            case (fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):contains(Target_N66780, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66839) -> (erlang:get({Target_N66839, '$class'})):put(Target_N66839, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus(newStatus)", E) end)(erlang:get({This, logUtil}));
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
            Success = allbinary_java:string_concat(["Status successfully set to: ", erlang:get({This, status})]),
            (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):setStatus(Target_N67041, erlang:get({This, id}), erlang:get({This, groupId}), erlang:get({This, status})) end)('OrderItemsEntityFactory':getInstance()),
            case (fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):contains(Target_N67105, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67164) -> (erlang:get({Target_N67164, '$class'})):putF(Target_N67164, Success, This, "setOrderStatus(newStatus)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view order table",
            case (fun(Target_N67263) -> (erlang:get({Target_N67263, '$class'})):contains(Target_N67263, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67322) -> (erlang:get({Target_N67322, '$class'})):put(Target_N67322, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setOrderStatus(newStatus)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

