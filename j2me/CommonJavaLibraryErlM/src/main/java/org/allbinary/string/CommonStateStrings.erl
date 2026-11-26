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

-module('CommonStateStrings').
-allbinary_package('org.allbinary.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommonStateStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'CONTEXT'}, "Context: "),
    erlang:put({This, 'FINISH'}, "finish"),
    erlang:put({This, 'CREATE'}, "onCreate"),
    erlang:put({This, 'START'}, "onStart"),
    erlang:put({This, 'RESTART'}, "onRestart"),
    erlang:put({This, 'RESUME'}, "onResume"),
    erlang:put({This, 'PAUSE'}, "onPause"),
    erlang:put({This, 'STOP'}, "onStop"),
    erlang:put({This, 'DESTROY'}, "onDestroy"),
    erlang:put({This, 'BIND'}, "onBind"),
    erlang:put({This, 'ON_SAVE_INSTANCE_STATE'}, "onSaveInstanceState"),
    erlang:put({This, 'ON_START_COMMAND'}, "onStartCommand"),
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
        erlang:get(allbinary_java:static_key('CommonStateStrings', instance)).

