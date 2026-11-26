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
% package views.business.context.modules.storefront.customizer.generic.page
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.data.tables.transform.info.TransformInfoEntity
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfo
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
% import org.allbinary.logic.visual.transform.template.customizer.page.PageValidation
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PageValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.generic.page').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['PageView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PageView', Function, Arguments).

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
        'PageView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):contains(Target_N66482, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):putF(Target_N66541, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "PageViewValidation()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66644', isValid}, true),
            case (fun(Target_N66706) -> (erlang:get({Target_N66706, '$class'})):contains(Target_N66706, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):putF(Target_N66765, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
            PageObjectConfigInterface = (fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):getObjectConfigInterface(Target_N66890) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
            AllViewsToBeModifiedVector = (erlang:get({PageObjectConfigInterface, '$class'})):getGroupTransforms(PageObjectConfigInterface),
            case (fun(Target_N66979) -> (erlang:get({Target_N66979, '$class'})):contains(Target_N66979, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):putF(Target_N67038, allbinary_java:string_concat(["Views To Be Modified: ", (erlang:get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector)]), This, "get(transformInfoInterface)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Size = (erlang:get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector),
            lists:foreach(fun(Index) ->
                TransformInfoInterface = (erlang:get({AllViewsToBeModifiedVector, '$class'})):get(AllViewsToBeModifiedVector, Index),
                ViewNameOfViewToBeModified = (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
                case (fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):contains(Target_N67262, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66644', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N67360) -> (erlang:get({Target_N67360, '$class'})):append(Target_N67360, (fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):getName(Target_N67377) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                    (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):append(Target_N67402, " is modifying view: ") end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                    (fun(Target_N67429) -> (erlang:get({Target_N67429, '$class'})):append(Target_N67429, ViewNameOfViewToBeModified) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                    (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):putF(Target_N67460, (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):toString(Target_N67480) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})), This, "insert()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
                SpecifiedTransformInfoInterface = (erlang:get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewNameOfViewToBeModified, (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
                case (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):contains(Target_N67648, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66644', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N67746) -> (erlang:get({Target_N67746, '$class'})):append(Target_N67746, (fun(Target_N67763) -> (erlang:get({Target_N67763, '$class'})):getName(Target_N67763) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                    (fun(Target_N67788) -> (erlang:get({Target_N67788, '$class'})):append(Target_N67788, " is adding data to view: ") end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                    (fun(Target_N67815) -> (erlang:get({Target_N67815, '$class'})):append(Target_N67815, ViewNameOfViewToBeModified) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                    (fun(Target_N67846) -> (erlang:get({Target_N67846, '$class'})):putF(Target_N67846, (fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):toString(Target_N67866) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})), This, "insert()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                HashMap = (fun(Target_N67906) -> (erlang:get({Target_N67906, '$class'})):createHashMap(Target_N67906) end)('StdUtil':getInstance()),
                Title = (fun(Target_N67957) -> (erlang:get({Target_N67957, '$class'})):substring(Target_N67957, (fun(Target_N67982) -> (erlang:get({Target_N67982, '$class'})):length(Target_N67982) end)((fun(Target_N67989) -> (erlang:get({Target_N67989, '$class'})):getStoreName(Target_N67989) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))) end)((erlang:get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)),
                case ((erlang:get({Title, '$class'})):compareTo(Title, "index") =:= 0) of
                    true ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([(fun(Target_N68210) -> (erlang:get({Target_N68210, '$class'})):getStoreName(Target_N68210) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), " - Home Page"]));
                    false ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([allbinary_java:string_concat([(fun(Target_N68119) -> (erlang:get({Target_N68119, '$class'})):getStoreName(Target_N68119) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), " -"]), Title]))
                end,
                PageValidation = 'PageValidation':new(HashMap),
                case ((erlang:get({PageValidation, '$class'})):isValid(PageValidation) =:= false) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66644', isValid}, false);
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N66644', isValid}) =:= true) of
                    true ->
                    Document = 'DomDocumentHelper':create(),
                    (erlang:get({Document, '$class'})):appendChild(Document, (erlang:get({PageValidation, '$class'})):toXmlNode(PageValidation, Document)),
                    DocumentString = 'XmlDocumentHelper':toString(Document),
                    case (fun(Target_N68562) -> (erlang:get({Target_N68562, '$class'})):contains(Target_N68562, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66644', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N68660) -> (erlang:get({Target_N68660, '$class'})):append(Target_N68660, ViewNameOfViewToBeModified) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                        (fun(Target_N68691) -> (erlang:get({Target_N68691, '$class'})):append(Target_N68691, " is changing data in ") end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                        (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):append(Target_N68718, (fun(Target_N68735) -> (erlang:get({Target_N68735, '$class'})):toString(Target_N68735) end)((erlang:get({SpecifiedTransformInfoInterface, '$class'})):getDataFilePath(SpecifiedTransformInfoInterface))) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                        (fun(Target_N68765) -> (erlang:get({Target_N68765, '$class'})):append(Target_N68765, " to the following data:\n") end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                        (fun(Target_N68792) -> (erlang:get({Target_N68792, '$class'})):append(Target_N68792, DocumentString) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})),
                        (fun(Target_N68823) -> (erlang:get({Target_N68823, '$class'})):putF(Target_N68823, (fun(Target_N68843) -> (erlang:get({Target_N68843, '$class'})):toString(Target_N68843) end)(erlang:get({local, ?MODULE, 'N66644', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (fun(Target_N68890) -> (erlang:get({Target_N68890, '$class'})):write(Target_N68890, SpecifiedTransformInfoInterface, DocumentString) end)('CustomizerUtil':getInstance());
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N66644', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69034) -> (erlang:get({Target_N69034, '$class'})):contains(Target_N69034, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69093) -> (erlang:get({Target_N69093, '$class'})):put(Target_N69093, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
            ObjectConfig = (fun(Target_N69326) -> (erlang:get({Target_N69326, '$class'})):getObjectConfigInterface(Target_N69326) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
            HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
            AllViewsToBeModifiedVector = (erlang:get({ObjectConfig, '$class'})):getGroupTransforms(ObjectConfig),
            Size = (erlang:get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector),
            lists:foreach(fun(Index) ->
                TransformInfoInterface = (erlang:get({AllViewsToBeModifiedVector, '$class'})):get(AllViewsToBeModifiedVector, Index),
                ViewNameOfViewToBeModified = (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
                SpecifiedTransformInfoInterface = (erlang:get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewNameOfViewToBeModified, (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
                HashMap = (fun(Target_N69714) -> (erlang:get({Target_N69714, '$class'})):createHashMap(Target_N69714) end)('StdUtil':getInstance()),
                Title = (fun(Target_N69765) -> (erlang:get({Target_N69765, '$class'})):substring(Target_N69765, (fun(Target_N69790) -> (erlang:get({Target_N69790, '$class'})):length(Target_N69790) end)((fun(Target_N69797) -> (erlang:get({Target_N69797, '$class'})):getStoreName(Target_N69797) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))) end)((erlang:get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)),
                case ((erlang:get({Title, '$class'})):compareTo(Title, "index") =:= 0) of
                    true ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([(fun(Target_N70018) -> (erlang:get({Target_N70018, '$class'})):getStoreName(Target_N70018) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), " - Home Page"]));
                    false ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([allbinary_java:string_concat([(fun(Target_N69927) -> (erlang:get({Target_N69927, '$class'})):getStoreName(Target_N69927) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), " -"]), Title]))
                end,
                PageValidation = 'PageValidation':new(HashMap),
                case ((erlang:get({PageValidation, '$class'})):isValid(PageValidation) =:= false) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["TransformInfo Name for PageValidation:", (erlang:get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)])),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["PageValidation:", HashMap])),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["PageValidation Info:", (erlang:get({PageValidation, '$class'})):validationInfo(PageValidation)]));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70383) -> (erlang:get({Target_N70383, '$class'})):contains(Target_N70383, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70442) -> (erlang:get({Target_N70442, '$class'})):put(Target_N70442, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "An auto generated page name was invalid."})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'PageView':getTransformInfoInterface(This).

