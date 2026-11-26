% 
% AllBinary Open License Version 1 
% Copyright (c) 2007 AllBinary 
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
% package org.allbinary.game.input.resource
% import org.allbinary.input.motion.button.TouchButtonBlankResource
% import org.allbinary.input.motion.button.TouchButtonResource

-module('TouchButtonDowngradeResource').
-allbinary_package('org.allbinary.game.input.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TouchButtonResource']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TouchButtonResource', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'TouchButtonDowngradeResource':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TouchButtonDowngradeResource', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TouchButtonResource':'$init'(This, "/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png"),
        init_fields(This).

