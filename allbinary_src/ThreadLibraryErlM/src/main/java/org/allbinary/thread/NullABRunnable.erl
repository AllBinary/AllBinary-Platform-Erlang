% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.thread

-module('NullABRunnable').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABRunnable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'NullABRunnable':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ABRunnable':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('NullABRunnable', instance)).

isRunning(This) ->
        false.

