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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, viewName, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):contains(Target_N66596, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):putF(Target_N66655, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        RequestHashMap = (fun(Target_N66739) -> (erlang:get({Target_N66739, '$class'})):toHashMap(Target_N66739) end)('RequestParams':new((erlang:get({This, '$class'})):getPageContext(This))),
        erlang:put({This, viewName}, (erlang:get({RequestHashMap, '$class'})):get(RequestHashMap, erlang:get({'TransformInfoData':getInstance(), 'NAME'}))).

isValid(This) ->
        try
        try
            case (fun(Target_N66932) -> (erlang:get({Target_N66932, '$class'})):contains(Target_N66932, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66991) -> (erlang:get({Target_N66991, '$class'})):putF(Target_N66991, "Started Validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66913', isValid}, true),
            case (fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):isEmpty(Target_N67089, erlang:get({This, viewName})) end)('StringValidationUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66913', isValid}, false);
                false ->
                ObjectConfig = 'NoTemplateTransformInfoObjectConfig':new((erlang:get({This, '$class'})):getTransformInfoInterface(This), (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):toXmlDoc(Target_N67167) end)((fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):getObjectConfigInterface(Target_N67174) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))),
                ComponentVector = (erlang:get({ObjectConfig, '$class'})):getGroupTransforms(ObjectConfig),
                Size = (erlang:get({ComponentVector, '$class'})):size(ComponentVector),
                case (fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):contains(Target_N67319, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66913', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):append(Target_N67417, "Pointing ") end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                    (fun(Target_N67444) -> (erlang:get({Target_N67444, '$class'})):appendint(Target_N67444, (erlang:get({ComponentVector, '$class'})):size(ComponentVector)) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                    (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):append(Target_N67483, " Components") end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                    (fun(Target_N67510) -> (erlang:get({Target_N67510, '$class'})):putF(Target_N67510, (fun(Target_N67530) -> (erlang:get({Target_N67530, '$class'})):toString(Target_N67530) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                lists:foreach(fun(Index) ->
                    TransformInfo = (erlang:get({ComponentVector, '$class'})):get(ComponentVector, Index),
                    TransformInfoName = (erlang:get({TransformInfo, '$class'})):getName(TransformInfo),
                    case (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):contains(Target_N67694, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N67753) -> (erlang:get({Target_N67753, '$class'})):putF(Target_N67753, allbinary_java:string_concat(["Setting Template Component with ViewName: ", TransformInfoName]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    ComponentInterface = (fun(Target_N67829) -> (erlang:get({Target_N67829, '$class'})):getInstance(Target_N67829, erlang:get({This, abeClientInformation}), TransformInfoName, (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('TransformFactory':getInstance()),
                    TemplateViewObjectConfig = 'InsertTemplateCustomizerTransformInfoObjectConfig':new((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface), (fun(Target_N67942) -> (erlang:get({Target_N67942, '$class'})):toXmlDoc(Target_N67942) end)((fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):getObjectConfigInterface(Target_N67949) end)((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))),
                    StoreName = (fun(Target_N68003) -> (erlang:get({Target_N68003, '$class'})):getStoreName(Target_N68003) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
                    EndIndex = (allbinary_java:index_of(erlang:get({This, viewName}), StoreName) + string:length(StoreName)),
                    StorePrepend = string:slice(erlang:get({This, viewName}), 0, (EndIndex) - (0)),
                    ViewNamePostfix = string:slice(erlang:get({This, viewName}), EndIndex, (string:length(erlang:get({This, viewName}))) - (EndIndex)),
                    NewViewNameStringBuffer = 'StringMaker':new(),
                    (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, StorePrepend),
                    CommonSeps = 'CommonSeps':getInstance(),
                    TransformInfosData = 'TransformInfosData':getInstance(),
                    case (allbinary_java:index_of(TransformInfoName, erlang:get({TransformInfosData, 'SMALL_PREVIEW'})) >= 0) of
                        true ->
                        (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get({CommonSeps, 'SPACE'})),
                        (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get({TransformInfosData, 'SMALL_PREVIEW'}));
                        false ->
                        case (allbinary_java:index_of(TransformInfoName, erlang:get({TransformInfosData, 'PREVIEW'})) >= 0) of
                        true ->
                        (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get({CommonSeps, 'SPACE'})),
                        (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get({TransformInfosData, 'PREVIEW'}));
                        false -> ok
                    end
                    end,
                    (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get({CommonSeps, 'SPACE'})),
                    (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, ViewNamePostfix),
                    case (allbinary_java:index_of(TransformInfoName, erlang:get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME'))) >= 0) of
                        true ->
                        (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get({CommonSeps, 'SPACE'})),
                        (erlang:get({NewViewNameStringBuffer, '$class'})):append(NewViewNameStringBuffer, erlang:get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME')));
                        false -> ok
                    end,
                    NewViewName = (erlang:get({NewViewNameStringBuffer, '$class'})):toString(NewViewNameStringBuffer),
                    case (fun(Target_N68931) -> (erlang:get({Target_N68931, '$class'})):contains(Target_N68931, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66913', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N69029) -> (erlang:get({Target_N69029, '$class'})):append(Target_N69029, "Template Component: ") end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69056) -> (erlang:get({Target_N69056, '$class'})):append(Target_N69056, TransformInfoName) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69087) -> (erlang:get({Target_N69087, '$class'})):append(Target_N69087, "\n Now Pointing To View Name: ") end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69114) -> (erlang:get({Target_N69114, '$class'})):append(Target_N69114, NewViewName) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69145) -> (erlang:get({Target_N69145, '$class'})):putF(Target_N69145, (fun(Target_N69165) -> (erlang:get({Target_N69165, '$class'})):toString(Target_N69165) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({TemplateViewObjectConfig, '$class'})):set(TemplateViewObjectConfig, NewViewName),
                    case (fun(Target_N69243) -> (erlang:get({Target_N69243, '$class'})):contains(Target_N69243, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66913', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N69341) -> (erlang:get({Target_N69341, '$class'})):append(Target_N69341, "Template Component: ") end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69368) -> (erlang:get({Target_N69368, '$class'})):append(Target_N69368, TransformInfoName) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69399) -> (erlang:get({Target_N69399, '$class'})):append(Target_N69399, "\n with ObjectConfig: ") end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69426) -> (erlang:get({Target_N69426, '$class'})):append(Target_N69426, (erlang:get({TemplateViewObjectConfig, '$class'})):toString(TemplateViewObjectConfig)) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})),
                        (fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):putF(Target_N69465, (fun(Target_N69485) -> (erlang:get({Target_N69485, '$class'})):toString(Target_N69485) end)(erlang:get({local, ?MODULE, 'N66913', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (fun(Target_N69532) -> (erlang:get({Target_N69532, '$class'})):setObjectConfigInterface(Target_N69532, TemplateViewObjectConfig) end)((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)),
                    UpdatedTransformInfoHashMap = (fun(Target_N69579) -> (erlang:get({Target_N69579, '$class'})):toHashMap(Target_N69579) end)((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)),
                    (fun(Target_N69622) -> (erlang:get({Target_N69622, '$class'})):update(Target_N69622, UpdatedTransformInfoHashMap) end)('TransformInfoEntityBuilder':getInstance())
                end, lists:seq(0, Size - 1))
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66913', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):contains(Target_N69794, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69853) -> (erlang:get({Target_N69853, '$class'})):put(Target_N69853, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Error: Template Name Is Empty."),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70094) -> (erlang:get({Target_N70094, '$class'})):contains(Target_N70094, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):put(Target_N70153, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        (fun(Target_N70355) -> (erlang:get({Target_N70355, '$class'})):view(Target_N70355, This) end)('ValidationOnlyTempUtil':getInstance()).

% throws Exception
getTransformInfoInterface(This) ->
        'HttpStoreComponentView':getTransformInfoInterface(This).

