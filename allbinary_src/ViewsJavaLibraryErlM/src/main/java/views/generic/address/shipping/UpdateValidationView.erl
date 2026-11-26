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
% package views.generic.address.shipping
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('UpdateValidationView').
-allbinary_package('views.generic.address.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['ShippingAddressView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ShippingAddressView', Function, Arguments).

init_fields(This) ->
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'ShippingAddressView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
isValid(This) ->
        try
        erlang:put({This, streetAddress}, 'StreetAddress':new((erlang:get({This, '$class'})):getRequest(This))),
        case ((fun(Target_N65895) -> (erlang:get({Target_N65895, '$class'})):isValid(Target_N65895) end)(erlang:get({This, streetAddress})) =:= false) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):isValid(Target_N65962) end)(erlang:get({This, streetAddress}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):validationInfo(Target_N66026) end)(erlang:get({This, streetAddress})).

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'ShippingAddressView':getTransformInfoInterface(This).

