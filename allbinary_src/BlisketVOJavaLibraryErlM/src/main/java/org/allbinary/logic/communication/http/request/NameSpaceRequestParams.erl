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
% package org.allbinary.logic.communication.http.request
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('NameSpaceRequestParams').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RequestParams']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RequestParams', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'RequestParams':'$init'(This),
        init_fields(This),
        case (fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):contains(Target_N66318, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66377) -> (erlang:get({Target_N66377, '$class'})):putF(Target_N66377, "Constructing empty", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

new(HttpServletRequest) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HttpServletRequest),
    This.

'$init'(This, HttpServletRequest) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(HttpServletRequest, 'PageContext')), '$ctor_N66615'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66443} -> apply(?MODULE, AllBinaryCtor_N66443, [This, HttpServletRequest]);
        false ->
        'RequestParams':'$init'(This, HttpServletRequest),
        init_fields(This),
        case (fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):contains(Target_N66470, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):putF(Target_N66529, "Constructing from HttpServletRequest", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66615'(This, PageContext) ->
        'RequestParams':'$init'(This, PageContext),
        init_fields(This),
        case (fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):contains(Target_N66642, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):putF(Target_N66701, "Constructing from PageContext", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.


% throws Exception
createPackageNode(This, Document, PackageName, PackagePropertiesHashMap) when (is_list(PackageName) orelse PackageName =:= undefined) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, PackageName),
        PropertyKeySet = (erlang:get({PackagePropertiesHashMap, '$class'})):keySet(PackagePropertiesHashMap),
        PropertyKeySetArray = (erlang:get({PropertyKeySet, '$class'})):toArray(PropertyKeySet),
        Size = array:size(PropertyKeySetArray),
        lists:foreach(fun(Index) ->
            PropertyName = array:get(Index, PropertyKeySetArray),
            PropertyValue = (erlang:get({PackagePropertiesHashMap, '$class'})):get(PackagePropertiesHashMap, PropertyName),
            PropertyNode = 'ModDomHelper':createTextNode(Document, PropertyName, PropertyValue),
            (erlang:get({Node, '$class'})):appendChild(Node, PropertyNode)
        end, lists:seq(0, Size - 1)),
        Node;
createPackageNode(This, Argument1, Argument2, Argument3) ->
    'RequestParams':createPackageNode(This, Argument1, Argument2, Argument3).

% throws Exception
createPackageMultiNode(This, Document, NameSpaceRequestParam, PackageName, PackagePropertiesHashMap) when (is_list(PackageName) orelse PackageName =:= undefined) ->
        BeginIndex = allbinary_java:index_of(PackageName, $[),
        IndexValue = string:slice(PackageName, (BeginIndex + 1), ((string:length(PackageName) - 1)) - ((BeginIndex + 1))),
        MultiElementPackage = string:slice(PackageName, 0, (BeginIndex) - (0)),
        erlang:put({local, ?MODULE, 'N67414', selectedValue}, (erlang:get({NameSpaceRequestParam, '$class'})):getValue(NameSpaceRequestParam)),
        PropertyValue = (erlang:get({PackagePropertiesHashMap, '$class'})):get(PackagePropertiesHashMap, erlang:get(allbinary_java:static_key('DomData', 'VALUE'))),
        case ((erlang:get({PropertyValue, '$class'})):compareTo(PropertyValue, erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'VALUE'))) =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67414', selectedValue}, PropertyValue);
            false -> ok
        end,
        case (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):contains(Target_N67814, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):putF(Target_N67873, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nAppending Multinode Element: ", MultiElementPackage]), "["]), IndexValue]), "] "]), erlang:get({local, ?MODULE, 'N67414', selectedValue})]), This, "createPackageMultiNode") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NextNode = 'ModDomHelper':createNameValueNodes(Document, MultiElementPackage, erlang:get({local, ?MODULE, 'N67414', selectedValue})),
        IndexNode = 'ModDomHelper':createTextNode(Document, erlang:get(allbinary_java:static_key('DomData', 'INDEX')), IndexValue),
        (erlang:get({NextNode, '$class'})):appendChild(NextNode, IndexNode),
        NextNode;
createPackageMultiNode(This, Argument1, Argument2, Argument3, Argument4) ->
    'RequestParams':createPackageMultiNode(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getRootNode(This, RootElementPackage, PackagePropertiesHashMap, Document) when (is_list(RootElementPackage) orelse RootElementPackage =:= undefined) ->
        try
        RootNode = 'DomSearchHelper':getNodeNoThrow(RootElementPackage, (erlang:get({Document, '$class'})):getChildNodes(Document)),
        case (RootNode =:= undefined) of
            true ->
            case (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):contains(Target_N68489, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68548) -> (erlang:get({Target_N68548, '$class'})):putF(Target_N68548, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nAppending Document Root: ", "\nElementName: "]), RootElementPackage]), "\nProperties: "]), (erlang:get({PackagePropertiesHashMap, '$class'})):toString(PackagePropertiesHashMap)]), This, "getRootNode") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Node = (erlang:get({This, '$class'})):createPackageNode(This, Document, RootElementPackage, PackagePropertiesHashMap),
            (erlang:get({Document, '$class'})):appendChild(Document, Node),
            case (fun(Target_N68744) -> (erlang:get({Target_N68744, '$class'})):contains(Target_N68744, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68803) -> (erlang:get({Target_N68803, '$class'})):putF(Target_N68803, allbinary_java:string_concat(["\nAppended Document Created: ", 'XmlDocumentHelper':toString(Document)]), This, "getRootNode") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Node});
            false ->
            case (fun(Target_N68371) -> (erlang:get({Target_N68371, '$class'})):contains(Target_N68371, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68430) -> (erlang:get({Target_N68430, '$class'})):putF(Target_N68430, "\nUsing Existing Root Node", This, "getRootNode") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', RootNode})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getRootNode(This, Argument1, Argument2, Argument3) ->
    'RequestParams':getRootNode(This, Argument1, Argument2, Argument3).

% throws Exception
addNewProperties(This, Document, Node, NextPackagePropertiesHashMap) ->
        case (fun(Target_N68985) -> (erlang:get({Target_N68985, '$class'})):contains(Target_N68985, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69044) -> (erlang:get({Target_N69044, '$class'})):putF(Target_N69044, (fun(Target_N69064) -> (erlang:get({Target_N69064, '$class'})):toString(Target_N69064) end)((fun(Target_N69071) -> (erlang:get({Target_N69071, '$class'})):append(Target_N69071, (erlang:get({Node, '$class'})):getNodeName(Node)) end)((fun(Target_N69078) -> (erlang:get({Target_N69078, '$class'})):append(Target_N69078, "\nto node: ") end)((fun(Target_N69085) -> (erlang:get({Target_N69085, '$class'})):append(Target_N69085, (erlang:get({NextPackagePropertiesHashMap, '$class'})):toString(NextPackagePropertiesHashMap)) end)((fun(Target_N69092) -> (erlang:get({Target_N69092, '$class'})):append(Target_N69092, "\nAdding Any New Properties: ") end)('StringMaker':new()))))), This, "addNewProperties") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        PropertyNameSet = (erlang:get({NextPackagePropertiesHashMap, '$class'})):keySet(NextPackagePropertiesHashMap),
        PropertyNameSetArray = (erlang:get({PropertyNameSet, '$class'})):toArray(PropertyNameSet),
        Size = array:size(PropertyNameSetArray),
        lists:foreach(fun(Index) ->
            NextPropertyName = array:get(Index, PropertyNameSetArray),
            PropertyValue = (fun(Target_N69410) -> (erlang:get({Target_N69410, '$class'})):getNonNull(Target_N69410, (erlang:get({NextPackagePropertiesHashMap, '$class'})):get(NextPackagePropertiesHashMap, NextPropertyName)) end)('StringUtil':getInstance()),
            ValueNode = 'DomSearchHelper':getNodeNoThrow(NextPropertyName, (erlang:get({Node, '$class'})):getChildNodes(Node)),
            case (ValueNode =/= undefined) of
                true ->
                ExistingElementNodeTextNodeValue = 'DomNodeHelper':getTextNodeValue(ValueNode),
                case (fun(Target_N69893) -> (erlang:get({Target_N69893, '$class'})):contains(Target_N69893, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):putF(Target_N69952, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nIf property: \"", NextPropertyName]), " is the same as:\n"]), "Node: "]), (erlang:get({Node, '$class'})):getNodeName(Node)]), " then: "]), PropertyValue]), "=="]), ExistingElementNodeTextNodeValue]), This, "addNewProperties") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case ((erlang:get({PropertyValue, '$class'})):compareTo(PropertyValue, ExistingElementNodeTextNodeValue) =/= 0) of
                    true ->
                    case (fun(Target_N70132) -> (erlang:get({Target_N70132, '$class'})):contains(Target_N70132, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N70191) -> (erlang:get({Target_N70191, '$class'})):putF(Target_N70191, "At least one Property from NameSpaceRequest Package was different from Node", This, "addNewProperties") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    erlang:error({'Exception', "Property Modifications Should Not Occur"});
                    false -> ok
                end;
                false ->
                case (fun(Target_N69593) -> (erlang:get({Target_N69593, '$class'})):contains(Target_N69593, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69652) -> (erlang:get({Target_N69652, '$class'})):putF(Target_N69652, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Adding a new Property: ", NextPropertyName]), "="]), PropertyValue]), This, "addNewProperties") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                NewPropertyNode = 'ModDomHelper':createTextNode(Document, NextPropertyName, PropertyValue),
                (erlang:get({Node, '$class'})):appendChild(Node, NewPropertyNode)
            end
        end, lists:seq(0, Size - 1)),
        Node.

% throws Exception
isElementValueTextNodeEqual(This, NextPackagePropertiesHashMap, Node) ->
        try
        case (fun(Target_N70441) -> (erlang:get({Target_N70441, '$class'})):contains(Target_N70441, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N70500) -> (erlang:get({Target_N70500, '$class'})):putF(Target_N70500, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nComparing the value property in: ", (erlang:get({NextPackagePropertiesHashMap, '$class'})):toString(NextPackagePropertiesHashMap)]), "\nto node child leaves of node: "]), (erlang:get({Node, '$class'})):getNodeName(Node)]), This, "isElementValueTextNodeEqual") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        PropertyValue = (erlang:get({NextPackagePropertiesHashMap, '$class'})):get(NextPackagePropertiesHashMap, erlang:get(allbinary_java:static_key('DomData', 'VALUE'))),
        ValueNode = 'DomSearchHelper':getNodeNoThrow(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ValueNode =/= undefined) of
            true ->
            ExistingElementNodeTextNodeValue = 'DomNodeHelper':getTextNodeValue(ValueNode),
            case ((erlang:get({PropertyValue, '$class'})):compareTo(PropertyValue, ExistingElementNodeTextNodeValue) =:= 0) of
                true ->
                case (fun(Target_N70884) -> (erlang:get({Target_N70884, '$class'})):contains(Target_N70884, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70943) -> (erlang:get({Target_N70943, '$class'})):putF(Target_N70943, "Value Node is the same", This, "isElementValueTextNodeEqual") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', true});
                false -> ok
            end;
            false ->
            throw({'$return', true})
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isElementValueTextNodeUnique(This, NextPackagePropertiesHashMap, ElementNodeVector) ->
        try
        case (fun(Target_N71083) -> (erlang:get({Target_N71083, '$class'})):contains(Target_N71083, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N71142) -> (erlang:get({Target_N71142, '$class'})):putF(Target_N71142, allbinary_java:string_concat([allbinary_java:string_concat(["\nComparing Properties of: ", (erlang:get({ElementNodeVector, '$class'})):size(ElementNodeVector)]), " Nodes"]), This, "isElementValueTextNodeUnique") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Size = (erlang:get({ElementNodeVector, '$class'})):size(ElementNodeVector),
        lists:foreach(fun(Index) ->
            ExistingElementNode = (erlang:get({ElementNodeVector, '$class'})):get(ElementNodeVector, Index),
            case (erlang:get({This, '$class'})):isElementValueTextNodeEqual(This, NextPackagePropertiesHashMap, ExistingElementNode) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addChildren(This, Document, RootNode, NameSpaceRequestParam) ->
        erlang:put({local, ?MODULE, 'N71531', node}, RootNode),
        PackageVector = (erlang:get({NameSpaceRequestParam, '$class'})):getPackages(NameSpaceRequestParam),
        Size = (erlang:get({PackageVector, '$class'})):size(PackageVector),
        lists:foreach(fun(Index) ->
            NextPackageName = (erlang:get({PackageVector, '$class'})):get(PackageVector, Index),
            case (fun(Target_N71755) -> (erlang:get({Target_N71755, '$class'})):contains(Target_N71755, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71814) -> (erlang:get({Target_N71814, '$class'})):putF(Target_N71814, (fun(Target_N71834) -> (erlang:get({Target_N71834, '$class'})):toString(Target_N71834) end)((fun(Target_N71841) -> (erlang:get({Target_N71841, '$class'})):append(Target_N71841, NextPackageName) end)((fun(Target_N71848) -> (erlang:get({Target_N71848, '$class'})):append(Target_N71848, "\nwith new PackageName: ") end)((fun(Target_N71855) -> (erlang:get({Target_N71855, '$class'})):append(Target_N71855, (fun(Target_N71891) -> (erlang:get({Target_N71891, '$class'})):getNodeName(Target_N71891) end)(erlang:get({local, ?MODULE, 'N71531', node}))) end)((fun(Target_N71862) -> (erlang:get({Target_N71862, '$class'})):append(Target_N71862, "\nTrying to Add Child to Node: ") end)('StringMaker':new()))))), This, "addChildren") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            NextPackagePropertiesHashMap = (erlang:get({NameSpaceRequestParam, '$class'})):getPackageProperties(NameSpaceRequestParam, Index),
            ElementNodeVector = 'DomSearchHelper':getAllNodesNoThrow(NextPackageName, (fun(Target_N72033) -> (erlang:get({Target_N72033, '$class'})):getChildNodes(Target_N72033) end)(erlang:get({local, ?MODULE, 'N71531', node}))),
            case (fun(Target_N72070) -> (erlang:get({Target_N72070, '$class'})):contains(Target_N72070, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72129) -> (erlang:get({Target_N72129, '$class'})):putF(Target_N72129, allbinary_java:string_concat([allbinary_java:string_concat(["\nDocument Contains ", (erlang:get({ElementNodeVector, '$class'})):size(ElementNodeVector)]), " Node(s) With Same Name"]), This, "addChildren") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            IsElementValueTextNodeUniqueIndex = (erlang:get({This, '$class'})):isElementValueTextNodeUnique(This, NextPackagePropertiesHashMap, ElementNodeVector),
            case (((((erlang:get({ElementNodeVector, '$class'})):size(ElementNodeVector) =:= 0) orelse (IsElementValueTextNodeUniqueIndex =:= (-1)))) andalso (not lists:suffix(erlang:get({'CommonSeps':getInstance(), 'BRACKET_CLOSE'}), NextPackageName))) of
                true ->
                erlang:put({local, ?MODULE, 'N71531', nextNode}, (erlang:get({This, '$class'})):createPackageNode(This, Document, NextPackageName, NextPackagePropertiesHashMap)),
                (fun(Target_N73185) -> (erlang:get({Target_N73185, '$class'})):appendChild(Target_N73185, erlang:get({local, ?MODULE, 'N71531', nextNode})) end)(erlang:get({local, ?MODULE, 'N71531', node})),
                erlang:put({local, ?MODULE, 'N71531', node}, erlang:get({local, ?MODULE, 'N71531', nextNode})),
                case (fun(Target_N73245) -> (erlang:get({Target_N73245, '$class'})):contains(Target_N73245, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N73304) -> (erlang:get({Target_N73304, '$class'})):putF(Target_N73304, allbinary_java:string_concat(["\nAppended Package: ", (fun(Target_N73332) -> (erlang:get({Target_N73332, '$class'})):getNodeName(Target_N73332) end)(erlang:get({local, ?MODULE, 'N71531', node}))]), This, "addChildren") end)(erlang:get({This, logUtil})),
                    (fun(Target_N73362) -> (erlang:get({Target_N73362, '$class'})):putF(Target_N73362, allbinary_java:string_concat(["\nAppended Document Created: ", 'XmlDocumentHelper':toString(Document)]), This, "addChildren") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false ->
                case lists:suffix(erlang:get({'CommonSeps':getInstance(), 'BRACKET_CLOSE'}), NextPackageName) of
                true ->
                case (fun(Target_N72753) -> (erlang:get({Target_N72753, '$class'})):contains(Target_N72753, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N72812) -> (erlang:get({Target_N72812, '$class'})):putF(Target_N72812, "Package is MultiNode: just append", This, "addChildren") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N71531', nextNode}, (erlang:get({This, '$class'})):createPackageMultiNode(This, Document, NameSpaceRequestParam, NextPackageName, NextPackagePropertiesHashMap)),
                (fun(Target_N72925) -> (erlang:get({Target_N72925, '$class'})):appendChild(Target_N72925, erlang:get({local, ?MODULE, 'N71531', nextNode})) end)(erlang:get({local, ?MODULE, 'N71531', node})),
                erlang:put({local, ?MODULE, 'N71531', node}, erlang:get({local, ?MODULE, 'N71531', nextNode})),
                case (fun(Target_N72981) -> (erlang:get({Target_N72981, '$class'})):contains(Target_N72981, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N73040) -> (erlang:get({Target_N73040, '$class'})):putF(Target_N73040, allbinary_java:string_concat(["\nAppended Multinode Element: ", 'XmlDocumentHelper':toString(Document)]), This, "addChildren") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false ->
                case (fun(Target_N72423) -> (erlang:get({Target_N72423, '$class'})):contains(Target_N72423, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N72482) -> (erlang:get({Target_N72482, '$class'})):putF(Target_N72482, "Value Node already exists: Now compare (properties to leaf nodes)", This, "addChildren") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                NodeNameDuplicateNode = (erlang:get({ElementNodeVector, '$class'})):get(ElementNodeVector, IsElementValueTextNodeUniqueIndex),
                erlang:put({local, ?MODULE, 'N71531', node}, (erlang:get({This, '$class'})):addNewProperties(This, Document, NodeNameDuplicateNode, NextPackagePropertiesHashMap)),
                case (fun(Target_N72643) -> (erlang:get({Target_N72643, '$class'})):contains(Target_N72643, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N72702) -> (erlang:get({Target_N72702, '$class'})):putF(Target_N72702, "\nDuplicate Node Found: Moving to next child ^", This, "addChildre") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end
            end
        end, lists:seq(1, Size - 1)),
        Document.

% throws Exception
addNameSpace(This, Key, Value, Document) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
        case (fun(Target_N73614) -> (erlang:get({Target_N73614, '$class'})):contains(Target_N73614, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N73673) -> (erlang:get({Target_N73673, '$class'})):putF(Target_N73673, (fun(Target_N73693) -> (erlang:get({Target_N73693, '$class'})):toString(Target_N73693) end)((fun(Target_N73700) -> (erlang:get({Target_N73700, '$class'})):append(Target_N73700, Value) end)((fun(Target_N73707) -> (erlang:get({Target_N73707, '$class'})):append(Target_N73707, " Value: ") end)((fun(Target_N73714) -> (erlang:get({Target_N73714, '$class'})):append(Target_N73714, Key) end)((fun(Target_N73721) -> (erlang:get({Target_N73721, '$class'})):append(Target_N73721, "NameSpace key: ") end)('StringMaker':new()))))), This, "addNameSpace") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NameSpaceRequestParam = 'NameSpaceRequestParam':new(Key, Value),
        PackageVector = (erlang:get({NameSpaceRequestParam, '$class'})):getPackages(NameSpaceRequestParam),
        Size = (erlang:get({PackageVector, '$class'})):size(PackageVector),
        lists:foreach(fun(Index) ->
            PackageName = (erlang:get({PackageVector, '$class'})):get(PackageVector, Index),
            PackagePropertiesHashMap = (erlang:get({NameSpaceRequestParam, '$class'})):getPackageProperties(NameSpaceRequestParam, (erlang:get({PackageVector, '$class'})):indexOf(PackageVector, PackageName)),
            RootNode = (erlang:get({This, '$class'})):getRootNode(This, PackageName, PackagePropertiesHashMap, Document),
            case (Index < (Size - 1)) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):addChildren(This, Document, RootNode, NameSpaceRequestParam)});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Document
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
addNameSpace(This, Argument1, Argument2, Argument3) ->
    'RequestParams':addNameSpace(This, Argument1, Argument2, Argument3).

% throws Exception
toHashMap(This) ->
        erlang:put({local, ?MODULE, 'N74435', document}, 'DomDocumentHelper':create()),
        HashMap = (fun(Target_N74504) -> (erlang:get({Target_N74504, '$class'})):createHashMap(Target_N74504) end)('StdUtil':getInstance()),
        Keys = (fun(Target_N74562) -> (erlang:get({Target_N74562, '$class'})):keySet(Target_N74562) end)((erlang:get({This, '$class'})):getMap(This)),
        KeyArray = (erlang:get({Keys, '$class'})):toArray(Keys),
        KeySize = array:size(KeyArray),
        case (fun(Target_N74701) -> (erlang:get({Target_N74701, '$class'})):contains(Target_N74701, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N74760) -> (erlang:get({Target_N74760, '$class'})):putF(Target_N74760, allbinary_java:string_concat(["NameSpace Request Size: ", (erlang:get({Keys, '$class'})):size(Keys)]), This, "toHashMap") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        lists:foreach(fun(I) ->
            Key = array:get(I, KeyArray),
            AnyType = (fun(Target_N74896) -> (erlang:get({Target_N74896, '$class'})):get(Target_N74896, Key) end)((erlang:get({This, '$class'})):getMap(This)),
            ClassName = 'Class':getName(erlang:get({AnyType, '$class'})),
            case (fun(Target_N75008) -> (erlang:get({Target_N75008, '$class'})):contains(Target_N75008, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N75067) -> (erlang:get({Target_N75067, '$class'})):putF(Target_N75067, allbinary_java:string_concat(["Request Param Class: ", ClassName]), This, "toHashMap") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case allbinary_java:instance_of((fun(Target_N75123) -> (erlang:get({Target_N75123, '$class'})):get(Target_N75123, Key) end)((erlang:get({This, '$class'})):getMap(This)), 'String') of
                true ->
                Value = (fun(Target_N75692) -> (erlang:get({Target_N75692, '$class'})):get(Target_N75692, Key) end)((erlang:get({This, '$class'})):getMap(This)),
                case (allbinary_java:index_of(Key, erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'NAME'))) < 0) of
                    true ->
                    case (fun(Target_N75894) -> (erlang:get({Target_N75894, '$class'})):contains(Target_N75894, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N75953) -> (erlang:get({Target_N75953, '$class'})):putF(Target_N75953, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Not NameSpace key: ", Key]), " Value: "]), Value]), This, "toHashMap()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({HashMap, '$class'})):put(HashMap, allbinary_java:to_string(Key), allbinary_java:to_string(Value));
                    false ->
                    erlang:put({local, ?MODULE, 'N74435', document}, (erlang:get({This, '$class'})):addNameSpace(This, allbinary_java:to_string(Key), allbinary_java:to_string(Value), erlang:get({local, ?MODULE, 'N74435', document})))
                end;
                false ->
                case allbinary_java:instance_of((fun(Target_N75168) -> (erlang:get({Target_N75168, '$class'})):get(Target_N75168, Key) end)((erlang:get({This, '$class'})):getMap(This)), '') of
                true ->
                Values = (fun(Target_N75231) -> (erlang:get({Target_N75231, '$class'})):get(Target_N75231, Key) end)((erlang:get({This, '$class'})):getMap(This)),
                case (allbinary_java:index_of(Key, erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'NAME'))) < 0) of
                    true ->
                    case (fun(Target_N75451) -> (erlang:get({Target_N75451, '$class'})):contains(Target_N75451, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N75510) -> (erlang:get({Target_N75510, '$class'})):putF(Target_N75510, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Not NameSpace key: ", Key]), " Value: "]), array:get(0, Values)]), This, "toHashMap()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({HashMap, '$class'})):put(HashMap, allbinary_java:to_string(Key), allbinary_java:to_string(array:get(0, Values)));
                    false ->
                    erlang:put({local, ?MODULE, 'N74435', document}, (erlang:get({This, '$class'})):addNameSpace(This, allbinary_java:to_string(Key), allbinary_java:to_string(array:get(0, Values)), erlang:get({local, ?MODULE, 'N74435', document})))
                end;
                false -> ok
            end
            end
        end, lists:seq(0, KeySize - 1)),
        case (fun(Target_N76169) -> (erlang:get({Target_N76169, '$class'})):contains(Target_N76169, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N76228) -> (erlang:get({Target_N76228, '$class'})):putF(Target_N76228, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["NameSpaceRequestParams: ", (fun(Target_N76272) -> (erlang:get({Target_N76272, '$class'})):toString(Target_N76272) end)((erlang:get({This, '$class'})):getMap(This))]), "\ntoHashMap(): "]), (erlang:get({HashMap, '$class'})):toString(HashMap)]), "\nDocument Created: "]), 'XmlDocumentHelper':toString(erlang:get({local, ?MODULE, 'N74435', document}))]), This, "toHashMap()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'DOCUMENT')), erlang:get({local, ?MODULE, 'N74435', document})),
        HashMap.

