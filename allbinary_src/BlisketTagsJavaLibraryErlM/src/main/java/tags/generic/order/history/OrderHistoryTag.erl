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
% package tags.generic.order.history
% import java.lang.reflect.Method
% import javax.servlet.jsp.JspTagException
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import taghelpers.OrderHistoryHelperFactory
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderHistoryTag').
-allbinary_package('tags.generic.order.history').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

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
    'StoreValidationTransformTag':'$init'(This),
    init_fields(This),
        ok.

setStatus(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, status}, Value);
setStatus(This, Argument1) ->
    'StoreValidationTransformTag':setStatus(This, Argument1).

% throws LicensingException
setOrderStatus(This) ->
        try
        try
            AnyType = (fun(Target_N66159) -> (erlang:get({Target_N66159, '$class'})):getInstance(Target_N66159, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('OrderHistoryHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "setOrderStatus", undefined),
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
            (erlang:get({This, '$class'})):setName(This, "Basic Order History View"),
            (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.order.history.ValidationView"),
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):compareTo(Target_N66764, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SETSTATUS'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):put(Target_N66915, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), erlang:get({This, status})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                    (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):print(Target_N66968, (erlang:get({This, '$class'})):setOrderStatus(This)) end)((fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):getOut(Target_N66975) end)(erlang:get({This, pageContext})));
                    false ->
                    case ((fun(Target_N66814) -> (erlang:get({Target_N66814, '$class'})):compareTo(Target_N66814, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    ok;
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (erlang:get({This, '$class'})):getCommand(This)])})
                end
                end,
                throw({'$return', 'StoreValidationTransformTag':doStartTag(This)});
                false -> ok
            end,
            erlang:error({'Exception', "Command Null"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('StoreValidationTransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

