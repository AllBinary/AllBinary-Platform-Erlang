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
% package org.allbinary.graphics.canvas.transition.progress
% import android.app.Activity
% import org.allbinary.android.activity.MidletActivityBase
% import org.allbinary.android.activity.SimpleProgressActivityInterface
% import org.allbinary.thread.ARunnable

-module('ProgressRunnable').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, midletActivity, undefined),
    allbinary_java:init_field(This, progressCanvas, undefined),
    ok.


new(MidletActivity, ProgressCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MidletActivity, ProgressCanvas),
    This.

'$init'(This, MidletActivity, ProgressCanvas) ->
    'ARunnable':'$init'(This),
    init_fields(This),
        MidletActivity2 = MidletActivity,
        erlang:put({This, midletActivity}, MidletActivity2),
        erlang:put({This, progressCanvas}, ProgressCanvas).

run(This) ->
        ok.

