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
% package org.allbinary.graphics

-module('ScreenListenerHandler').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ScreenListenerHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, screenListenerInterface}, 'ScreenEmptyListener':new()),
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
        erlang:get(allbinary_java:static_key('ScreenListenerHandler', instance)).

setListener(This, ScreenListenerInterface) ->
        erlang:put({This, screenListenerInterface}, ScreenListenerInterface).

fireWithState(This, IsFullScreen) when is_boolean(IsFullScreen) ->
        (fun(Target_N65809) -> (erlang:get({Target_N65809, '$class'})):onFullScreen(Target_N65809, IsFullScreen) end)(erlang:get({This, screenListenerInterface})).

fire(This) ->
        (fun(Target_N65884) -> (erlang:get({Target_N65884, '$class'})):onFullScreenDisplay(Target_N65884) end)(erlang:get({This, screenListenerInterface})).

