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
% package org.allbinary.logic.communication.smtp.configuration.user
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData
% import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface
% import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEmailConfigurationView').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, userEmailConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'UserEmailConfigurationInterface')), '$ctor_N66670'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66239} -> apply(?MODULE, AllBinaryCtor_N66239, [This, Node]);
        false ->
    init_fields(This),
        case (fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):contains(Target_N66250, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):putF(Target_N66309, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, userEmailConfigurationInterface}, 'UserEmailConfiguration':new()),
        ChildNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        UserEmailEventsConfigurationNode = 'DomSearchHelper':getNodeNoThrow(erlang:get(allbinary_java:static_key('UserEmailEventsConfigurationData', 'NAME')), ChildNodeList),
        UserEmailEventsConfigurationView = 'UserEmailEventsConfigurationView':new(UserEmailEventsConfigurationNode),
        (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):setUserEmailEventsConfigurationInterface(Target_N66586, (erlang:get({UserEmailEventsConfigurationView, '$class'})):getUserEmailEventsConfigurationInterface(UserEmailEventsConfigurationView)) end)(erlang:get({This, userEmailConfigurationInterface}))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66670'(This, UserEmailConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, userEmailConfigurationInterface}, UserEmailConfigurationInterface).


getEmailConfigurationInterface(This) ->
        erlang:get({This, userEmailConfigurationInterface}).

% throws Exception
toXmlNode(This, Document) ->
        EmailConfigurationMapping = 'UserEmailConfigurationMapping':new(erlang:get({This, userEmailConfigurationInterface})),
        HashMap = (erlang:get({EmailConfigurationMapping, '$class'})):toHashMap(EmailConfigurationMapping),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('UserEmailConfigurationData', 'NAME')), HashMap),
        UserEmailConfigurationInterface = (erlang:get({This, '$class'})):getEmailConfigurationInterface(This),
        UserEmailEventsConfigurationInterface = (erlang:get({UserEmailConfigurationInterface, '$class'})):getUserEmailEventsConfigurationInterface(UserEmailConfigurationInterface),
        UserEmailEventsConfigurationView = 'UserEmailEventsConfigurationView':new(UserEmailEventsConfigurationInterface),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({UserEmailEventsConfigurationView, '$class'})):toXmlNode(UserEmailEventsConfigurationView, Document)),
        Node.

