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
% import org.allbinary.business.user.address.StreetAddressData
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.string.StringUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('ItemView').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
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
        HashMap = (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):toHashMap(Target_N66040) end)(erlang:get({This, itemInterface})),
        KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ItemData', 'ITEM'))),
        BasicItemView = 'BasicItemView':new(erlang:get({This, itemInterface}), erlang:get({This, vector})),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({BasicItemView, '$class'})):toXmlNode(BasicItemView, Document)),
        StringUtil = 'StringUtil':getInstance(),
        NameArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(NameArray),
        lists:foreach(fun(Index) ->
            Name = array:get(Index, NameArray),
            erlang:put({local, ?MODULE, 'N66021', value}, (erlang:get({HashMap, '$class'})):get(HashMap, Name)),
            erlang:put({local, ?MODULE, 'N66021', value}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, erlang:get({local, ?MODULE, 'N66021', value}))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, erlang:get({local, ?MODULE, 'N66021', value})))
        end, lists:seq(0, Size - 1)),
        ShippingAddressNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME'))),
        (erlang:get({ShippingAddressNode, '$class'})):appendChild(ShippingAddressNode, (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):toXmlNode(Target_N66836, Document) end)((fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):getShippingAddress(Target_N66843) end)(erlang:get({This, itemInterface})))),
        Node.

