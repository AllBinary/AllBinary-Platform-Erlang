% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.emulator.swt
% import org.allbinary.thread.NullRunnable
% import org.eclipse.swt.widgets.Display

-module('SWTProcessor').
-allbinary_package('org.allbinary.emulator.swt').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SWTProcessor':new()),
    ok.

init_fields(This) ->
    erlang:put({This, runnable}, 'NullRunnable':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SWTProcessor', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

process(This, Display) ->
        (erlang:get({Display, '$class'})):sleep(Display).

