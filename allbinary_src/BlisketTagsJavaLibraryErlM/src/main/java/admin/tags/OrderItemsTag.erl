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
% import admin.taghelpers.OrderItemsHelperFactory
% import admin.taghelpers.OrderItemsRequestHelperFactory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderItemsTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, status, undefined),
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
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'OrderItemsHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'OrderItemsRequestHelperFactory':new()).

setStatus(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, status}, Value);
setStatus(This, Argument1) ->
    'TableTag':setStatus(This, Argument1).

% throws LicensingException
setOrderStatus(This) ->
        try
        try
            AnyType = (fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):getInstance(Target_N66186, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('OrderItemsRequestHelperFactory':new()),
            case (erlang:get({This, status}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66159', helperClass}, erlang:get({AnyType, '$class'})),
                erlang:put({local, ?MODULE, 'N66159', method}, 'Class':getMethod(erlang:get({local, ?MODULE, 'N66159', helperClass}), "setOrderStatus", undefined)),
                erlang:put({local, ?MODULE, 'N66159', result}, (fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):invoke(Target_N66686, AnyType, undefined) end)(erlang:get({local, ?MODULE, 'N66159', method}))),
                throw({'$return', erlang:get({local, ?MODULE, 'N66159', result})});
                false ->
                erlang:put({local, ?MODULE, 'N66159', helperClass}, erlang:get({AnyType, '$class'})),
                MethodParams = array:from_list([erlang:get({erlang:get({This, status}), '$class'})]),
                erlang:put({local, ?MODULE, 'N66159', method}, 'Class':getMethod(erlang:get({local, ?MODULE, 'N66159', helperClass}), "setOrderStatus", MethodParams)),
                MethodArgs = array:from_list([erlang:get({This, status})]),
                erlang:put({local, ?MODULE, 'N66159', result}, (fun(Target_N66497) -> (erlang:get({Target_N66497, '$class'})):invoke(Target_N66497, AnyType, MethodArgs) end)(erlang:get({local, ?MODULE, 'N66159', method}))),
                throw({'$return', erlang:get({local, ?MODULE, 'N66159', result})})
            end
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
                    (fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):put(Target_N67109, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), erlang:get({This, status})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                    case ((fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):compareTo(Target_N67166, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SETSTATUS'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):print(Target_N67239, (erlang:get({This, '$class'})):setOrderStatus(This)) end)((fun(Target_N67246) -> (erlang:get({Target_N67246, '$class'})):getOut(Target_N67246) end)(erlang:get({This, pageContext})));
                        false ->
                        throw({'$return', 'TableTag':doStartTag(This)})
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

