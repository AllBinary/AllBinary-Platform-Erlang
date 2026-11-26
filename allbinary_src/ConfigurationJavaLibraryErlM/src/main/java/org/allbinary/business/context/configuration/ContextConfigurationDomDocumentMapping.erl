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
% package org.allbinary.business.context.configuration
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('ContextConfigurationDomDocumentMapping').
-allbinary_package('org.allbinary.business.context.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomDocumentMappingInterface
-allbinary_implements(['DomDocumentMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, contextConfigurationInterface, undefined),
    ok.


new(ContextConfigurationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ContextConfigurationInterface),
    This.

'$init'(This, ContextConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, contextConfigurationInterface}, ContextConfigurationInterface).

% throws Exception
toXmlDoc(This) ->
        Document = 'DomDocumentHelper':create(),
        Node = (fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):toXmlNode(Target_N65936, Document) end)('ContextConfigurationView':new(erlang:get({This, contextConfigurationInterface}))),
        (erlang:get({Document, '$class'})):appendChild(Document, Node),
        Document.

% throws Exception
toDomDocumentString(This) ->
        'XmlDocumentHelper':toString((erlang:get({This, '$class'})):toXmlDoc(This)).

