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
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEmailEventsConfigurationView').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, userEmailEventsConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        put({This, userEmailEventsConfigurationInterface}, 'UserEmailEventsConfiguration':new()),
        ChildNodeList = (get({Node, '$class'})):getChildNodes(Node),
        EmailEventConfigurationNodeVector = 'DomSearchHelper':getAllNodesNoThrow(get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')), ChildNodeList),
        Size = (get({EmailEventConfigurationNodeVector, '$class'})):size(EmailEventConfigurationNodeVector),
        lists:foreach(fun(Index) ->
            UserEmailConfigurationNode = (get({EmailEventConfigurationNodeVector, '$class'})):get(EmailEventConfigurationNodeVector, Index),
            UserEmailEventConfigurationView = 'UserEmailEventConfigurationView':new(UserEmailConfigurationNode),
            (get({get({This, userEmailEventsConfigurationInterface}), '$class'})):addUserEmailEventConfiguration(get({This, userEmailEventsConfigurationInterface}), (get({UserEmailEventConfigurationView, '$class'})):getUserEmailEventConfigurationInterface(UserEmailEventConfigurationView))
        end, lists:seq(0, Size - 1))
% unreachable Java constructor overload with the same guards as an earlier clause
.


getUserEmailEventsConfigurationInterface(This) ->
        get({This, userEmailEventsConfigurationInterface}).

% throws Exception
toXmlNode(This, Document) ->
        UserEmailConfigurationMapping = 'UserEmailEventsConfigurationMapping':new(get({This, userEmailEventsConfigurationInterface})),
        Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('UserEmailEventsConfigurationData', 'NAME'))),
        EmailEventHashMap = (fun(Target_N66870) -> (get({Target_N66870, '$class'})):getEventConfigurationHashMap(Target_N66870) end)((get({This, '$class'})):getUserEmailEventsConfigurationInterface(This)),
        Set = (get({EmailEventHashMap, '$class'})):keySet(EmailEventHashMap),
        case (fun(Target_N66951) -> (get({Target_N66951, '$class'})):contains(Target_N66951, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Number Of Email Events Specified in file: ", (get({Set, '$class'})):size(Set)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        EventNameArray = (get({Set, '$class'})):toArray(Set),
        Size = array:size(EventNameArray),
        lists:foreach(fun(Index) ->
            EventName = array:get(Index, EventNameArray),
            UserEmailEventsConfigurationInterface = (get({EmailEventHashMap, '$class'})):get(EmailEventHashMap, EventName),
            UserEmailEventConfigurationView = 'UserEmailEventConfigurationView':new(UserEmailEventsConfigurationInterface),
            (get({Node, '$class'})):appendChild(Node, (get({UserEmailEventConfigurationView, '$class'})):toXmlNode(UserEmailEventConfigurationView, Document))
        end, lists:seq(0, Size - 1)),
        Node.

