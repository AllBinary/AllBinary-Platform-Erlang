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
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('ValidationView').
-allbinary_package('views.generic.address.billing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['BillingAddressesView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BillingAddressesView', Function, Arguments).

init_fields(This) ->
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'BillingAddressesView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        BillingAddressesEntity = 'BillingAddressesEntity':new((fun(Target_N65876) -> (erlang:get({Target_N65876, '$class'})):getUserName(Target_N65876) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        erlang:put({This, streetAddresses}, (erlang:get({BillingAddressesEntity, '$class'})):get(BillingAddressesEntity)),
        case (erlang:get({This, streetAddresses}) =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case ((fun(Target_N66006) -> (erlang:get({Target_N66006, '$class'})):size(Target_N66006) end)(erlang:get({This, streetAddresses})) < 1) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        "No Billing Addresses to display.<br />".

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'BillingAddressesView':getTransformInfoInterface(This).

