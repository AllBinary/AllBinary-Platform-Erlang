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
% package tags.generic.address.shipping
% import javax.servlet.jsp.JspTagException
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2

-module('TaxAddressTag').
-allbinary_package('tags.generic.address.shipping').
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
                case ((fun(Target_N65811) -> (erlang:get({Target_N65811, '$class'})):compareTo(Target_N65811, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Shipping Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.shipping.TaxValidationView");
                    false ->
                    case ((fun(Target_N65861) -> (erlang:get({Target_N65861, '$class'})):compareTo(Target_N65861, erlang:get(allbinary_java:static_key('GLOBALS2', 'NEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Shipping Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.shipping.NewValidationView");
                    false ->
                    case ((fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):compareTo(Target_N65911, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Shipping Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.shipping.AddTaxValidationView");
                    false ->
                    case ((fun(Target_N65964) -> (erlang:get({Target_N65964, '$class'})):compareTo(Target_N65964, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Basic Shipping Address View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.address.shipping.UpdateTaxValidationView");
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (erlang:get({This, '$class'})):getCommand(This)])})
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

