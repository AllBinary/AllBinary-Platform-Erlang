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
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('TransformInfoHttpSearch').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoHttp']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoHttp', Function, Arguments).

init_fields(This) ->
    ok.


new(SearchRequest) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SearchRequest),
    This.

'$init'(This, SearchRequest) ->
        'TransformInfoHttp':'$init'(This, (erlang:get({SearchRequest, '$class'})):getPropertiesHashMap(SearchRequest), (erlang:get({SearchRequest, '$class'})):getPageContext(SearchRequest)),
        init_fields(This),
        case ((fun(Target_N65874) -> (erlang:get({Target_N65874, '$class'})):getName(Target_N65874) end)((erlang:get({SearchRequest, '$class'})):getStoreFront(SearchRequest)) =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):setStoreName(This, (fun(Target_N65971) -> (erlang:get({Target_N65971, '$class'})):getName(Target_N65971) end)((erlang:get({SearchRequest, '$class'})):getStoreFront(SearchRequest)));
            false ->
            (erlang:get({This, '$class'})):setStoreName(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        DataFileName = (erlang:get({SearchRequest, '$class'})):getXslFile(SearchRequest),
        (erlang:get({This, '$class'})):setTemplateFile(This, DataFileName).

% throws Exception
getPath(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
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

