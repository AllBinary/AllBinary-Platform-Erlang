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
% import org.eclipse.swt.widgets.Display

-module('SWTRunnableProcessor').
-allbinary_package('org.allbinary.emulator.swt').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SWTProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SWTProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceR}, 'SWTRunnableProcessor':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SWTRunnableProcessor', instanceR)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SWTProcessor':'$init'(This),
    init_fields(This),
        ok.

process(This, Display) ->
        (fun(Target_N65765) -> (erlang:get({Target_N65765, '$class'})):run(Target_N65765) end)(erlang:get({This, runnable})).

