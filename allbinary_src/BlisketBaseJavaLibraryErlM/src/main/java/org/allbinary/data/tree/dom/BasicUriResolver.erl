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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicUriResolver').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements URIResolver
-allbinary_implements(['URIResolver']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, uriResolverStrings}, 'URIResolverStrings':getInstance()),
    allbinary_java:init_field(This, extension, undefined),
    ok.


new(Extension) when (is_list(Extension) orelse Extension =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Extension),
    This.

'$init'(This, Extension) when (is_list(Extension) orelse Extension =:= undefined) ->
    init_fields(This),
        put({This, extension}, Extension).

getExtension(This) ->
        get({This, extension}).

% throws TransformerException
resolve(This, Href, Base) when (is_list(Href) orelse Href =:= undefined), (is_list(Base) orelse Base =:= undefined) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, Href),
            AbPath = 'AbFilePath':new((get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N66576) -> (get({Target_N66576, '$class'})):contains(Target_N66576, get({'LogConfigTypeFactory':getInstance(), 'XMLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'ATTEMPT'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, Href),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'BASE'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, Base),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'NEW_PATH'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({AbPath, '$class'})):toString(AbPath)),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'NOTE'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'URL_GLOBAL'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'REQUIRED_EXTENSION'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, extension})),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, uriResolverStrings}), 'RESOLVE'}));
                false -> ok
            end,
            throw({'$return', 'StreamSource':new((fun(Target_N67192) -> (get({Target_N67192, '$class'})):getInputStream(Target_N67192, AbPath) end)('CryptFileReader':new(get({'TransformInfoTemplateData':getInstance(), 'UNCRYPTED_EXTENSION'}), get({'TransformInfoTemplateData':getInstance(), 'ENCRYPTED_EXTENSION'}))))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, uriResolverStrings}), 'IMPORT_URL'})),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', "BasicUriResolver - Does not work without webapp path should be changed"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

