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
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'PageView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66482) -> (get({Target_N66482, '$class'})):contains(Target_N66482, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["View Name: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "PageViewValidation()");
            false -> ok
        end.

isValid(This) ->
        try
        try
            put({local, isValid}, true),
            case (fun(Target_N66706) -> (get({Target_N66706, '$class'})):contains(Target_N66706, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
            PageObjectConfigInterface = (fun(Target_N66890) -> (get({Target_N66890, '$class'})):getObjectConfigInterface(Target_N66890) end)((get({This, '$class'})):getTransformInfoInterface(This)),
            AllViewsToBeModifiedVector = (get({PageObjectConfigInterface, '$class'})):getGroupTransforms(PageObjectConfigInterface),
            case (fun(Target_N66979) -> (get({Target_N66979, '$class'})):contains(Target_N66979, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Views To Be Modified: ", (get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector)]), This, "get(transformInfoInterface)");
                false -> ok
            end,
            Size = (get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector),
            lists:foreach(fun(Index) ->
                TransformInfoInterface = (get({AllViewsToBeModifiedVector, '$class'})):get(AllViewsToBeModifiedVector, Index),
                ViewNameOfViewToBeModified = (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
                case (fun(Target_N67262) -> (get({Target_N67262, '$class'})):contains(Target_N67262, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    put({local, stringBuffer}, 'StringMaker':new()),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (fun(Target_N67377) -> (get({Target_N67377, '$class'})):getName(Target_N67377) end)((get({This, '$class'})):getTransformInfoInterface(This))),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " is modifying view: "),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), ViewNameOfViewToBeModified),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "insert()");
                    false -> ok
                end,
                HttpTransformInfoInterface = (get({This, '$class'})):getTransformInfoInterface(This),
                SpecifiedTransformInfoInterface = (get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewNameOfViewToBeModified, (get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
                case (fun(Target_N67648) -> (get({Target_N67648, '$class'})):contains(Target_N67648, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    put({local, stringBuffer}, 'StringMaker':new()),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (fun(Target_N67763) -> (get({Target_N67763, '$class'})):getName(Target_N67763) end)((get({This, '$class'})):getTransformInfoInterface(This))),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " is adding data to view: "),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), ViewNameOfViewToBeModified),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "insert()");
                    false -> ok
                end,
                HashMap = (fun(Target_N67906) -> (get({Target_N67906, '$class'})):createHashMap(Target_N67906) end)('StdUtil':getInstance()),
                Title = (fun(Target_N67957) -> (get({Target_N67957, '$class'})):substring(Target_N67957, (fun(Target_N67982) -> (get({Target_N67982, '$class'})):length(Target_N67982) end)((fun(Target_N67989) -> (get({Target_N67989, '$class'})):getStoreName(Target_N67989) end)((get({This, '$class'})):getTransformInfoInterface(This)))) end)((get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)),
                case ((get({Title, '$class'})):compareTo(Title, "index") =:= 0) of
                    true ->
                    (get({HashMap, '$class'})):put(HashMap, get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([(fun(Target_N68210) -> (get({Target_N68210, '$class'})):getStoreName(Target_N68210) end)((get({This, '$class'})):getTransformInfoInterface(This)), " - Home Page"]));
                    false ->
                    (get({HashMap, '$class'})):put(HashMap, get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([allbinary_java:string_concat([(fun(Target_N68119) -> (get({Target_N68119, '$class'})):getStoreName(Target_N68119) end)((get({This, '$class'})):getTransformInfoInterface(This)), " -"]), Title]))
                end,
                PageValidation = 'PageValidation':new(HashMap),
                case ((get({PageValidation, '$class'})):isValid(PageValidation) =:= false) of
                    true ->
                    put({local, isValid}, false);
                    false -> ok
                end,
                case (get({local, isValid}) =:= true) of
                    true ->
                    Document = 'DomDocumentHelper':create(),
                    (get({Document, '$class'})):appendChild(Document, (get({PageValidation, '$class'})):toXmlNode(PageValidation, Document)),
                    DocumentString = 'XmlDocumentHelper':toString(Document),
                    case (fun(Target_N68562) -> (get({Target_N68562, '$class'})):contains(Target_N68562, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        put({local, stringBuffer}, 'StringMaker':new()),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), ViewNameOfViewToBeModified),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " is changing data in "),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (fun(Target_N68735) -> (get({Target_N68735, '$class'})):toString(Target_N68735) end)((get({SpecifiedTransformInfoInterface, '$class'})):getDataFilePath(SpecifiedTransformInfoInterface))),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " to the following data:\n"),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), DocumentString),
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    (fun(Target_N68890) -> (get({Target_N68890, '$class'})):write(Target_N68890, SpecifiedTransformInfoInterface, DocumentString) end)('CustomizerUtil':getInstance());
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', get({local, isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69034) -> (get({Target_N69034, '$class'})):contains(Target_N69034, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
            ObjectConfig = (fun(Target_N69326) -> (get({Target_N69326, '$class'})):getObjectConfigInterface(Target_N69326) end)((get({This, '$class'})):getTransformInfoInterface(This)),
            HttpTransformInfoInterface = (get({This, '$class'})):getTransformInfoInterface(This),
            AllViewsToBeModifiedVector = (get({ObjectConfig, '$class'})):getGroupTransforms(ObjectConfig),
            Size = (get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector),
            lists:foreach(fun(Index) ->
                TransformInfoInterface = (get({AllViewsToBeModifiedVector, '$class'})):get(AllViewsToBeModifiedVector, Index),
                ViewNameOfViewToBeModified = (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
                SpecifiedTransformInfoInterface = (get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewNameOfViewToBeModified, (get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
                HashMap = (fun(Target_N69714) -> (get({Target_N69714, '$class'})):createHashMap(Target_N69714) end)('StdUtil':getInstance()),
                Title = (fun(Target_N69765) -> (get({Target_N69765, '$class'})):substring(Target_N69765, (fun(Target_N69790) -> (get({Target_N69790, '$class'})):length(Target_N69790) end)((fun(Target_N69797) -> (get({Target_N69797, '$class'})):getStoreName(Target_N69797) end)((get({This, '$class'})):getTransformInfoInterface(This)))) end)((get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)),
                case ((get({Title, '$class'})):compareTo(Title, "index") =:= 0) of
                    true ->
                    (get({HashMap, '$class'})):put(HashMap, get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([(fun(Target_N70018) -> (get({Target_N70018, '$class'})):getStoreName(Target_N70018) end)((get({This, '$class'})):getTransformInfoInterface(This)), " - Home Page"]));
                    false ->
                    (get({HashMap, '$class'})):put(HashMap, get({'TitleData':getInstance(), 'TEXT'}), allbinary_java:string_concat([allbinary_java:string_concat([(fun(Target_N69927) -> (get({Target_N69927, '$class'})):getStoreName(Target_N69927) end)((get({This, '$class'})):getTransformInfoInterface(This)), " -"]), Title]))
                end,
                PageValidation = 'PageValidation':new(HashMap),
                case ((get({PageValidation, '$class'})):isValid(PageValidation) =:= false) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["TransformInfo Name for PageValidation:", (get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)])),
                    (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["PageValidation:", HashMap])),
                    (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["PageValidation Info:", (get({PageValidation, '$class'})):validationInfo(PageValidation)]));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70383) -> (get({Target_N70383, '$class'})):contains(Target_N70383, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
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

