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
% package tags.generic.address.billing
% import javax.servlet.jsp.JspTagException
% import org.allbinary.business.user.address.BillingAddressData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2

-module('BillingAddressTag').
-allbinary_package('tags.generic.address.billing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

init_fields(This) ->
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

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N65846) -> (erlang:get({Target_N65846, '$class'})):compareTo(Target_N65846, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.ValidationView");
                    false ->
                    case ((fun(Target_N65896) -> (erlang:get({Target_N65896, '$class'})):compareTo(Target_N65896, erlang:get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.EditValidationView");
                    false ->
                    case ((fun(Target_N65946) -> (erlang:get({Target_N65946, '$class'})):compareTo(Target_N65946, erlang:get(allbinary_java:static_key('GLOBALS2', 'NEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.NewValidationView");
                    false ->
                    case ((fun(Target_N65996) -> (erlang:get({Target_N65996, '$class'})):compareTo(Target_N65996, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.AddValidationView");
                    false ->
                    case ((fun(Target_N66049) -> (erlang:get({Target_N66049, '$class'})):compareTo(Target_N66049, erlang:get({erlang:get({This, commonStrings}), 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.DeleteValidationView");
                    false ->
                    case ((fun(Target_N66102) -> (erlang:get({Target_N66102, '$class'})):compareTo(Target_N66102, erlang:get(allbinary_java:static_key('BillingAddressData', 'SELECT'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.SelectValidationView");
                    false ->
                    case ((fun(Target_N66152) -> (erlang:get({Target_N66152, '$class'})):compareTo(Target_N66152, erlang:get(allbinary_java:static_key('BillingAddressData', 'SETTOSHIPPINGADDRESS'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Billing Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.billing.SetValidationView");
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (erlang:get({This, '$class'})):getCommand(This)])})
                end
                end
                end
                end
                end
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

