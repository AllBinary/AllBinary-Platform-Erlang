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
% package org.allbinary.android.activity
% import android.view.View

-module('NullKeyInputViewComposite').
-allbinary_package('org.allbinary.android.activity').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements KeyInputViewCompositeInterface
-allbinary_implements(['KeyInputViewCompositeInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_KEY_INPUT_VIEW_COMPOSITE'}, 'NullKeyInputViewComposite':new()),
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
    init_fields(This).


setKeyInputView(This, KeyInputView) ->
        ok.

getRootView(This) ->
        erlang:error({'RuntimeException'}).

getView(This) ->
        erlang:error({'RuntimeException'}).

runOnUiThread(This, Action) ->
        ok.

