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
% package org.allbinary.logic.communication.smtp.configuration.user.event
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('UserEmailEventConfigurationView').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, userEmailEventConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'UserEmailEventConfigurationInterface')), '$ctor_N66303'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65869} -> apply(?MODULE, AllBinaryCtor_N65869, [This, Node]);
        false ->
    init_fields(This),
        ChildNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        HashMap = (fun(Target_N65931) -> (erlang:get({Target_N65931, '$class'})):createHashMap(Target_N65931) end)('StdUtil':getInstance()),
        Name = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')), ChildNodeList),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')), Name),
        EventListenerClassPath = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')), ChildNodeList),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')), EventListenerClassPath),
        (erlang:get({This, '$class'})):setUserEmailEventConfigurationInterface(This, 'UserEmailEventConfiguration':new(HashMap))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66303'(This, UserEmailEventConfigurationInterface) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setUserEmailEventConfigurationInterface(This, UserEmailEventConfigurationInterface).


% throws Exception
toXmlNode(This, Document) ->
        UserEmailEventConfigurationMapping = 'UserEmailEventConfigurationMapping':new((erlang:get({This, '$class'})):getUserEmailEventConfigurationInterface(This)),
        HashMap = (erlang:get({UserEmailEventConfigurationMapping, '$class'})):toHashMap(UserEmailEventConfigurationMapping),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')), HashMap),
        Node.

getUserEmailEventConfigurationInterface(This) ->
        erlang:get({This, userEmailEventConfigurationInterface}).

setUserEmailEventConfigurationInterface(This, UserEmailEventConfigurationInterface) ->
        erlang:put({This, userEmailEventConfigurationInterface}, UserEmailEventConfigurationInterface).

