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
% package org.allbinary.business.user.modules.configuration
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.time.created.TimeCreatedView
% import org.allbinary.business.time.modified.TimeLastModifiedView
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData
% import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface
% import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('UserConfigurationView').
-allbinary_package('org.allbinary.business.user.modules.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, userConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'UserConfigurationInterface')), '$ctor_N66707'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66014} -> apply(?MODULE, AllBinaryCtor_N66014, [This, Node]);
        false ->
    init_fields(This),
        erlang:put({This, userConfigurationInterface}, 'UserConfiguration':new()),
        ChildNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        EmailConfigurationNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('UserEmailConfigurationData', 'NAME')), ChildNodeList),
        UserEmailConfigurationView = 'UserEmailConfigurationView':new(EmailConfigurationNode),
        UserEmailConfigurationInterface = (erlang:get({UserEmailConfigurationView, '$class'})):getEmailConfigurationInterface(UserEmailConfigurationView),
        (fun(Target_N66287) -> (erlang:get({Target_N66287, '$class'})):setUserEmailConfigurationInterface(Target_N66287, UserEmailConfigurationInterface) end)(erlang:get({This, userConfigurationInterface})),
        TimeCreatedNode = 'DomSearchHelper':getNode(erlang:get({'EntryData':getInstance(), 'TIMECREATED'}), ChildNodeList),
        TimeCreatedView = 'TimeCreatedView':new(TimeCreatedNode),
        (fun(Target_N66453) -> (erlang:get({Target_N66453, '$class'})):setTimeCreated(Target_N66453, (erlang:get({TimeCreatedView, '$class'})):getTimeCreated(TimeCreatedView)) end)(erlang:get({This, userConfigurationInterface})),
        TimeLastModifiedNode = 'DomSearchHelper':getNode(erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), ChildNodeList),
        TimeLastModifiedView = 'TimeLastModifiedView':new(TimeLastModifiedNode),
        (fun(Target_N66623) -> (erlang:get({Target_N66623, '$class'})):setTimeLastModified(Target_N66623, (erlang:get({TimeLastModifiedView, '$class'})):getTimeLastModified(TimeLastModifiedView)) end)(erlang:get({This, userConfigurationInterface}))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66707'(This, UserConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, userConfigurationInterface}, UserConfigurationInterface).


getUserConfigurationInterface(This) ->
        erlang:get({This, userConfigurationInterface}).

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('UserConfigurationData', 'NAME'))),
        UserEmailConfigurationView = 'UserEmailConfigurationView':new((fun(Target_N66916) -> (erlang:get({Target_N66916, '$class'})):getUserEmailConfigurationInterface(Target_N66916) end)(erlang:get({This, userConfigurationInterface}))),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({UserEmailConfigurationView, '$class'})):toXmlNode(UserEmailConfigurationView, Document)),
        TimeCreatedView = 'TimeCreatedView':new((fun(Target_N67027) -> (erlang:get({Target_N67027, '$class'})):getTimeCreated(Target_N67027) end)(erlang:get({This, userConfigurationInterface}))),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({TimeCreatedView, '$class'})):toXmlNode(TimeCreatedView, Document)),
        TimeLastModifiedView = 'TimeLastModifiedView':new((fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):getTimeLastModified(Target_N67142) end)(erlang:get({This, userConfigurationInterface}))),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({TimeLastModifiedView, '$class'})):toXmlNode(TimeLastModifiedView, Document)),
        Node.

