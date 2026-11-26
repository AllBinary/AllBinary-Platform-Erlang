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
% package org.allbinary.logic.visual.transform.info
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoHttpContext').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoHttp']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoHttp', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(DatabaseHashMap, PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseHashMap, PropertiesHashMap, PageContext),
    This.

'$init'(This, DatabaseHashMap, PropertiesHashMap, PageContext) ->
        'TransformInfoHttp':'$init'(This, DatabaseHashMap, PropertiesHashMap, PageContext),
        init_fields(This),
        case (fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):contains(Target_N66047, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Database HashMap: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({DatabaseHashMap, '$class'})):toString(DatabaseHashMap)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nProperties HashMap: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)),
            (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):putF(Target_N66277, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setStoreName(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
        'TransformInfoHttp':'$init'(This, PropertiesHashMap, PageContext),
        init_fields(This),
        case (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):contains(Target_N66501, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):putF(Target_N66560, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setStoreName(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

% throws Exception
getPath(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'INSTALLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getStoreName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

% throws Exception
getTemplateFilePath(This) ->
        'AbPath':new((erlang:get({This, '$class'})):getPath(This), (erlang:get({This, '$class'})):getTemplateFile(This)).

% throws Exception
getObjectConfigFilePath(This) ->
        'AbPath':new((erlang:get({This, '$class'})):getPath(This), (erlang:get({This, '$class'})):getObjectConfigFile(This)).

% throws Exception
getDataFilePath(This) ->
        'AbPath':new((erlang:get({This, '$class'})):getPath(This), (erlang:get({This, '$class'})):getDataFile(This)).

