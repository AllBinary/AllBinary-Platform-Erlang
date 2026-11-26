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
% package org.allbinary.input.automation.configuration
% import java.io.File
% import java.util.List
% import javax.xml.bind.JAXBContext
% import javax.xml.bind.Marshaller
% import javax.xml.bind.annotation.XmlAccessType
% import javax.xml.bind.annotation.XmlAccessorType
% import javax.xml.bind.annotation.XmlElement
% import javax.xml.bind.annotation.XmlRootElement
% import javax.xml.bind.annotation.XmlType
% import org.allbinary.data.tree.dom.document.DomDocumentFileHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil
% import org.w3c.dom.Document

-module('InputAutomationConfiguration').
-allbinary_package('org.allbinary.input.automation.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'FILENAME'}, "InputAutomationConfig.xml"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, installed, false),
    allbinary_java:init_field(This, inputAutomationModuleConfigurationList, undefined),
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

getFile() ->
        'JavaFile':new(erlang:get(allbinary_java:static_key('InputAutomationConfiguration', 'FILENAME'))).

isInstalled(This) ->
        erlang:get({This, installed}).

setInstalled(This, Installed) when is_boolean(Installed) ->
        erlang:put({This, installed}, Installed),
        (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):putF(Target_N66532, allbinary_java:string_concat(["Installed: ", Installed]), This, "setIntalled") end)(erlang:get({This, logUtil})).

getInputAutomationModuleConfigurationList(This) ->
        erlang:get({This, inputAutomationModuleConfigurationList}).

% throws Exception
save(This) ->
        Document = 'DomDocumentHelper':create(),
        File = 'JavaFile':new(erlang:get(allbinary_java:static_key('InputAutomationConfiguration', 'FILENAME'))),
        (fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):copy(Target_N66779, 'AbPath':new((erlang:get({File, '$class'})):getAbsolutePath(File), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})), 'AbPath':new(allbinary_java:string_concat([(erlang:get({File, '$class'})):getAbsolutePath(File), ".bak.xml"]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)('FileUtil':getInstance()),
        JaxbContext = 'JAXBContext':newInstance('InputAutomationConfiguration'),
        Marshaller = (erlang:get({JaxbContext, '$class'})):createMarshaller(JaxbContext),
        (erlang:get({Marshaller, '$class'})):setProperty(Marshaller, erlang:get(allbinary_java:static_key('Marshaller', 'JAXB_FORMATTED_OUTPUT')), true),
        (erlang:get({Marshaller, '$class'})):marshal(Marshaller, This, Document),
        'DomDocumentFileHelper':save('FileWrapperUtil':wrapFile(File), Document).

