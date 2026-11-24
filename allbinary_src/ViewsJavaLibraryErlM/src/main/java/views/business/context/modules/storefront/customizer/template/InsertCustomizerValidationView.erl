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
% package views.business.context.modules.storefront.customizer.template
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfo
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfosData
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig
% import views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import views.ValidationOnlyTempUtil

-module('InsertCustomizerValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.template').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, viewName, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66596) -> (get({Target_N66596, '$class'})):contains(Target_N66596, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["View Name: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        RequestHashMap = (fun(Target_N66739) -> (get({Target_N66739, '$class'})):toHashMap(Target_N66739) end)('RequestParams':new((get({This, '$class'})):getPageContext(This))),
        put({This, viewName}, (get({RequestHashMap, '$class'})):get(RequestHashMap, get({'TransformInfoData':getInstance(), 'NAME'}))).

isValid(This) ->
        try
        try
            case (fun(Target_N66932) -> (get({Target_N66932, '$class'})):contains(Target_N66932, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Started Validation", This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            put({local, isValid}, true),
            case (fun(Target_N67089) -> (get({Target_N67089, '$class'})):isEmpty(Target_N67089, get({This, viewName})) end)('StringValidationUtil':getInstance()) of
                true ->
                put({local, isValid}, false);
                false ->
                ObjectConfig = 'NoTemplateTransformInfoObjectConfig':new((get({This, '$class'})):getTransformInfoInterface(This), (fun(Target_N67167) -> (get({Target_N67167, '$class'})):toXmlDoc(Target_N67167) end)((fun(Target_N67174) -> (get({Target_N67174, '$class'})):getObjectConfigInterface(Target_N67174) end)((get({This, '$class'})):getTransformInfoInterface(This)))),
                ComponentVector = (get({ObjectConfig, '$class'})):getGroupTransforms(ObjectConfig),
                Size = (get({ComponentVector, '$class'})):size(ComponentVector),
                case (fun(Target_N67319) -> (get({Target_N67319, '$class'})):contains(Target_N67319, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    put({local, stringBuffer}, 'StringMaker':new()),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "Pointing "),
                    (get({get({local, stringBuffer}), '$class'})):appendint(get({local, stringBuffer}), (get({ComponentVector, '$class'})):size(ComponentVector)),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " Components"),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                lists:foreach(fun(Index) ->
                    TransformInfo = (get({ComponentVector, '$class'})):get(ComponentVector, Index),
                    TransformInfoName = (get({TransformInfo, '$class'})):getName(TransformInfo),
                    case (fun(Target_N67694) -> (get({Target_N67694, '$class'})):contains(Target_N67694, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Setting Template Component with ViewName: ", TransformInfoName]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    ComponentInterface = (fun(Target_N67829) -> (get({Target_N67829, '$class'})):getInstance(Target_N67829, get({This, abeClientInformation}), TransformInfoName, (get({This, '$class'})):getTransformInfoInterface(This)) end)('TransformFactory':getInstance()),
                    TemplateViewObjectConfig = 'InsertTemplateCustomizerTransformInfoObjectConfig':new((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface), (fun(Target_N67942) -> (get({Target_N67942, '$class'})):toXmlDoc(Target_N67942) end)((fun(Target_N67949) -> (get({Target_N67949, '$class'})):getObjectConfigInterface(Target_N67949) end)((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))),
                    StoreName = (fun(Target_N68003) -> (get({Target_N68003, '$class'})):getStoreName(Target_N68003) end)((get({This, '$class'})):getTransformInfoInterface(This)),
                    EndIndex = (allbinary_java:index_of(get({This, viewName}), StoreName) + string:length(StoreName)),
                    StorePrepend = string:slice(get({This, viewName}), 0, (EndIndex) - (0)),
                    ViewNamePostfix = string:slice(get({This, viewName}), EndIndex, (string:length(get({This, viewName}))) - (EndIndex)),
                    NewViewNameStringBuffer = 'StringMaker':new(),
                    (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, StorePrepend),
                    CommonSeps = 'CommonSeps':getInstance(),
                    TransformInfosData = 'TransformInfosData':getInstance(),
                    case (allbinary_java:index_of(TransformInfoName, get({TransformInfosData, 'SMALL_PREVIEW'})) >= 0) of
                        true ->
                        (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get({CommonSeps, 'SPACE'})),
                        (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get({TransformInfosData, 'SMALL_PREVIEW'}));
                        false ->
                        case (allbinary_java:index_of(TransformInfoName, get({TransformInfosData, 'PREVIEW'})) >= 0) of
                        true ->
                        (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get({CommonSeps, 'SPACE'})),
                        (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get({TransformInfosData, 'PREVIEW'}));
                        false -> ok
                    end
                    end,
                    (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get({CommonSeps, 'SPACE'})),
                    (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, ViewNamePostfix),
                    case (allbinary_java:index_of(TransformInfoName, get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME'))) >= 0) of
                        true ->
                        (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get({CommonSeps, 'SPACE'})),
                        (get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME')));
                        false -> ok
                    end,
                    NewViewName = (get({NewViewNameStringBuffer, '$class'})):toString(NewViewNameStringBuffer),
                    case (fun(Target_N68931) -> (get({Target_N68931, '$class'})):contains(Target_N68931, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        put({local, stringBuffer}, 'StringMaker':new()),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "Template Component: "),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), TransformInfoName),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "\n Now Pointing To View Name: "),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), NewViewName),
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    (get({TemplateViewObjectConfig, '$class'})):set(TemplateViewObjectConfig, NewViewName),
                    case (fun(Target_N69243) -> (get({Target_N69243, '$class'})):contains(Target_N69243, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        put({local, stringBuffer}, 'StringMaker':new()),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "Template Component: "),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), TransformInfoName),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "\n with ObjectConfig: "),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (get({TemplateViewObjectConfig, '$class'})):toString(TemplateViewObjectConfig)),
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    (fun(Target_N69532) -> (get({Target_N69532, '$class'})):setObjectConfigInterface(Target_N69532, TemplateViewObjectConfig) end)((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)),
                    UpdatedTransformInfoHashMap = (fun(Target_N69579) -> (get({Target_N69579, '$class'})):toHashMap(Target_N69579) end)((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)),
                    (fun(Target_N69622) -> (get({Target_N69622, '$class'})):update(Target_N69622, UpdatedTransformInfoHashMap) end)('TransformInfoEntityBuilder':getInstance())
                end, lists:seq(0, Size - 1))
            end,
            throw({'$return', get({local, isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69794) -> (get({Target_N69794, '$class'})):contains(Target_N69794, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Error: Template Name Is Empty."),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70094) -> (get({Target_N70094, '$class'})):contains(Target_N70094, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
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
        (fun(Target_N70355) -> (get({Target_N70355, '$class'})):view(Target_N70355, This) end)('ValidationOnlyTempUtil':getInstance()).

% throws Exception
getTransformInfoInterface(This) ->
        'HttpStoreComponentView':getTransformInfoInterface(This).

