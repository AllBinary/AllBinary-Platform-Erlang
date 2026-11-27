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
% import java.io.File
% import java.io.FileInputStream
% import java.util.HashMap
% import java.util.List
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.input.automation.module.InputAutomationModuleData
% import org.allbinary.input.automation.module.NewInputAutomationModulesData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('InputAutomationModuleConfigurations').
-allbinary_package('org.allbinary.input.automation.module.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, hashMap, undefined),
    ok.


new(AbeClientInformation, File) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, File),
    This.

'$init'(This, AbeClientInformation, File) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(File, 'Document')), '$ctor_N66922'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66013} -> apply(?MODULE, AllBinaryCtor_N66013, [This, AbeClientInformation, File]);
        false ->
    init_fields(This),
        (erlang:get({This, '$class'})):setHashMap(This, 'HashMap':new()),
        erlang:put({local, ?MODULE, 'N66013', bytes}, array:new(100000, {default, 0})),
        IdFile = 'FileInputStream':new(File),
        Length = (erlang:get({IdFile, '$class'})):read(IdFile, erlang:get({local, ?MODULE, 'N66013', bytes})),
        Data = allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66013', bytes})),
        EndIndex = allbinary_java:last_index_of(Data, $>),
        Document = 'DomDocumentHelper':create(string:slice(Data, 0, ((EndIndex + 1)) - (0))),
        NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('NewInputAutomationModulesData', 'NAME'))),
        case ((erlang:get({NodeList, '$class'})):getLength(NodeList) > 0) of
            true ->
            NameNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('InputAutomationModuleData', 'NAME'))),
            (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):putF(Target_N66596, allbinary_java:string_concat(["Number Of Module(s) Specified: ", (erlang:get({NameNodeList, '$class'})):getLength(NameNodeList)]), This, "Contructor") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                Node = (erlang:get({NameNodeList, '$class'})):item(NameNodeList, Index),
                (erlang:get({This, '$class'})):add(This, 'InputAutomationModuleConfiguration':new(AbeClientInformation, Node))
            end, lists:seq(0, (erlang:get({NameNodeList, '$class'})):getLength(NameNodeList) - 1));
            false -> ok
        end
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66922'(This, AbeClientInformation, Document) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setHashMap(This, 'HashMap':new()),
        NameNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('InputAutomationModuleData', 'NAME'))),
        (fun(Target_N67032) -> (erlang:get({Target_N67032, '$class'})):putF(Target_N67032, allbinary_java:string_concat(["Number Of Module(s) Specified: ", (erlang:get({NameNodeList, '$class'})):getLength(NameNodeList)]), This, "Contructor") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NameNodeList, '$class'})):item(NameNodeList, Index),
            (erlang:get({This, '$class'})):add(This, 'InputAutomationModuleConfiguration':new(AbeClientInformation, Node))
        end, lists:seq(0, (erlang:get({NameNodeList, '$class'})):getLength(NameNodeList) - 1)).


new(InputAutomationModuleConfigurationList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationModuleConfigurationList),
    This.

'$init'(This, InputAutomationModuleConfigurationList) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setHashMap(This, 'HashMap':new()),
        Size = (erlang:get({InputAutomationModuleConfigurationList, '$class'})):size(InputAutomationModuleConfigurationList),
        erlang:put({local, ?MODULE, 'N67348', inputAutomationModuleConfiguration}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67348', inputAutomationModuleConfiguration}, (erlang:get({InputAutomationModuleConfigurationList, '$class'})):get(InputAutomationModuleConfigurationList, Index)),
            (erlang:get({This, '$class'})):add(This, erlang:get({local, ?MODULE, 'N67348', inputAutomationModuleConfiguration}))
        end, lists:seq(0, Size - 1)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setHashMap(This, 'HashMap':new()).

add(This, InputAutomationModuleConfiguration) ->
        (fun(Target_N67718) -> (erlang:get({Target_N67718, '$class'})):put(Target_N67718, (erlang:get({InputAutomationModuleConfiguration, '$class'})):getClassName(InputAutomationModuleConfiguration), InputAutomationModuleConfiguration) end)((erlang:get({This, '$class'})):getHashMap(This)).

remove(This, InputAutomationModuleConfiguration) ->
        (fun(Target_N67820) -> (erlang:get({Target_N67820, '$class'})):remove(Target_N67820, (erlang:get({InputAutomationModuleConfiguration, '$class'})):getClassName(InputAutomationModuleConfiguration)) end)((erlang:get({This, '$class'})):getHashMap(This)).

getHashMap(This) ->
        erlang:get({This, hashMap}).

setHashMap(This, HashMap) ->
        erlang:put({This, hashMap}, HashMap).

