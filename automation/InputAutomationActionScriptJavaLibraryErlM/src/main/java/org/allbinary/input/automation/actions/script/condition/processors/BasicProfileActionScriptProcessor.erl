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
% package org.allbinary.input.automation.actions.script.condition.processors
% import java.awt.event.ActionEvent
% import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory
% import org.allbinary.input.automation.actions.script.ProfileActionScriptItem
% import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('BasicProfileActionScriptProcessor').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProfileActionScriptProcessorInterface
-allbinary_super(['ProfileActionScriptItem']).
-allbinary_implements(['ProfileActionScriptProcessorInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProfileActionScriptItem', Function, Arguments).

init_fields(This) ->
    ok.


new(Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Node),
    This.

'$init'(This, Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
        'ProfileActionScriptItem':'$init'(This, Label, Node),
        init_fields(This).

new(Label) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label),
    This.

'$init'(This, Label) when (is_list(Label) orelse Label =:= undefined) ->
        'ProfileActionScriptItem':'$init'(This, Label),
        init_fields(This).

actionPerformed(This, ActionEvent) ->
        'ProfileActionScriptItem':actionPerformed(This, ActionEvent),
        case ((fun(Target_N66029) -> (erlang:get({Target_N66029, '$class'})):compareTo(Target_N66029, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'DELETE'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
            true ->
            case allbinary_java:instance_of((erlang:get({This, '$class'})):getParent(This), 'ProfileActionScriptConditionInterface') of
                true ->
                ProfileActionScriptConditionInterface = (erlang:get({This, '$class'})):getParent(This),
                (erlang:get({ProfileActionScriptConditionInterface, '$class'})):removeProcessor(ProfileActionScriptConditionInterface, This),
                (fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):updateJTree(Target_N66196) end)((fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):getJTreeInterface(Target_N66203) end)('JTreeInterfaceFactory':getInstance()));
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('GenericProfileActionScriptProcessorData', 'NAME'))),
        Node.

