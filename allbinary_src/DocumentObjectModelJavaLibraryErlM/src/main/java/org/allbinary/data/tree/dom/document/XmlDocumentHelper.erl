% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.data.tree.dom.document
% import java.io.ByteArrayOutputStream
% import java.io.StringReader
% import java.io.StringWriter
% import java.io.Writer
% import javax.xml.parsers.DocumentBuilderFactory
% import javax.xml.transform.OutputKeys
% import javax.xml.transform.Transformer
% import javax.xml.transform.TransformerConfigurationException
% import javax.xml.transform.TransformerFactory
% import javax.xml.transform.dom.DOMSource
% import javax.xml.transform.stream.StreamResult
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.java.characters.CharacterSetData
% import org.allbinary.data.tree.dom.XslHelper
% import org.w3c.dom.Document
% import org.xml.sax.InputSource

-module('XmlDocumentHelper').
-allbinary_package('org.allbinary.data.tree.dom.document').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'XmlDocumentHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'INDENT_NUMBER'}, "indent-number"),
    allbinary_java:init_field(This, indent, 0),
    allbinary_java:init_field(This, ignoreDeclaration, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('XmlDocumentHelper', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, 4, true).

init(This, Indent, IgnoreDeclaration) when is_integer(Indent), is_boolean(IgnoreDeclaration) ->
        erlang:put({This, indent}, Indent),
        erlang:put({This, ignoreDeclaration}, IgnoreDeclaration).

% throws TransformerConfigurationException
createTransformer(This, Indent, IgnoreDeclaration) when is_integer(Indent), is_boolean(IgnoreDeclaration) ->
        BooleanFactory = 'BooleanFactory':getInstance(),
        TransformerFactory = (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):newTransformerFactory(Target_N66552) end)('XslHelper':getInstance()),
        try
            (erlang:get({TransformerFactory, '$class'})):setAttribute(TransformerFactory, erlang:get({This, 'INDENT_NUMBER'}), Indent)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end,
        Transformer = (erlang:get({TransformerFactory, '$class'})):newTransformer(TransformerFactory),
        (erlang:get({Transformer, '$class'})):setOutputProperty(Transformer, erlang:get(allbinary_java:static_key('OutputKeys', 'ENCODING')), erlang:get({'CharacterSetData':getInstance(), 'UTF_8'})),
        (erlang:get({Transformer, '$class'})):setOutputProperty(Transformer, erlang:get(allbinary_java:static_key('OutputKeys', 'OMIT_XML_DECLARATION')), case IgnoreDeclaration of true -> erlang:get({BooleanFactory, 'YES'}); false -> erlang:get({BooleanFactory, 'NO'}) end),
        (erlang:get({Transformer, '$class'})):setOutputProperty(Transformer, erlang:get(allbinary_java:static_key('OutputKeys', 'INDENT')), erlang:get({BooleanFactory, 'YES'})),
        Transformer.

% throws TransformerConfigurationException
createTransformer(This) ->
        erlang:put({local, ?MODULE, 'N67011', currentIndent}, 0),
        erlang:put({local, ?MODULE, 'N67011', currentIgnoreDeclaration}, false),
        begin % synchronized
            erlang:put({local, ?MODULE, 'N67011', currentIndent}, erlang:get({This, indent})),
            erlang:put({local, ?MODULE, 'N67011', currentIgnoreDeclaration}, erlang:get({This, ignoreDeclaration}))
        end,
        (erlang:get({This, '$class'})):createTransformer(This, erlang:get({local, ?MODULE, 'N67011', currentIndent}), erlang:get({local, ?MODULE, 'N67011', currentIgnoreDeclaration})).

% throws Exception
format(This, XmlString) when (is_list(XmlString) orelse XmlString =:= undefined) ->
        (erlang:get({This, '$class'})):formatWithTransformer(This, XmlString, (erlang:get({This, '$class'})):createTransformer(This)).

% throws Exception
formatWithTransformer(This, XmlString, Transformer) when (is_list(XmlString) orelse XmlString =:= undefined) ->
        Src = 'InputSource':new('StringReader':new(XmlString)),
        Document = (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):parse(Target_N67419, Src) end)((fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):newDocumentBuilder(Target_N67426) end)('DocumentBuilderFactory':newInstance())),
        Out = 'StringWriter':new(),
        (erlang:get({Transformer, '$class'})):transform(Transformer, 'DOMSource':new(Document), 'StreamResult':new(Out)),
        (erlang:get({Out, '$class'})):toString(Out).

% throws Exception
toString(Document) ->
        try
        try
            DomSource = 'DOMSource':new(Document),
            ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
            StreamResult = 'StreamResult':new(ByteArrayOutputStream),
            CopyTransformerFactory = (fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):newTransformerFactory(Target_N67891) end)('XslHelper':getInstance()),
            CopyTransformer = (erlang:get({CopyTransformerFactory, '$class'})):newTransformer(CopyTransformerFactory),
            (erlang:get({CopyTransformer, '$class'})):transform(CopyTransformer, DomSource, StreamResult),
            throw({'$return', (erlang:get({ByteArrayOutputStream, '$class'})):toString(ByteArrayOutputStream)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

