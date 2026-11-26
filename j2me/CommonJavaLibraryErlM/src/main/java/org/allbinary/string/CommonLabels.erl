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

-module('CommonLabels').
-allbinary_package('org.allbinary.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommonLabels':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'WIDTH_LABEL'}, " Width: "),
    erlang:put({This, 'HEIGHT_LABEL'}, " Height: "),
    erlang:put({This, 'END_LABEL'}, "End: "),
    erlang:put({This, 'TOTAL_LABEL'}, "Total: "),
    erlang:put({This, 'INDEX_LABEL'}, "index: "),
    erlang:put({This, 'START_LABEL'}, "Start: "),
    erlang:put({This, 'COMMAND_LABEL'}, "Command: "),
    erlang:put({This, 'NAME_LABEL'}, "Name: "),
    erlang:put({This, 'START'}, erlang:get({This, 'START_LABEL'})),
    erlang:put({This, 'ELAPSED'}, " Elapsed: "),
    erlang:put({This, 'CURRENT'}, " Current: "),
    erlang:put({This, 'NEXT'}, "Next"),
    erlang:put({This, 'ITEM_LABEL'}, "Item: "),
    erlang:put({This, 'RESULT_'}, "Result: "),
    erlang:put({This, 'COLON_SEP'}, ": "),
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
        erlang:get(allbinary_java:static_key('CommonLabels', instance)).

