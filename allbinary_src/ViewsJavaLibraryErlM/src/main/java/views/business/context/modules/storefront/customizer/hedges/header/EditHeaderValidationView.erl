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
% package views.business.context.modules.storefront.customizer.hedges.header
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditHeaderValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.hedges.header').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['TopBarView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TopBarView', Function, Arguments).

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
        'TopBarView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            erlang:put({This, heading}, 'HeadingValidation':new((fun(Target_N66166) -> (erlang:get({Target_N66166, '$class'})):getViewDataForComponentsInObjectConfig(Target_N66166, (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('CustomizerUtil':getInstance()))),
            IsValid = (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):isValid(Target_N66219) end)(erlang:get({This, heading})),
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66281) -> (erlang:get({Target_N66281, '$class'})):contains(Target_N66281, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66340) -> (erlang:get({Target_N66340, '$class'})):put(Target_N66340, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66539) -> (erlang:get({Target_N66539, '$class'})):validationInfo(Target_N66539) end)(erlang:get({This, heading}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):contains(Target_N66596, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):put(Target_N66655, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        'TopBarView':getTransformInfoInterface(This).

