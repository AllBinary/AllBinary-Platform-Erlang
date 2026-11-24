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
% package tags.generic.payment
% import javax.servlet.jsp.JspTagException
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.StoreValidationTransformTag

-module('PaymentTag').
-allbinary_package('tags.generic.payment').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'StoreValidationTransformTag':'$init'(This),
    init_fields(This),
        ok.

% throws JspTagException
doStartTag(This) ->
        try
        try
            (get({This, '$class'})):setName(This, "Basic Payment View"),
            (get({This, '$class'})):setObjectFile(This, "views.generic.payment.ValidationView"),
            case ((get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((((fun(Target_N65874) -> (get({Target_N65874, '$class'})):compareTo(Target_N65874, get(allbinary_java:static_key('PaymentData', 'VIEW'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N65921) -> (get({Target_N65921, '$class'})):compareTo(Target_N65921, get(allbinary_java:static_key('PaymentData', 'CHANGE'))) end)((get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N65969) -> (get({Target_N65969, '$class'})):compareTo(Target_N65969, get(allbinary_java:static_key('PaymentData', 'ADDNEW'))) end)((get({This, '$class'})):getCommand(This)) =:= 0)) of
                    true ->
                    ok;
                    false ->
                    case ((fun(Target_N66020) -> (get({Target_N66020, '$class'})):compareTo(Target_N66020, get({get({This, commonStrings}), 'INSERT'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    ok;
                    false ->
                    case ((fun(Target_N66073) -> (get({Target_N66073, '$class'})):compareTo(Target_N66073, get({get({This, commonStrings}), 'DELETE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    throw({'$return', get({This, 'EVAL_BODY_INCLUDE'})});
                    false ->
                    case ((fun(Target_N66126) -> (get({Target_N66126, '$class'})):compareTo(Target_N66126, get(allbinary_java:static_key('PaymentData', 'SELECT'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    throw({'$return', get({This, 'EVAL_BODY_INCLUDE'})});
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (get({This, '$class'})):getCommand(This)])})
                end
                end
                end
                end,
                throw({'$return', 'StoreValidationTransformTag':doStartTag(This)});
                false -> ok
            end,
            erlang:error({'Exception', "Command Null"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('StoreValidationTransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

