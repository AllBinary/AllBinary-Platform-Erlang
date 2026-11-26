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
% package org.allbinary.logic.control.workflow

-module('WorkFlowData').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'WorkFlowData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'WORKFLOWS'}, "WORKFLOWS"),
    erlang:put({This, 'WORKFLOW'}, "WORKFLOW"),
    erlang:put({This, 'NAME'}, "WORKFLOW_NAME"),
    erlang:put({This, 'DATA'}, "WORKFLOW_DATA"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('WorkFlowData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

