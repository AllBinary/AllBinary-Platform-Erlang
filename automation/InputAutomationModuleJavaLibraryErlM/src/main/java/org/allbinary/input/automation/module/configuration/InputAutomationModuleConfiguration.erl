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
% package org.allbinary.input.automation.module.configuration
% import javax.xml.bind.annotation.XmlAccessType
% import javax.xml.bind.annotation.XmlAccessorType
% import javax.xml.bind.annotation.XmlElement
% import javax.xml.bind.annotation.XmlRootElement
% import javax.xml.bind.annotation.XmlType
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.automation.InputAutomationData
% import org.allbinary.input.automation.module.InputAutomationModuleData
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('InputAutomationModuleConfiguration').
-allbinary_package('org.allbinary.input.automation.module.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, className, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, inputAutomationModuleInterface, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(AbeClientInformation, Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, Node),
    This.

'$init'(This, AbeClientInformation, Node) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, AbeClientInformation, Node).

new(AbeClientInformation, Name, ClassName) when (is_list(Name) orelse Name =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, Name, ClassName),
    This.

'$init'(This, AbeClientInformation, Name, ClassName) when (is_list(Name) orelse Name =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):setClassName(This, ClassName),
        (erlang:get({This, '$class'})):init(This, AbeClientInformation).

new(InputAutomationModuleInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationModuleInterface),
    This.

'$init'(This, InputAutomationModuleInterface) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setInputAutomationModuleInterface(This, InputAutomationModuleInterface),
        (erlang:get({This, '$class'})):setClassName(This, 'Class':getName(erlang:get({erlang:get({This, inputAutomationModuleInterface}), '$class'}))).

% throws Exception
init(This, AbeClientInformation, Node) ->
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        case (NodeList =/= undefined) of
            true ->
            ClassNameNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')), NodeList),
            case (ClassNameNode =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):setClassName(This, 'DomNodeHelper':getTextNodeValue(ClassNameNode)),
                (erlang:get({This, '$class'})):init(This, AbeClientInformation);
                false ->
                (fun(Target_N67093) -> (erlang:get({Target_N67093, '$class'})):putF(Target_N67093, "Class Node Null", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
            end;
            false ->
            (fun(Target_N66934) -> (erlang:get({Target_N66934, '$class'})):putF(Target_N66934, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('InputAutomationData', 'NAME')), " Node Has No Children"]), This, "Contructor") end)(erlang:get({This, logUtil}))
        end.

init(This, AbeClientInformation) ->
        try
            (fun(Target_N67328) -> (erlang:get({Target_N67328, '$class'})):putF(Target_N67328, allbinary_java:string_concat(["Name: ", (erlang:get({This, '$class'})):getName(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67393) -> (erlang:get({Target_N67393, '$class'})):putF(Target_N67393, allbinary_java:string_concat(["ClassName: ", erlang:get({This, className})]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setInputAutomationModuleInterface(This, (fun(Target_N67473) -> (erlang:get({Target_N67473, '$class'})):getInstance(Target_N67473, AbeClientInformation, (erlang:get({This, '$class'})):getClassName(This)) end)((fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):getInstance(Target_N67480) end)('AbeFactory':getInstance())))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):put(Target_N67551, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil})),
            erlang:error({'RuntimeException'})
        end.

% throws Exception
toDomNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('InputAutomationModuleData', 'NAME'))),
        ClassNameNode = 'ModDomHelper':createTextNode(Document, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')), (erlang:get({This, '$class'})):getClassName(This)),
        (erlang:get({Node, '$class'})):appendChild(Node, ClassNameNode),
        Node.

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N68005) -> (erlang:get({Target_N68005, '$class'})):putF(Target_N68005, allbinary_java:string_concat(["Name: ", Name]), This, "setName") end)(erlang:get({This, logUtil})),
        erlang:put({This, name}, Name).

getClassName(This) ->
        erlang:get({This, className}).

setClassName(This, ClassName) when (is_list(ClassName) orelse ClassName =:= undefined) ->
        (fun(Target_N68173) -> (erlang:get({Target_N68173, '$class'})):putF(Target_N68173, allbinary_java:string_concat(["ClassName : ", ClassName]), This, "setClassName") end)(erlang:get({This, logUtil})),
        erlang:put({This, className}, ClassName).

getInputAutomationModuleInterface(This) ->
        erlang:get({This, inputAutomationModuleInterface}).

setInputAutomationModuleInterface(This, InputAutomationModuleInterface) ->
        (fun(Target_N68348) -> (erlang:get({Target_N68348, '$class'})):putF(Target_N68348, allbinary_java:string_concat(["InputAutomationModuleFactoryInterface : ", InputAutomationModuleInterface]), This, "setInputAutomationModuleInterface") end)(erlang:get({This, logUtil})),
        erlang:put({This, inputAutomationModuleInterface}, InputAutomationModuleInterface),
        (erlang:get({This, '$class'})):setName(This, (fun(Target_N68438) -> (erlang:get({Target_N68438, '$class'})):getName(Target_N68438) end)(erlang:get({This, inputAutomationModuleInterface}))).

