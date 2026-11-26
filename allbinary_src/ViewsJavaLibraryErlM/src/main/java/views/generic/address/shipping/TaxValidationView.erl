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
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('TaxValidationView').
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

isValid(This) ->
        try
        BillingAddressesEntity = 'ShippingAddressesEntity':new((fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):getUserName(Target_N66026) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        StreetAddressList = (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity),
        case (StreetAddressList =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Size = (erlang:get({StreetAddressList, '$class'})):size(StreetAddressList),
        lists:foreach(fun(Index) ->
            AStreetAddress = (erlang:get({StreetAddressList, '$class'})):get(StreetAddressList, Index),
            case ((fun(Target_N66280) -> (erlang:get({Target_N66280, '$class'})):compareTo(Target_N66280, erlang:get(allbinary_java:static_key('ShippingAddressData', 'TAX'))) end)((erlang:get({AStreetAddress, '$class'})):getName(AStreetAddress)) =:= 0) of
                true ->
                erlang:put({This, streetAddress}, AStreetAddress),
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'ShippingAddressView':getTransformInfoInterface(This).

