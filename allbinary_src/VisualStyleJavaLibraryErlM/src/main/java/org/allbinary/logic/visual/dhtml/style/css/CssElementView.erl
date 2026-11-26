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
% package org.allbinary.logic.visual.dhtml.style.css
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CssElementView').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.css').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'TITLE'}, "title"),
    erlang:put({This, 'DESCRIPTION'}, "description"),
    allbinary_java:init_field(This, value, undefined),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, cssElementVector, undefined),
    allbinary_java:init_field(This, cssPropertyVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, cssPropertyVector}, 'BasicArrayListD':new()),
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({This, title}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        erlang:put({This, description}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        erlang:put({This, value}, erlang:get({StringUtil, 'EMPTY_STRING'})).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        try
            ValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
            erlang:put({This, value}, 'DomNodeHelper':getTextNodeValue(ValueNode)),
            TitleValueNode = 'DomSearchHelper':getNodeNoThrow(erlang:get({This, 'TITLE'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
            case (TitleValueNode =/= undefined) of
                true ->
                erlang:put({This, title}, 'DomNodeHelper':getTextNodeValue(TitleValueNode));
                false ->
                StringUtil = 'StringUtil':getInstance(),
                erlang:put({This, title}, erlang:get({StringUtil, 'EMPTY_STRING'}))
            end,
            DescriptionValueNode = 'DomSearchHelper':getNodeNoThrow(erlang:get({This, 'DESCRIPTION'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
            case (DescriptionValueNode =/= undefined) of
                true ->
                erlang:put({This, description}, 'DomNodeHelper':getTextNodeValue(DescriptionValueNode));
                false ->
                erlang:put({This, description}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
            end,
            case (fun(Target_N67355) -> (erlang:get({Target_N67355, '$class'})):contains(Target_N67355, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):putF(Target_N67414, (fun(Target_N67434) -> (erlang:get({Target_N67434, '$class'})):toString(Target_N67434) end)((fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):append(Target_N67441, erlang:get({This, description})) end)((fun(Target_N67448) -> (erlang:get({Target_N67448, '$class'})):append(Target_N67448, "\nDescription: ") end)((fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):append(Target_N67455, erlang:get({This, title})) end)((fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):append(Target_N67462, "\nTitle: ") end)((fun(Target_N67469) -> (erlang:get({Target_N67469, '$class'})):append(Target_N67469, erlang:get({This, value})) end)((fun(Target_N67476) -> (erlang:get({Target_N67476, '$class'})):append(Target_N67476, "Value: ") end)('StringMaker':new()))))))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CssElementStyleNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'CssElementData':getInstance(), 'NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
            case (fun(Target_N67686) -> (erlang:get({Target_N67686, '$class'})):contains(Target_N67686, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):putF(Target_N67745, allbinary_java:string_concat(["Child Css Elements: ", (erlang:get({CssElementStyleNodeVector, '$class'})):size(CssElementStyleNodeVector)]), This, "CssElementView()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({This, cssElementVector}, 'CssElementsValidationFactory':getInstance__LBasicArrayList_2(CssElementStyleNodeVector)),
            NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
            erlang:put({This, cssPropertyVector}, 'CssPropertiesValidationFactory':getInstance__LNodeList_2(NodeList))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67962) -> (erlang:get({Target_N67962, '$class'})):contains(Target_N67962, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68021) -> (erlang:get({Target_N68021, '$class'})):put(Target_N68021, (fun(Target_N68041) -> (erlang:get({Target_N68041, '$class'})):toString(Target_N68041) end)((fun(Target_N68048) -> (erlang:get({Target_N68048, '$class'})):append(Target_N68048, erlang:get({This, description})) end)((fun(Target_N68055) -> (erlang:get({Target_N68055, '$class'})):append(Target_N68055, "\nDescription: ") end)((fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):append(Target_N68062, erlang:get({This, title})) end)((fun(Target_N68069) -> (erlang:get({Target_N68069, '$class'})):append(Target_N68069, "\nTitle: ") end)((fun(Target_N68076) -> (erlang:get({Target_N68076, '$class'})):append(Target_N68076, erlang:get({This, value})) end)((fun(Target_N68083) -> (erlang:get({Target_N68083, '$class'})):append(Target_N68083, "Value: ") end)('StringMaker':new()))))))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', "CssElementView"})
        end.

getValue(This) ->
        erlang:get({This, value}).

toHashMap(This) ->
        HashMap = (fun(Target_N68362) -> (erlang:get({Target_N68362, '$class'})):createHashMap(Target_N68362) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DomData', 'VALUE')), erlang:get({This, value})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({This, 'TITLE'}), erlang:get({This, title})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({This, 'DESCRIPTION'}), erlang:get({This, description})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        case (fun(Target_N68629) -> (erlang:get({Target_N68629, '$class'})):contains(Target_N68629, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68688) -> (erlang:get({Target_N68688, '$class'})):putF(Target_N68688, allbinary_java:string_concat(["CssView HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toXmlNode") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Node = 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get({'CssElementData':getInstance(), 'NAME'}), HashMap),
        Size = (fun(Target_N68850) -> (erlang:get({Target_N68850, '$class'})):size(Target_N68850) end)(erlang:get({This, cssPropertyVector})),
        lists:foreach(fun(Index) ->
            CssPropertyDomNodeInterface = (fun(Target_N68903) -> (erlang:get({Target_N68903, '$class'})):get(Target_N68903, Index) end)(erlang:get({This, cssPropertyVector})),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({CssPropertyDomNodeInterface, '$class'})):toXmlNode(CssPropertyDomNodeInterface, Document))
        end, lists:seq(0, Size - 1)),
        Size2 = (fun(Target_N69092) -> (erlang:get({Target_N69092, '$class'})):size(Target_N69092) end)(erlang:get({This, cssElementVector})),
        lists:foreach(fun(Index) ->
            CssElementDomNodeInterface = (fun(Target_N69145) -> (erlang:get({Target_N69145, '$class'})):get(Target_N69145, Index) end)(erlang:get({This, cssElementVector})),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({CssElementDomNodeInterface, '$class'})):toXmlNode(CssElementDomNodeInterface, Document))
        end, lists:seq(0, Size2 - 1)),
        Node.

