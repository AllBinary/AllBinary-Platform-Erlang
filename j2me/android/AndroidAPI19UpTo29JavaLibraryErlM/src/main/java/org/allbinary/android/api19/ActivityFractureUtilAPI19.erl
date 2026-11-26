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
% package org.allbinary.android.api19
% import android.app.Activity
% import android.view.View
% import org.allbinary.android.api5.ActivityFractureUtilAPI5

-module('ActivityFractureUtilAPI19').
-allbinary_package('org.allbinary.android.api19').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ActivityFractureUtilAPI5']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ActivityFractureUtilAPI5', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance19}, 'ActivityFractureUtilAPI19':new()),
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
    'ActivityFractureUtilAPI5':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ActivityFractureUtilAPI19', instance19)).

setFullScreen(This, Activity) ->
        DecorView = (fun(Target_N65798) -> (erlang:get({Target_N65798, '$class'})):getDecorView(Target_N65798) end)((erlang:get({Activity, '$class'})):getWindow(Activity)),
        Visibility = ((erlang:get(allbinary_java:static_key('View', 'SYSTEM_UI_FLAG_IMMERSIVE_STICKY')) bor erlang:get(allbinary_java:static_key('View', 'SYSTEM_UI_FLAG_HIDE_NAVIGATION'))) bor erlang:get(allbinary_java:static_key('View', 'SYSTEM_UI_FLAG_FULLSCREEN'))),
        (erlang:get({DecorView, '$class'})):setSystemUiVisibility(DecorView, Visibility).

