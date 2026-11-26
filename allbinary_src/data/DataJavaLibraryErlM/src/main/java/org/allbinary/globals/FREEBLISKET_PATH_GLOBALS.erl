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
% package org.allbinary.globals
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker

-module('FREEBLISKET_PATH_GLOBALS').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FREEBLISKET_PATH_GLOBALS':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'INSTALLPATH', undefined),
    allbinary_java:init_field(This, 'XSLPATH', undefined),
    erlang:put({This, 'TEMPLATEPATH'}, allbinary_java:string_concat(["template", erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    erlang:put({This, 'STYLEPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'TEMPLATEPATH'}), "style"]), erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    erlang:put({This, 'THEMEPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'STYLEPATH'}), "theme"]), erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    erlang:put({This, 'DBINITPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'}), "db"]), erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    erlang:put({This, 'LINEDATAPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'}), "lineData"]), erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    allbinary_java:init_field(This, 'CONFIGURATIONPATH', undefined),
    allbinary_java:init_field(This, 'USERCONFIGURATIONPATH', undefined),
    allbinary_java:init_field(This, 'CONTEXTCONFIGURATIONPATH', undefined),
    erlang:put({This, 'LICENSEERRORPAGE'}, "LicensingError.jsp"),
    erlang:put({This, 'ERRORPAGE'}, "Error.jsp"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('FREEBLISKET_PATH_GLOBALS', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "install"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        erlang:put({This, 'INSTALLPATH'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "views"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        erlang:put({This, 'XSLPATH'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'XSLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "configuration"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        erlang:put({This, 'CONFIGURATIONPATH'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CONFIGURATIONPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "user"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        erlang:put({This, 'USERCONFIGURATIONPATH'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CONFIGURATIONPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "context"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        erlang:put({This, 'CONTEXTCONFIGURATIONPATH'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)).

