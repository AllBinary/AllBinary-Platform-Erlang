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
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('ValidationView').
-allbinary_package('views.generic.address.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['ShippingAddressesView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ShippingAddressesView', Function, Arguments).

init_fields(This) ->
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'ShippingAddressesView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        BillingAddressesEntity = 'ShippingAddressesEntity':new((fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):getUserName(Target_N65911) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        erlang:put({This, streetAddressList}, (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity)),
        case (erlang:get({This, streetAddressList}) =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Size = (fun(Target_N66052) -> (erlang:get({Target_N66052, '$class'})):size(Target_N66052) end)(erlang:get({This, streetAddressList})),
        lists:foreach(fun(Index) ->
            StreetAddress = (fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):get(Target_N66105, Index) end)(erlang:get({This, streetAddressList})),
            case ((erlang:get({StreetAddress, '$class'})):isValid(StreetAddress) =:= false) of
                true ->
                (fun(Target_N66205) -> (erlang:get({Target_N66205, '$class'})):remove(Target_N66205, StreetAddress) end)(erlang:get({This, streetAddressList}));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        case ((fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):size(Target_N66309) end)(erlang:get({This, streetAddressList})) < 1) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        "No Shipping Addresses to display.<br />".

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'ShippingAddressesView':getTransformInfoInterface(This).

