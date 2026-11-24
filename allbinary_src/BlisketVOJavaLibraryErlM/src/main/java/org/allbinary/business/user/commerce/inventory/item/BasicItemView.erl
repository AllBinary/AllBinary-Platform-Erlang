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
% package org.allbinary.business.user.commerce.inventory.item
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicItemView').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, itemInterface, undefined),
    allbinary_java:init_field(This, vector, undefined),
    ok.


new(ItemInterface, Vector) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, ItemInterface, Vector),
    This.

'$init'(This, ItemInterface, Vector) ->
    init_fields(This),
        put({This, itemInterface}, ItemInterface),
        put({This, vector}, Vector).

% throws Exception
toXmlNode(This, Document) ->
        case (fun(Target_N66343) -> (get({Target_N66343, '$class'})):contains(Target_N66343, get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "toXmlNode");
            false -> ok
        end,
        HashMap = (get({get({This, itemInterface}), '$class'})):toHashMap(get({This, itemInterface})),
        EMPTY_STRING = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        (get({HashMap, '$class'})):put(HashMap, get({get({This, basicItemData}), 'IMAGE'}), EMPTY_STRING),
        StringUtil = 'StringUtil':getInstance(),
        KeySet = (get({HashMap, '$class'})):keySet(HashMap),
        Node = (get({Document, '$class'})):createElement(Document, get({get({This, basicItemData}), 'ITEM'})),
        NameArray = (get({KeySet, '$class'})):toArray(KeySet),
        Size2 = array:size(NameArray),
        lists:foreach(fun(Index) ->
            Name = array:get(Index, NameArray),
            put({local, value}, (get({HashMap, '$class'})):get(HashMap, Name)),
            put({local, value}, (get({StringUtil, '$class'})):getNonNull(StringUtil, get({local, value}))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, get({local, value})))
        end, lists:seq(0, Size2 - 1)),
        TotalNode = 'ModDomHelper':createNameValueNodes(Document, get({get({This, basicItemData}), 'TOTAL'}), (fun(Target_N67228) -> (get({Target_N67228, '$class'})):toString(Target_N67228) end)((get({get({This, itemInterface}), '$class'})):getTotal(get({This, itemInterface})))),
        (get({Node, '$class'})):appendChild(Node, TotalNode),
        Size = (get({get({This, vector}), '$class'})):size(get({This, vector})),
        lists:foreach(fun(Index) ->
            DomNodeInterface = (get({get({This, vector}), '$class'})):get(get({This, vector}), Index),
            CustomNode = (get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document),
            (get({Node, '$class'})):appendChild(Node, CustomNode)
        end, lists:seq(0, Size - 1)),
        Node.

toXmlDoc(This) ->
        undefined.

view(This) ->
        undefined.

