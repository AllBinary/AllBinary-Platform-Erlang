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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.money.tax.TaxFactory
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('UpdateTaxValidationView').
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
        StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):getStoreName(Target_N66171) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
        case ((fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):isValid(Target_N66215, erlang:get({This, streetAddress}), StoreFrontInterface) end)((fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):getInstance(Target_N66222, erlang:get({This, abeClientInformation}), StoreFrontInterface) end)('TaxFactory':getInstance())) =:= false) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        BillingAddressesEntity = 'ShippingAddressesEntity':new((fun(Target_N66360) -> (erlang:get({Target_N66360, '$class'})):getUserName(Target_N66360) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        StreetAddressList = (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity),
        case (StreetAddressList =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66089', count}, 0),
        Size = (erlang:get({StreetAddressList, '$class'})):size(StreetAddressList),
        lists:foreach(fun(Index) ->
            AStreetAddress = (erlang:get({StreetAddressList, '$class'})):get(StreetAddressList, Index),
            case ((fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):compareTo(Target_N66641, erlang:get(allbinary_java:static_key('ShippingAddressData', 'TAX'))) end)((erlang:get({AStreetAddress, '$class'})):getName(AStreetAddress)) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66089', count}, erlang:get({local, ?MODULE, 'N66089', count}) + 1);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        case (erlang:get({local, ?MODULE, 'N66089', count}) =/= 1) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        "Unable to update tax location.".

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'ShippingAddressView':getTransformInfoInterface(This).

