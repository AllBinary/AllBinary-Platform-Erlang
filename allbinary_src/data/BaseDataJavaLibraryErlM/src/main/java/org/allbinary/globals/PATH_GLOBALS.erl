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
% import org.allbinary.string.CommonStrings

-module('PATH_GLOBALS').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'PATH_GLOBALS':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'DATA_PATH', undefined),
    allbinary_java:init_field(This, 'INIT_PATH', undefined),
    allbinary_java:init_field(This, 'VIEWS_PATH', undefined),
    allbinary_java:init_field(This, 'LOG_PATH', undefined),
    allbinary_java:init_field(This, 'BACKUP_PATH', undefined),
    ok.


getInstance() ->
        get(allbinary_java:static_key('PATH_GLOBALS', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        AbPathData = 'AbPathData':getInstance(),
        (get({StringBuffer, '$class'})):append(StringBuffer, "data"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({AbPathData, 'SEPARATOR'})),
        put({This, 'DATA_PATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'DATA_PATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'CommonStrings':getInstance(), 'INIT'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({AbPathData, 'SEPARATOR'})),
        put({This, 'INIT_PATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'DATA_PATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "log"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({AbPathData, 'SEPARATOR'})),
        put({This, 'LOG_PATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'DATA_PATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "backup"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({AbPathData, 'SEPARATOR'})),
        put({This, 'BACKUP_PATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'INIT_PATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "views"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({AbPathData, 'SEPARATOR'})),
        put({This, 'VIEWS_PATH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)).

