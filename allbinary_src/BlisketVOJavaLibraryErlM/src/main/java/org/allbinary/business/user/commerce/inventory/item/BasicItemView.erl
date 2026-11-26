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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, itemInterface, undefined),
    allbinary_java:init_field(This, vector, undefined),
    ok.


new(ItemInterface, Vector) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ItemInterface, Vector),
    This.

'$init'(This, ItemInterface, Vector) ->
    init_fields(This),
        erlang:put({This, itemInterface}, ItemInterface),
        erlang:put({This, vector}, Vector).

% throws Exception
toXmlNode(This, Document) ->
        case (fun(Target_N66343) -> (erlang:get({Target_N66343, '$class'})):contains(Target_N66343, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66402) -> (erlang:get({Target_N66402, '$class'})):putF(Target_N66402, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "toXmlNode") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        HashMap = (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):toHashMap(Target_N66465) end)(erlang:get({This, itemInterface})),
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'}), EMPTY_STRING),
        StringUtil = 'StringUtil':getInstance(),
        KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({erlang:get({This, basicItemData}), 'ITEM'})),
        NameArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
        Size2 = array:size(NameArray),
        lists:foreach(fun(Index) ->
            Name = array:get(Index, NameArray),
            erlang:put({local, ?MODULE, 'N66332', value}, (erlang:get({HashMap, '$class'})):get(HashMap, Name)),
            erlang:put({local, ?MODULE, 'N66332', value}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, erlang:get({local, ?MODULE, 'N66332', value}))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, erlang:get({local, ?MODULE, 'N66332', value})))
        end, lists:seq(0, Size2 - 1)),
        TotalNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get({erlang:get({This, basicItemData}), 'TOTAL'}), (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):toString(Target_N67228) end)((fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):getTotal(Target_N67235) end)(erlang:get({This, itemInterface})))),
        (erlang:get({Node, '$class'})):appendChild(Node, TotalNode),
        Size = (fun(Target_N67322) -> (erlang:get({Target_N67322, '$class'})):size(Target_N67322) end)(erlang:get({This, vector})),
        lists:foreach(fun(Index) ->
            DomNodeInterface = (fun(Target_N67375) -> (erlang:get({Target_N67375, '$class'})):get(Target_N67375, Index) end)(erlang:get({This, vector})),
            CustomNode = (erlang:get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document),
            (erlang:get({Node, '$class'})):appendChild(Node, CustomNode)
        end, lists:seq(0, Size - 1)),
        Node.

toXmlDoc(This) ->
        undefined.

view(This) ->
        undefined.

