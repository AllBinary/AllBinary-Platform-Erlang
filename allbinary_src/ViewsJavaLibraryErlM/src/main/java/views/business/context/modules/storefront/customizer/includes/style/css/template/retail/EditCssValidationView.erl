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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import views.business.context.modules.storefront.customizer.includes.style.css.CssCustomizerView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditCssValidationView').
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
        init_fields(This).

isValid(This) ->
        try
        try
            Document = (fun(Target_N66231) -> (erlang:get({Target_N66231, '$class'})):getViewDataForComponentsInObjectConfig(Target_N66231, (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('CustomizerUtil':getInstance()),
            erlang:put({This, styleValidationInterface}, 'EditCssStyleValidation':new(Document)),
            IsValid = (fun(Target_N66339) -> (erlang:get({Target_N66339, '$class'})):isValid(Target_N66339) end)(erlang:get({This, styleValidationInterface})),
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):contains(Target_N66401, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66460) -> (erlang:get({Target_N66460, '$class'})):put(Target_N66460, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66659) -> (erlang:get({Target_N66659, '$class'})):validationInfo(Target_N66659) end)(erlang:get({This, styleValidationInterface}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):contains(Target_N66716, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):put(Target_N66775, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
getTransformInfoInterface(This) ->
        'CssCustomizerView':getTransformInfoInterface(This).

