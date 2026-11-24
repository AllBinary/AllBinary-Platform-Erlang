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
    put({?MODULE, instance}, 'FREEBLISKET_PATH_GLOBALS':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'INSTALLPATH', undefined),
    allbinary_java:init_field(This, 'XSLPATH', undefined),
    put({This, 'TEMPLATEPATH'}, allbinary_java:string_concat(["template", get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    put({This, 'STYLEPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([get({This, 'TEMPLATEPATH'}), "style"]), get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    put({This, 'THEMEPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([get({This, 'STYLEPATH'}), "theme"]), get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    put({This, 'DBINITPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([get({(fun(Target_N66086) -> (get({Target_N66086, '$class'})):getInstance(Target_N66086) end)(get(allbinary_java:static_key('FREEBLISKET_PATH_GLOBALS', 'PATH_GLOBALS'))), 'INIT_PATH'}), "db"]), get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    put({This, 'LINEDATAPATH'}, allbinary_java:string_concat([allbinary_java:string_concat([get({(fun(Target_N66182) -> (get({Target_N66182, '$class'})):getInstance(Target_N66182) end)(get(allbinary_java:static_key('FREEBLISKET_PATH_GLOBALS', 'PATH_GLOBALS'))), 'INIT_PATH'}), "lineData"]), get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    allbinary_java:init_field(This, 'CONFIGURATIONPATH', undefined),
    allbinary_java:init_field(This, 'USERCONFIGURATIONPATH', undefined),
    allbinary_java:init_field(This, 'CONTEXTCONFIGURATIONPATH', undefined),
    put({This, 'LICENSEERRORPAGE'}, "LicensingError.jsp"),
    put({This, 'ERRORPAGE'}, "Error.jsp"),
    ok.


getInstance() ->
        get(allbinary_java:static_key('FREEBLISKET_PATH_GLOBALS', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, "install"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        put({This, 'INSTALLPATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({(fun(Target_N66649) -> (get({Target_N66649, '$class'})):getInstance(Target_N66649) end)(get(allbinary_java:static_key('FREEBLISKET_PATH_GLOBALS', 'PATH_GLOBALS'))), 'INIT_PATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "views"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        put({This, 'XSLPATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'XSLPATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "configuration"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        put({This, 'CONFIGURATIONPATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'CONFIGURATIONPATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "user"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        put({This, 'USERCONFIGURATIONPATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'CONFIGURATIONPATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "context"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        put({This, 'CONTEXTCONFIGURATIONPATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)).

