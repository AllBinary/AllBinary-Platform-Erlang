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
% package views.business.context.modules.storefront.customizer.bodies.generic.title
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditTitleBodyValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.bodies.generic.title').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['TitleBodyCustomizerView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TitleBodyCustomizerView', Function, Arguments).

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
        'TitleBodyCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            Document = (fun(Target_N66151) -> (erlang:get({Target_N66151, '$class'})):getViewDataForComponentsInObjectConfig(Target_N66151, (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('CustomizerUtil':getInstance()),
            erlang:put({This, titleBody}, 'TitleBodyValidation':new(Document)),
            IsValid = (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):isValid(Target_N66259) end)(erlang:get({This, titleBody})),
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66321) -> (erlang:get({Target_N66321, '$class'})):contains(Target_N66321, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):put(Target_N66380, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):validationInfo(Target_N66579) end)(erlang:get({This, titleBody}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66636) -> (erlang:get({Target_N66636, '$class'})):contains(Target_N66636, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66695) -> (erlang:get({Target_N66695, '$class'})):put(Target_N66695, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        'TitleBodyCustomizerView':getTransformInfoInterface(This).

