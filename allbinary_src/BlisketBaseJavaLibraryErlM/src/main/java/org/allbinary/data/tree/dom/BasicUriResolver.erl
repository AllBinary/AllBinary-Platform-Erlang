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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, uriResolverStrings}, 'URIResolverStrings':getInstance()),
    allbinary_java:init_field(This, extension, undefined),
    ok.


new(Extension) when (is_list(Extension) orelse Extension =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Extension),
    This.

'$init'(This, Extension) when (is_list(Extension) orelse Extension =:= undefined) ->
    init_fields(This),
        erlang:put({This, extension}, Extension).

getExtension(This) ->
        erlang:get({This, extension}).

% throws TransformerException
resolve(This, Href, Base) when (is_list(Href) orelse Href =:= undefined), (is_list(Base) orelse Base =:= undefined) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Href),
            AbPath = 'AbFilePath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):contains(Target_N66576, erlang:get({'LogConfigTypeFactory':getInstance(), 'XMLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'ATTEMPT'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Href),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'BASE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Base),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'NEW_PATH'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AbPath, '$class'})):toString(AbPath)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'NOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'URL_GLOBAL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'REQUIRED_EXTENSION'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, extension})),
                (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):putF(Target_N67112, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, uriResolverStrings}), 'RESOLVE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', 'StreamSource':new((fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):getInputStream(Target_N67192, AbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoTemplateData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoTemplateData':getInstance(), 'ENCRYPTED_EXTENSION'}))))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, uriResolverStrings}), 'IMPORT_URL'})),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', "BasicUriResolver - Does not work without webapp path should be changed"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

