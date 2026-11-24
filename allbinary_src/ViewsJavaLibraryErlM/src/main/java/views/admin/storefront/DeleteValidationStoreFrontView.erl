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
% package views.admin.storefront
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DeleteValidationStoreFrontView').
-allbinary_package('views.admin.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['StoreFrontComponent']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreFrontComponent', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'StoreFrontComponent':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            put({local, valid}, true),
            case ((get({get({This, newStoreFrontInterface}), '$class'})):isNameValid(get({This, newStoreFrontInterface})) =:= false) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case ('StoreFrontFactory':getInstance((get({get({This, newStoreFrontInterface}), '$class'})):getName(get({This, newStoreFrontInterface}))) =:= undefined) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            put({This, newStoreFrontInterface}, 'StoreFrontFactory':getInstance((get({get({This, newStoreFrontInterface}), '$class'})):getName(get({This, newStoreFrontInterface})))),
            throw({'$return', get({local, valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66357) -> (get({Target_N66357, '$class'})):contains(Target_N66357, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((get({get({This, newStoreFrontInterface}), '$class'})):isNameValid(get({This, newStoreFrontInterface})) =:= false) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, newStoreFrontInterface}), '$class'})):nameValidationInfo(get({This, newStoreFrontInterface})));
                false -> ok
            end,
            case ('StoreFrontFactory':getInstance((get({get({This, newStoreFrontInterface}), '$class'})):getName(get({This, newStoreFrontInterface}))) =:= undefined) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([get({This, newStoreFrontInterface}), " does not exist.<br>"]));
                false -> ok
            end,
            throw({'$return', "Unkown Error"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66811) -> (get({Target_N66811, '$class'})):contains(Target_N66811, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'StoreFrontComponent':getTransformInfoInterface(This).

