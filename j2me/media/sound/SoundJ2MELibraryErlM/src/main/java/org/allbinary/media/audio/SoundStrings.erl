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
% package org.allbinary.media.audio

-module('SoundStrings').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SoundStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'STOP_ALL'}, "stopAll"),
    erlang:put({This, 'CLOSE_ALL'}, "closeAll"),
    erlang:put({This, 'SOUND'}, " Sound: "),
    erlang:put({This, 'INIT_SOUND'}, "Initializing Sound: "),
    erlang:put({This, 'STOPPING_SOUND'}, "Stopping Sound: "),
    erlang:put({This, 'CLOSING_SOUND'}, "Closing Sound: "),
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
        erlang:get(allbinary_java:static_key('SoundStrings', instance)).

