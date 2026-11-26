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
% package views.business.context.modules.storefront.customizer.bodies.generic
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InsertGenericBodyValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.bodies.generic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['GenericBodyCustomizerView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GenericBodyCustomizerView', Function, Arguments).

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
        'GenericBodyCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        RequestHashMap = (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):toHashMap(Target_N66215) end)('RequestParams':new((erlang:get({This, '$class'})):getPageContext(This))),
        erlang:put({This, body}, 'GenericBodyValidation':new(RequestHashMap)).

% throws Exception
toXmlDoc(This) ->
        undefined.

isValid(This) ->
        try
        try
            case (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):contains(Target_N66420, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):putF(Target_N66479, "Started Validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            IsValid = (fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):isValid(Target_N66542) end)(erlang:get({This, body})),
            case (IsValid =:= true) of
                true ->
                (fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):insert(Target_N66617, (erlang:get({This, '$class'})):getTransformInfoInterface(This), erlang:get({This, body})) end)('CustomizerUtil':getInstance());
                false -> ok
            end,
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66713) -> (erlang:get({Target_N66713, '$class'})):contains(Target_N66713, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66772) -> (erlang:get({Target_N66772, '$class'})):put(Target_N66772, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):validationInfo(Target_N66971) end)(erlang:get({This, body}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67028) -> (erlang:get({Target_N67028, '$class'})):contains(Target_N67028, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67087) -> (erlang:get({Target_N67087, '$class'})):put(Target_N67087, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
view(This) ->
        try
        try
            throw({'$return', (fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):generate(Target_N67297, erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('StoreCustomizerComponentUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67362) -> (erlang:get({Target_N67362, '$class'})):contains(Target_N67362, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):put(Target_N67421, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'GenericBodyCustomizerView':getTransformInfoInterface(This).

