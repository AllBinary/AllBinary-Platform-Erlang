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
% package org.allbinary.data.tree.dom.XslHelper
% import java.io.ByteArrayOutputStream
% import java.io.File
% import java.io.OutputStream
% import java.io.StringBufferInputStream
% import java.util.Objects
% import java.util.concurrent.Callable
% import java.util.function.Supplier
% import javax.xml.transform.Source
% import javax.xml.transform.Templates
% import javax.xml.transform.Transformer
% import javax.xml.transform.TransformerFactory
% import javax.xml.transform.TransformerFactoryConfigurationError
% import javax.xml.transform.URIResolver
% import javax.xml.transform.stream.StreamResult
% import javax.xml.transform.stream.StreamSource
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.w3c.dom.Document
% import org.allbinary.data.tree.dom.XslHelper
% import org.allbinary.data.tree.dom.XslHelper.Processor

-module('TemplatesCache').
-allbinary_package('org.allbinary.data.tree.dom.XslHelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, resolver, undefined),
    allbinary_java:init_field(This, processor, undefined),
    allbinary_java:init_field(This, templates, undefined),
    ok.


new(Resolver) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resolver),
    This.

'$init'(This, Resolver) ->
    init_fields(This),
        erlang:put({This, resolver}, Resolver).

% throws Exception
get(This, Stylesheet) ->
        Selected = (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):getProcessor(Target_N66255) end)('XslHelper':getInstance()),
        case ((erlang:get({This, templates}) =:= undefined) orelse (erlang:get({This, processor}) =/= Selected)) of
            true ->
            Factory = (erlang:get({Selected, '$class'})):newTransformerFactory(Selected),
            (erlang:get({Factory, '$class'})):setURIResolver(Factory, erlang:get({This, resolver})),
            erlang:put({This, templates}, (erlang:get({Factory, '$class'})):newTemplates(Factory, (erlang:get({Stylesheet, '$class'})):call(Stylesheet))),
            erlang:put({This, processor}, Selected);
            false -> ok
        end,
        erlang:get({This, templates}).

