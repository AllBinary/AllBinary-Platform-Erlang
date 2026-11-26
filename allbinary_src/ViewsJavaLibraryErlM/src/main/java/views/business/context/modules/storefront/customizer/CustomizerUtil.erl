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
% package views.business.context.modules.storefront.customizer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.data.tables.transform.info.TransformInfoEntity
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfo
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomizerUtil').
-allbinary_package('views.business.context.modules.storefront.customizer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CustomizerUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CustomizerUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getTransformInfoInterfaceToCustomize(This, CustomizerTransformInfoInterface, TransformInfoInterface) ->
        case (fun(Target_N66341) -> (erlang:get({Target_N66341, '$class'})):contains(Target_N66341, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66400) -> (erlang:get({Target_N66400, '$class'})):putF(Target_N66400, allbinary_java:string_concat(["View Name: ", (erlang:get({CustomizerTransformInfoInterface, '$class'})):getName(CustomizerTransformInfoInterface)]), This, "getTransformInfoInterfaceToCustomize()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
        ViewName = (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
        HttpTransformInfoInterface = CustomizerTransformInfoInterface,
        CustomizedTransformInfoInterface = (erlang:get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewName, (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
        CustomizedTransformInfoInterface.

% throws Exception
getTransformInfoObjectConfigComponentNodesToCustomize(This, CustomizerTransformInfoInterface, TransformInfoInterface) ->
        case (fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):contains(Target_N66770, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):putF(Target_N66829, allbinary_java:string_concat(["View Name: ", (erlang:get({CustomizerTransformInfoInterface, '$class'})):getName(CustomizerTransformInfoInterface)]), This, "getTransformInfoObjectConfigComponentNodesToCustomize()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
        ViewName = (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
        HttpTransformInfoInterface = CustomizerTransformInfoInterface,
        CustomizedTransformInfoInterface = (erlang:get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewName, (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
        (erlang:get({This, '$class'})):getTransformInfoObjectConfigComponentNodes(This, CustomizedTransformInfoInterface).

% throws Exception
getTransformInfoObjectConfigComponentNodes(This, TransformInfoInterface) ->
        case (fun(Target_N67217) -> (erlang:get({Target_N67217, '$class'})):contains(Target_N67217, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):putF(Target_N67276, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getTransformInfoObjectConfigComponentNodes()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoObjectConfigInterface = (erlang:get({TransformInfoInterface, '$class'})):getObjectConfigInterface(TransformInfoInterface),
        (erlang:get({TransformInfoObjectConfigInterface, '$class'})):getTransforms(TransformInfoObjectConfigInterface).

% throws Exception
getTransformInfoObjectConfigGroupComponentNodes(This, TransformInfoInterface) ->
        case (fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):contains(Target_N67465, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67524) -> (erlang:get({Target_N67524, '$class'})):putF(Target_N67524, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getTransformInfoObjectConfigComponentNodes()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoObjectConfigInterface = (erlang:get({TransformInfoInterface, '$class'})):getObjectConfigInterface(TransformInfoInterface),
        (erlang:get({TransformInfoObjectConfigInterface, '$class'})):getGroupTransforms(TransformInfoObjectConfigInterface).

% throws Exception
insert(This, TransformInfoInterface, DomNodeInterface) ->
        case (fun(Target_N67709) -> (erlang:get({Target_N67709, '$class'})):contains(Target_N67709, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67768) -> (erlang:get({Target_N67768, '$class'})):putF(Target_N67768, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "insert()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
        AllViewsToBeModified = (erlang:get({This, '$class'})):getTransformInfoObjectConfigGroupComponentNodes(This, TransformInfoInterface),
        Document = 'DomDocumentHelper':create(),
        (erlang:get({Document, '$class'})):appendChild(Document, (erlang:get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document)),
        DocumentString = 'XmlDocumentHelper':toString(Document),
        StringBuffer = 'StringMaker':new(),
        case (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):contains(Target_N68111, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Total Views For Modification: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({AllViewsToBeModified, '$class'})):size(AllViewsToBeModified)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " New Xml/Data: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, DocumentString),
            (fun(Target_N68294) -> (erlang:get({Target_N68294, '$class'})):putF(Target_N68294, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "insert()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({TransformInfoInterface, '$class'})):setData(TransformInfoInterface, DocumentString),
        Size = (erlang:get({AllViewsToBeModified, '$class'})):size(AllViewsToBeModified),
        lists:foreach(fun(Index) ->
            TransformInfo = (erlang:get({AllViewsToBeModified, '$class'})):get(AllViewsToBeModified, Index),
            ViewNameOfViewToBeModified = (erlang:get({TransformInfo, '$class'})):getName(TransformInfo),
            case (fun(Target_N68544) -> (erlang:get({Target_N68544, '$class'})):contains(Target_N68544, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " is modifying view: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ViewNameOfViewToBeModified),
                (fun(Target_N68743) -> (erlang:get({Target_N68743, '$class'})):putF(Target_N68743, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            HttpTransformInfoInterface = TransformInfoInterface,
            SpecifiedTransformInfoInterface = (erlang:get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewNameOfViewToBeModified, (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
            case (SpecifiedTransformInfoInterface =:= undefined) of
                true ->
                case (fun(Target_N69447) -> (erlang:get({Target_N69447, '$class'})):contains(Target_N69447, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " is unable to add data to view: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ViewNameOfViewToBeModified),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " since it does not exist"),
                    (fun(Target_N69673) -> (erlang:get({Target_N69673, '$class'})):putF(Target_N69673, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "insert()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false ->
                case (fun(Target_N68952) -> (erlang:get({Target_N68952, '$class'})):contains(Target_N68952, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69011) -> (erlang:get({Target_N69011, '$class'})):putF(Target_N69011, allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface), " is adding data to view: "]), ViewNameOfViewToBeModified]), This, "insert()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case (fun(Target_N69085) -> (erlang:get({Target_N69085, '$class'})):contains(Target_N69085, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ViewNameOfViewToBeModified),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " is changing data in "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69262) -> (erlang:get({Target_N69262, '$class'})):toString(Target_N69262) end)((erlang:get({SpecifiedTransformInfoInterface, '$class'})):getDataFilePath(SpecifiedTransformInfoInterface))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " to the following data:\n"),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, DocumentString),
                    (fun(Target_N69350) -> (erlang:get({Target_N69350, '$class'})):putF(Target_N69350, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "insert()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({This, '$class'})):write(This, SpecifiedTransformInfoInterface, DocumentString)
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
write(This, SpecifiedTransformInfoInterface, DocumentString) when (is_list(DocumentString) orelse DocumentString =:= undefined) ->
        case (fun(Target_N69871) -> (erlang:get({Target_N69871, '$class'})):contains(Target_N69871, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69930) -> (erlang:get({Target_N69930, '$class'})):putF(Target_N69930, allbinary_java:string_concat(["View Name: ", (erlang:get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)]), This, "write()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
        (erlang:get({SpecifiedTransformInfoInterface, '$class'})):setData(SpecifiedTransformInfoInterface, DocumentString),
        (erlang:get({TransformInfoEntityInterface, '$class'})):update(TransformInfoEntityInterface, (erlang:get({SpecifiedTransformInfoInterface, '$class'})):toHashMap(SpecifiedTransformInfoInterface)).

% throws Exception
getViewDataForComponentsInObjectConfig(This, TransformInfoInterface) ->
        try
        case (fun(Target_N70185) -> (erlang:get({Target_N70185, '$class'})):contains(Target_N70185, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N70244) -> (erlang:get({Target_N70244, '$class'})):putF(Target_N70244, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getViewDataForComponentsInObjectConfig()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoObjectConfigInterface = (erlang:get({TransformInfoInterface, '$class'})):getObjectConfigInterface(TransformInfoInterface),
        AllViewsToBeModified = (erlang:get({TransformInfoObjectConfigInterface, '$class'})):getGroupTransforms(TransformInfoObjectConfigInterface),
        TransformInfoEntityInterface = 'TransformInfoEntityBuilder':getInstance(),
        Size = (erlang:get({AllViewsToBeModified, '$class'})):size(AllViewsToBeModified),
        lists:foreach(fun(Index) ->
            NextTransformInfoInterface = (erlang:get({AllViewsToBeModified, '$class'})):get(AllViewsToBeModified, Index),
            ViewNameOfViewToBeModified = (erlang:get({NextTransformInfoInterface, '$class'})):getName(NextTransformInfoInterface),
            HttpTransformInfoInterface = TransformInfoInterface,
            SpecifiedTransformInfoInterface = (erlang:get({TransformInfoEntityInterface, '$class'})):get(TransformInfoEntityInterface, ViewNameOfViewToBeModified, (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
            throw({'$return', (erlang:get({SpecifiedTransformInfoInterface, '$class'})):getDataDocument(SpecifiedTransformInfoInterface)})
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', "No Components Specified in ObjectConfig"})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

