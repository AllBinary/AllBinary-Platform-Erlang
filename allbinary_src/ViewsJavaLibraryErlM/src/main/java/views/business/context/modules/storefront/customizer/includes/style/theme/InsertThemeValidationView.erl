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
% package views.business.context.modules.storefront.customizer.includes.style.theme
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.http.request.NameSpaceRequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.theme.ThemeValidation
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InsertThemeValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.includes.style.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['ThemeCustomizerView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ThemeCustomizerView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, requestHashMap, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'ThemeCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66227) -> (erlang:get({Target_N66227, '$class'})):contains(Target_N66227, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66286) -> (erlang:get({Target_N66286, '$class'})):putF(Target_N66286, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, "started") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, requestHashMap}, (fun(Target_N66356) -> (erlang:get({Target_N66356, '$class'})):toHashMap(Target_N66356) end)('NameSpaceRequestParams':new((erlang:get({This, '$class'})):getPageContext(This)))),
        case (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):contains(Target_N66395, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):putF(Target_N66454, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, "begin loading theme") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
toXmlDoc(This) ->
        undefined.

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66599', isValid}, true),
            case (fun(Target_N66661) -> (erlang:get({Target_N66661, '$class'})):contains(Target_N66661, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):putF(Target_N66720, "Started Validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            ThemeValidation = 'ThemeValidation':new((erlang:get({This, '$class'})):getTransformInfoInterface(This), erlang:get({This, requestHashMap})),
            case ((erlang:get({ThemeValidation, '$class'})):isValid(ThemeValidation) =:= false) of
                true ->
                erlang:put({local, ?MODULE, 'N66599', isValid}, false);
                false -> ok
            end,
            erlang:put({This, validationInterface}, (erlang:get({ThemeValidation, '$class'})):getCssStyleValidation(ThemeValidation)),
            erlang:put({local, ?MODULE, 'N66599', isValid}, (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):isValid(Target_N66968) end)(erlang:get({This, validationInterface}))),
            case (erlang:get({local, ?MODULE, 'N66599', isValid}) =:= true) of
                true ->
                (fun(Target_N67029) -> (erlang:get({Target_N67029, '$class'})):insert(Target_N67029, (erlang:get({This, '$class'})):getTransformInfoInterface(This), erlang:get({This, validationInterface})) end)('CustomizerUtil':getInstance());
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66599', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67125) -> (erlang:get({Target_N67125, '$class'})):contains(Target_N67125, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67184) -> (erlang:get({Target_N67184, '$class'})):put(Target_N67184, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):contains(Target_N67402, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67461) -> (erlang:get({Target_N67461, '$class'})):put(Target_N67461, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
            throw({'$return', (fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):generate(Target_N67671, erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('StoreCustomizerComponentUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):contains(Target_N67736, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67795) -> (erlang:get({Target_N67795, '$class'})):put(Target_N67795, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'ThemeCustomizerView':getTransformInfoInterface(This).

