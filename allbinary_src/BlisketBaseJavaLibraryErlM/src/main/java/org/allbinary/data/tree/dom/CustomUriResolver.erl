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
% package org.allbinary.data.tree.dom
% import javax.xml.transform.Source
% import javax.xml.transform.TransformerException
% import javax.xml.transform.URIResolver
% import javax.xml.transform.stream.StreamSource
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbFilePath
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomUriResolver').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements URIResolver
-allbinary_implements(['URIResolver']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, uriResolverStrings}, 'URIResolverStrings':getInstance()),
    allbinary_java:init_field(This, path, undefined),
    allbinary_java:init_field(This, basicURIResolver, undefined),
    ok.


new(Path, BasicURIResolver) when (is_list(Path) orelse Path =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Path, BasicURIResolver),
    This.

'$init'(This, Path, BasicURIResolver) when (is_list(Path) orelse Path =:= undefined) ->
    init_fields(This),
        erlang:put({This, path}, Path),
        erlang:put({This, basicURIResolver}, BasicURIResolver).

% throws TransformerException
resolve(This, Href, Base) when (is_list(Href) orelse Href =:= undefined), (is_list(Base) orelse Base =:= undefined) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, path})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Href),
            FileAbPath = 'AbFilePath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):contains(Target_N66628, erlang:get({'LogConfigTypeFactory':getInstance(), 'XMLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'ATTEMPT'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Href),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'BASE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Base),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'NEW_PATH'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FileAbPath, '$class'})):toString(FileAbPath)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'NOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'URL_GLOBAL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'REQUIRED_EXTENSION'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67147) -> (erlang:get({Target_N67147, '$class'})):getExtension(Target_N67147) end)(erlang:get({This, basicURIResolver})));
                false -> ok
            end,
            throw({'$return', 'StreamSource':new((fun(Target_N67188) -> (erlang:get({Target_N67188, '$class'})):getInputStream(Target_N67188, FileAbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoTemplateData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoTemplateData':getInstance(), 'ENCRYPTED_EXTENSION'}))))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        erlang:get({This, path}).

