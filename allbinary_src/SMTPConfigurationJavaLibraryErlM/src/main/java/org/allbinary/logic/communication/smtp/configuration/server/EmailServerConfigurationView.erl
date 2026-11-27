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
% package org.allbinary.logic.communication.smtp.configuration.server
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('EmailServerConfigurationView').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.server').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, emailServerConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'EmailServerConfigurationInterface')), '$ctor_N66216'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65839} -> apply(?MODULE, AllBinaryCtor_N65839, [This, Node]);
        false ->
    init_fields(This),
        ChildNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        Server = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'SERVER')), ChildNodeList),
        AccountName = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'ACCOUNT')), ChildNodeList),
        Password = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'PASSWORD')), ChildNodeList),
        erlang:put({This, emailServerConfigurationInterface}, 'EmailServerConfiguration':new(AccountName, Password, Server))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66216'(This, EmailServerConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, emailServerConfigurationInterface}, EmailServerConfigurationInterface).


getEmailConfigurationInterface(This) ->
        erlang:get({This, emailServerConfigurationInterface}).

% throws Exception
toXmlNode(This, Document) ->
        EmailConfigurationMapping = 'EmailServerConfigurationMapping':new(erlang:get({This, emailServerConfigurationInterface})),
        HashMap = (erlang:get({EmailConfigurationMapping, '$class'})):toHashMap(EmailConfigurationMapping),
        Node = 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'NAME')), HashMap),
        Node.

