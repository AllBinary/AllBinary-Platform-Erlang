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
% package views.admin.payment.gateway
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('GatewayView').
-allbinary_package('views.admin.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PaymentGatewayViewAbstract']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PaymentGatewayViewAbstract', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'PaymentGatewayViewAbstract':'$init'(This, TransformInfoInterface),
        init_fields(This).

getFormData(This, Request) ->
        'PaymentGatewayViewAbstract':getFormData(This, Request),
        case (fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):isEmpty(Target_N66123, (fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):getName(Target_N66148) end)((erlang:get({This, '$class'})):getPaymentGatewayPrimaryKey(This))) end)('StringValidationUtil':getInstance()) of
            true ->
            (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):setName(Target_N66177, (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):getPaymentMethod(Target_N66197) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)((erlang:get({This, '$class'})):getPaymentGatewayPrimaryKey(This));
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N66286) -> (erlang:get({Target_N66286, '$class'})):getPaymentGatewayInterface(Target_N66286, (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):getStoreName(Target_N66311) end)((erlang:get({This, '$class'})):getPaymentGatewayPrimaryKey(This)), (fun(Target_N66330) -> (erlang:get({Target_N66330, '$class'})):get(Target_N66330, (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):getName(Target_N66355) end)((erlang:get({This, '$class'})):getPaymentGatewayPrimaryKey(This))) end)('BasicPaymentTypeUtil':getInstance())) end)('PaymentGatewayEntityFactory':getInstance()),
            throw({'$return', (fun(Target_N66397) -> (erlang:get({Target_N66397, '$class'})):view(Target_N66397) end)('PaymentGatewayComponent':new((erlang:get({This, '$class'})):getTransformInfoInterface(This), PaymentGatewayInterface))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):contains(Target_N66455, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):put(Target_N66514, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "edit()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

