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
% package org.allbinary.string
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsProperty

-module('CommonStrings').
-allbinary_package('org.allbinary.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommonStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EMPTY'}, "Empty"),
    erlang:put({This, 'CREATE_IMAGE'}, "createImage"),
    erlang:put({This, 'PLEASE_WAIT'}, "Please Wait"),
    erlang:put({This, 'PLEASE_WAIT_FOR_SERVER'}, "Please Wait Getting Data From Server..."),
    erlang:put({This, 'PERIODS'}, "..."),
    erlang:put({This, 'LOADING'}, "Loading..."),
    erlang:put({This, 'CONSTRUCTOR'}, "Constructor"),
    erlang:put({This, 'START'}, "Start"),
    erlang:put({This, 'END'}, "End"),
    erlang:put({This, 'EXCEPTION'}, "Exception"),
    erlang:put({This, 'EXCEPTION_LABEL'}, "Exception: "),
    erlang:put({This, 'CLEANUP'}, "cleanup"),
    erlang:put({This, 'INIT'}, "init"),
    erlang:put({This, 'CLOSE'}, "close"),
    erlang:put({This, 'UP'}, "up"),
    erlang:put({This, 'DOWN'}, "down"),
    erlang:put({This, 'LEFT'}, "left"),
    erlang:put({This, 'RIGHT'}, "right"),
    erlang:put({This, 'DIRECTION_NAME'}, array:from_list([erlang:get({This, 'DOWN'}), erlang:get({This, 'LEFT'}), erlang:get({This, 'RIGHT'}), erlang:get({This, 'UP'})])),
    erlang:put({This, 'CREATE'}, "Create"),
    erlang:put({This, 'REMOVE'}, "Remove"),
    erlang:put({This, 'UPDATE'}, "Update"),
    erlang:put({This, 'DELETE'}, "Delete"),
    erlang:put({This, delete}, "delete"),
    erlang:put({This, 'LOAD'}, "load"),
    erlang:put({This, 'SAVE'}, "save"),
    erlang:put({This, 'ADD'}, "Add"),
    erlang:put({This, 'DROP'}, "Drop"),
    erlang:put({This, 'INSERT'}, "Insert"),
    erlang:put({This, 'VISIT'}, "visit"),
    erlang:put({This, 'START_METHOD_NAME'}, erlang:get({This, 'START'})),
    erlang:put({This, 'END_METHOD_NAME'}, "end"),
    erlang:put({This, 'GET'}, "get"),
    erlang:put({This, 'PROCESS'}, "process"),
    erlang:put({This, 'GET_INSTANCE'}, "getInstance"),
    erlang:put({This, 'GET_LIST'}, "getList"),
    erlang:put({This, 'RUN'}, "run"),
    erlang:put({This, 'START_RUNNABLE'}, "Start Runnable"),
    erlang:put({This, 'RUNNING'}, "Running"),
    erlang:put({This, 'END_RUNNABLE'}, "End Runnable"),
    erlang:put({This, 'DISABLE'}, "disable"),
    erlang:put({This, 'ENABLE'}, "enable"),
    erlang:put({This, 'SUCCESS'}, "Command Success"),
    erlang:put({This, 'FAILURE'}, "Command Failed"),
    erlang:put({This, 'NOT_IMPLEMENTED'}, "Not Implemented"),
    erlang:put({This, 'UNKNOWN'}, "Unknown"),
    erlang:put({This, 'ON_EVENT'}, "onEvent"),
    erlang:put({This, 'IS_VALID'}, "isValid"),
    erlang:put({This, 'TOSTRING'}, "toString"),
    erlang:put({This, 'ADD_LISTENER'}, "addListener"),
    erlang:put({This, 'REMOVE_LISTENER'}, "removeListener"),
    erlang:put({This, 'SIZE'}, "size"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CommonStrings', instance)).

