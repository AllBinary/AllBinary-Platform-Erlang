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
% package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.http.request.NameSpaceRequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil
% import views.business.context.modules.storefront.customizer.includes.style.css.CssCustomizerView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InsertCssValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.includes.style.css.template.retail').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['CssCustomizerView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CssCustomizerView', Function, Arguments).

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
        'CssCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        RequestHashMap = (fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):toHashMap(Target_N66305) end)('NameSpaceRequestParams':new((erlang:get({This, '$class'})):getPageContext(This))),
        erlang:put({This, styleValidationInterface}, 'CssStyleValidation':new(RequestHashMap)).

% throws Exception
toXmlDoc(This) ->
        undefined.

isValid(This) ->
        try
        try
            IsValid = true,
            case (fun(Target_N66553) -> (erlang:get({Target_N66553, '$class'})):contains(Target_N66553, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):putF(Target_N66612, "Started Validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (IsValid =:= true) of
                true ->
                (fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):insert(Target_N66704, (erlang:get({This, '$class'})):getTransformInfoInterface(This), erlang:get({This, styleValidationInterface})) end)('CustomizerUtil':getInstance());
                false -> ok
            end,
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):contains(Target_N66804, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66863) -> (erlang:get({Target_N66863, '$class'})):put(Target_N66863, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67081) -> (erlang:get({Target_N67081, '$class'})):contains(Target_N67081, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67140) -> (erlang:get({Target_N67140, '$class'})):put(Target_N67140, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
            throw({'$return', (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):generate(Target_N67350, erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('StoreCustomizerComponentUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67415) -> (erlang:get({Target_N67415, '$class'})):contains(Target_N67415, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):put(Target_N67474, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'CssCustomizerView':getTransformInfoInterface(This).

