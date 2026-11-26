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
% import org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AddTaxValidationView').
-allbinary_package('views.generic.address.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['ShippingAddressView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ShippingAddressView', Function, Arguments).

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
        'ShippingAddressView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
isValid(This) ->
        try
        try
            erlang:put({This, streetAddress}, 'StreetAddress':new((erlang:get({This, '$class'})):getRequest(This))),
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):getStoreName(Target_N66434) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            TaxInterface = (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):getInstance(Target_N66482, erlang:get({This, abeClientInformation}), StoreFrontInterface) end)('TaxFactory':getInstance()),
            case (TaxInterface =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((erlang:get({TaxInterface, '$class'})):isValid(TaxInterface, erlang:get({This, streetAddress}), StoreFrontInterface) =:= false) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            BillingAddressesEntity = 'ShippingAddressesEntity':new((fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):getUserName(Target_N66705) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            StreetAddressList = (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity),
            case (StreetAddressList =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Size = (erlang:get({StreetAddressList, '$class'})):size(StreetAddressList),
            lists:foreach(fun(Index) ->
                AStreetAddress = (erlang:get({StreetAddressList, '$class'})):get(StreetAddressList, Index),
                case ((fun(Target_N66963) -> (erlang:get({Target_N66963, '$class'})):compareTo(Target_N66963, erlang:get(allbinary_java:static_key('ShippingAddressData', 'TAX'))) end)((erlang:get({AStreetAddress, '$class'})):getName(AStreetAddress)) =:= 0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67140) -> (erlang:get({Target_N67140, '$class'})):contains(Target_N67140, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67199) -> (erlang:get({Target_N67199, '$class'})):put(Target_N67199, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):getStoreName(Target_N67417) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            TaxInterface = (fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):getInstance(Target_N67465, erlang:get({This, abeClientInformation}), StoreFrontInterface) end)('TaxFactory':getInstance()),
            case (TaxInterface =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Unable to Load Tax Component<br/>");
                false ->
                case ((erlang:get({TaxInterface, '$class'})):isValid(TaxInterface, erlang:get({This, streetAddress}), StoreFrontInterface) =:= false) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Unable to validate address with Tax Component<br/>");
                    false -> ok
                end
            end,
            BillingAddressesEntity = 'ShippingAddressesEntity':new((fun(Target_N67709) -> (erlang:get({Target_N67709, '$class'})):getUserName(Target_N67709) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            StreetAddressList = (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity),
            Size = (erlang:get({StreetAddressList, '$class'})):size(StreetAddressList),
            lists:foreach(fun(Index) ->
                AStreetAddress = (erlang:get({StreetAddressList, '$class'})):get(StreetAddressList, Index),
                case ((fun(Target_N67920) -> (erlang:get({Target_N67920, '$class'})):compareTo(Target_N67920, erlang:get(allbinary_java:static_key('ShippingAddressData', 'TAX'))) end)((erlang:get({AStreetAddress, '$class'})):getName(AStreetAddress)) =:= 0) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Not a valid tax location<br/>");
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68104) -> (erlang:get({Target_N68104, '$class'})):contains(Target_N68104, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68163) -> (erlang:get({Target_N68163, '$class'})):put(Target_N68163, "Failed to create validateInfo", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Creating ValidationInfo"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'ShippingAddressView':getTransformInfoInterface(This).

