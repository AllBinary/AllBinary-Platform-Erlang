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
% package views.generic.address.billing
% import org.allbinary.business.user.address.StreetAddressData
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('EditValidationView').
-allbinary_package('views.generic.address.billing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['BillingAddressView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BillingAddressView', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, value, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'BillingAddressView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, value}, (fun(Target_N65882) -> (erlang:get({Target_N65882, '$class'})):getParameter(Target_N65882, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID'))) end)((fun(Target_N65889) -> (erlang:get({Target_N65889, '$class'})):getRequest(Target_N65889) end)((erlang:get({This, '$class'})):getPageContext(This)))).

isValid(This) ->
        try
        case ((fun(Target_N65990) -> (erlang:get({Target_N65990, '$class'})):getUserName(Target_N65990) end)((erlang:get({This, '$class'})):getWeblisketSession(This)) =/= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        BillingAddressesEntity = 'BillingAddressesEntity':new((fun(Target_N66065) -> (erlang:get({Target_N66065, '$class'})):getUserName(Target_N66065) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        erlang:put({This, streetAddress}, (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity, erlang:get({This, value}))),
        case (erlang:get({This, streetAddress}) =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):isValid(Target_N66220) end)(erlang:get({This, streetAddress}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        (fun(Target_N66273) -> (erlang:get({Target_N66273, '$class'})):validationInfo(Target_N66273) end)(erlang:get({This, streetAddress})).

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'BillingAddressView':getTransformInfoInterface(This).

