%
% AllBinary Open License Version 1
% Copyright (c) 2009 AllBinary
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
% package org.allbinary.android.input.motion

-module('NoMotionEventProcessor').
-allbinary_package('org.allbinary.android.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionEventProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionEventProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'MotionEventProcessor':new()),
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
    'MotionEventProcessor':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('NoMotionEventProcessor', 'SINGLETON')).

