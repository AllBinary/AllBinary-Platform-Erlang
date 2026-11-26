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
% package org.allbinary.android.input.motion.api5
% import org.allbinary.android.input.motion.GameInputMotionInfo

-module('GameInputMotionInfoAPI5').
-allbinary_package('org.allbinary.android.input.motion.api5').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameInputMotionInfo']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameInputMotionInfo', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameInputMotionInfoAPI5':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GameInputMotionInfoAPI5', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GameInputMotionInfo':'$init'(This, 'Integer':'MAX_VALUE'(), 10),
        init_fields(This).

