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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'StoreFrontComponent':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66039', valid}, true),
            case ((fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):isNameValid(Target_N66105) end)(erlang:get({This, newStoreFrontInterface})) =:= false) of
                true ->
                erlang:put({local, ?MODULE, 'N66039', valid}, false);
                false -> ok
            end,
            case ('StoreFrontFactory':getInstance((fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):getName(Target_N66206) end)(erlang:get({This, newStoreFrontInterface}))) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66039', valid}, false);
                false -> ok
            end,
            erlang:put({This, newStoreFrontInterface}, 'StoreFrontFactory':getInstance((fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):getName(Target_N66307) end)(erlang:get({This, newStoreFrontInterface})))),
            throw({'$return', erlang:get({local, ?MODULE, 'N66039', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):contains(Target_N66357, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):put(Target_N66416, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66602) -> (erlang:get({Target_N66602, '$class'})):isNameValid(Target_N66602) end)(erlang:get({This, newStoreFrontInterface})) =:= false) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66663) -> (erlang:get({Target_N66663, '$class'})):nameValidationInfo(Target_N66663) end)(erlang:get({This, newStoreFrontInterface})));
                false -> ok
            end,
            case ('StoreFrontFactory':getInstance((fun(Target_N66712) -> (erlang:get({Target_N66712, '$class'})):getName(Target_N66712) end)(erlang:get({This, newStoreFrontInterface}))) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([erlang:get({This, newStoreFrontInterface}), " does not exist.<br>"]));
                false -> ok
            end,
            throw({'$return', "Unkown Error"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):contains(Target_N66811, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66870) -> (erlang:get({Target_N66870, '$class'})):put(Target_N66870, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

