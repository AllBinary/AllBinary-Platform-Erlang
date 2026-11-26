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
% package views.admin.payment.gateways
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import views.admin.payment.gateway.PaymentGatewayViewAbstract
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('SelectExistingView').
-allbinary_package('views.admin.payment.gateways').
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

% throws Exception
view(This) ->
        try
        try
            PaymentGatewayEntityInterface = 'PaymentGatewayEntityFactory':getInstance(),
            ExistingGateways = (erlang:get({PaymentGatewayEntityInterface, '$class'})):findPaymentTypeVectorByStore(PaymentGatewayEntityInterface, (fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):getStoreName(Target_N66144) end)((erlang:get({This, '$class'})):getPaymentGatewayPrimaryKey(This))),
            throw({'$return', (fun(Target_N66184) -> (erlang:get({Target_N66184, '$class'})):view(Target_N66184) end)('PaymentGatewaysView':new((erlang:get({This, '$class'})):getTransformInfoInterface(This), ExistingGateways))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66242) -> (erlang:get({Target_N66242, '$class'})):contains(Target_N66242, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):put(Target_N66301, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

