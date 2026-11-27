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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, userEmailEventsConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'UserEmailEventsConfigurationInterface')), '$ctor_N66617'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66129} -> apply(?MODULE, AllBinaryCtor_N66129, [This, Node]);
        false ->
    init_fields(This),
        erlang:put({This, userEmailEventsConfigurationInterface}, 'UserEmailEventsConfiguration':new()),
        ChildNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        EmailEventConfigurationNodeVector = 'DomSearchHelper':getAllNodesNoThrow(erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')), ChildNodeList),
        Size = (erlang:get({EmailEventConfigurationNodeVector, '$class'})):size(EmailEventConfigurationNodeVector),
        lists:foreach(fun(Index) ->
            UserEmailConfigurationNode = (erlang:get({EmailEventConfigurationNodeVector, '$class'})):get(EmailEventConfigurationNodeVector, Index),
            UserEmailEventConfigurationView = 'UserEmailEventConfigurationView':new(UserEmailConfigurationNode),
            (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):addUserEmailEventConfiguration(Target_N66467, (erlang:get({UserEmailEventConfigurationView, '$class'})):getUserEmailEventConfigurationInterface(UserEmailEventConfigurationView)) end)(erlang:get({This, userEmailEventsConfigurationInterface}))
        end, lists:seq(0, Size - 1))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66617'(This, UserEmailEventsConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, userEmailEventsConfigurationInterface}, UserEmailEventsConfigurationInterface).


getUserEmailEventsConfigurationInterface(This) ->
        erlang:get({This, userEmailEventsConfigurationInterface}).

% throws Exception
toXmlNode(This, Document) ->
        UserEmailConfigurationMapping = 'UserEmailEventsConfigurationMapping':new(erlang:get({This, userEmailEventsConfigurationInterface})),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('UserEmailEventsConfigurationData', 'NAME'))),
        EmailEventHashMap = (fun(Target_N66870) -> (erlang:get({Target_N66870, '$class'})):getEventConfigurationHashMap(Target_N66870) end)((erlang:get({This, '$class'})):getUserEmailEventsConfigurationInterface(This)),
        Set = (erlang:get({EmailEventHashMap, '$class'})):keySet(EmailEventHashMap),
        case (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):contains(Target_N66951, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67010) -> (erlang:get({Target_N67010, '$class'})):putF(Target_N67010, allbinary_java:string_concat(["Number Of Email Events Specified in file: ", (erlang:get({Set, '$class'})):size(Set)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        EventNameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(EventNameArray),
        lists:foreach(fun(Index) ->
            EventName = array:get(Index, EventNameArray),
            UserEmailEventsConfigurationInterface = (erlang:get({EmailEventHashMap, '$class'})):get(EmailEventHashMap, EventName),
            UserEmailEventConfigurationView = 'UserEmailEventConfigurationView':new(UserEmailEventsConfigurationInterface),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({UserEmailEventConfigurationView, '$class'})):toXmlNode(UserEmailEventConfigurationView, Document))
        end, lists:seq(0, Size - 1)),
        Node.

