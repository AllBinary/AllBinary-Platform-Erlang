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
% import java.util.HashMap
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.request.MultipartRequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation
% import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InsertHeaderValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.hedges.header').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['TopBarView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TopBarView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'LOGOPATH'}, "logo/"),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'TopBarView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        MultipartRequestHashMap = (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):toHashMap(Target_N66378) end)('MultipartRequestParams':new((erlang:get({This, '$class'})):getPageContext(This))),
        StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):getStoreName(Target_N66456) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        FullPath = allbinary_java:string_concat([('URLGLOBALS':getWebappPath() + (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)), erlang:get({This, 'LOGOPATH'})]),
        (erlang:get({MultipartRequestHashMap, '$class'})):put(MultipartRequestHashMap, erlang:get({'LogoData':getInstance(), 'IMAGEPATH'}), FullPath),
        erlang:put({This, heading}, 'HeadingValidation':new(MultipartRequestHashMap)).

% throws Exception
toXmlDoc(This) ->
        undefined.

isValid(This) ->
        try
        try
            case (fun(Target_N66787) -> (erlang:get({Target_N66787, '$class'})):contains(Target_N66787, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66846) -> (erlang:get({Target_N66846, '$class'})):putF(Target_N66846, "topbarValidation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            IsValid = (fun(Target_N66909) -> (erlang:get({Target_N66909, '$class'})):isValid(Target_N66909) end)(erlang:get({This, heading})),
            case (IsValid =:= true) of
                true ->
                (fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):insert(Target_N66984, (erlang:get({This, '$class'})):getTransformInfoInterface(This), This) end)('CustomizerUtil':getInstance());
                false -> ok
            end,
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):contains(Target_N67072, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):put(Target_N67131, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67330) -> (erlang:get({Target_N67330, '$class'})):validationInfo(Target_N67330) end)(erlang:get({This, heading}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67387) -> (erlang:get({Target_N67387, '$class'})):contains(Target_N67387, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):put(Target_N67446, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

