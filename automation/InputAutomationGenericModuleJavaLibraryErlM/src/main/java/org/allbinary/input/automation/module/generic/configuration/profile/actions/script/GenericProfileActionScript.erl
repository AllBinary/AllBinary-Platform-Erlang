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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.swing.tree.DefaultMutableTreeNode
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface
% import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory
% import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('GenericProfileActionScript').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions.script').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProfileActionScriptNodeInterface
-allbinary_super(['DefaultMutableTreeNode']).
-allbinary_implements(['ProfileActionScriptNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DefaultMutableTreeNode', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Root"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, genericProfileActionJPanel, undefined),
    allbinary_java:init_field(This, profileActionConditionInterfaceVector, undefined),
    ok.


new(GenericProfileActionJPanel, Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GenericProfileActionJPanel, Node),
    This.

'$init'(This, GenericProfileActionJPanel, Node) ->
        'DefaultMutableTreeNode':'$init'(This, erlang:get(allbinary_java:static_key('GenericProfileActionScript', 'NAME'))),
        init_fields(This),
        erlang:put({This, genericProfileActionJPanel}, GenericProfileActionJPanel),
        (erlang:get({This, '$class'})):setProfileActionConditionInterfaceVector(This, 'BasicArrayListD':new()),
        ActionScriptNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('GenericProfileActionData', 'SCRIPT')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionScriptNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionScriptNode, '$class'})):getChildNodes(ActionScriptNode),
            lists:foreach(fun(Index) ->
                ActionConditionNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case ((erlang:get({ActionConditionNode, '$class'})):getNodeType(ActionConditionNode) =:= erlang:get(allbinary_java:static_key('Node', 'ELEMENT_NODE'))) of
                    true ->
                    (erlang:get({This, '$class'})):addCondition(This, 'ProfileActionScriptConditionFactory':getInstance(ActionConditionNode));
                    false -> ok
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false ->
            erlang:error({'Exception', "Profile Action Script Node Null"})
        end.

new(GenericProfileActionJPanel) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GenericProfileActionJPanel),
    This.

'$init'(This, GenericProfileActionJPanel) ->
    'DefaultMutableTreeNode':'$init'(This),
    init_fields(This),
        erlang:put({This, genericProfileActionJPanel}, GenericProfileActionJPanel),
        (erlang:get({This, '$class'})):setProfileActionConditionInterfaceVector(This, 'BasicArrayListD':new()).

addCondition(This, ProfileActionScriptNodeInterface) ->
        (fun(Target_N67040) -> (erlang:get({Target_N67040, '$class'})):putF(Target_N67040, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "addCondition") end)(erlang:get({This, logUtil})),
        (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):add(Target_N67092, ProfileActionScriptNodeInterface) end)((erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This)),
        (erlang:get({This, '$class'})):add(This, ProfileActionScriptNodeInterface).

removeCondition(This, ProfileActionScriptNodeInterface) ->
        (fun(Target_N67197) -> (erlang:get({Target_N67197, '$class'})):putF(Target_N67197, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "removeCondition") end)(erlang:get({This, logUtil})),
        (fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):remove(Target_N67249, ProfileActionScriptNodeInterface) end)((erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This)),
        (erlang:get({This, '$class'})):remove(This, ProfileActionScriptNodeInterface).

toHashMap(This) ->
        HashMap = (fun(Target_N67362) -> (erlang:get({Target_N67362, '$class'})):createHashMap(Target_N67362) end)('StdUtil':getInstance()),
        (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):putF(Target_N67405, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

getProfileActionConditionInterfaceVector(This) ->
        erlang:get({This, profileActionConditionInterfaceVector}).

setProfileActionConditionInterfaceVector(This, ProfileActionConditionInterfaceVector) ->
        erlang:put({This, profileActionConditionInterfaceVector}, ProfileActionConditionInterfaceVector).

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('GenericProfileActionData', 'SCRIPT'))),
        Vector = (erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ProfileActionConditionInterface = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({ProfileActionConditionInterface, '$class'})):toXmlNode(ProfileActionConditionInterface, Document))
        end, lists:seq(0, Size - 1)),
        Node.

