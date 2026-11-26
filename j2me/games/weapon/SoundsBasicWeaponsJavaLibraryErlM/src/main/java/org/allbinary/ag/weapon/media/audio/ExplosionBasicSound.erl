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
% package org.allbinary.ag.weapon.media.audio
% import org.allbinary.media.audio.CompositeSound
% import org.allbinary.media.audio.Sound

-module('ExplosionBasicSound').
-allbinary_package('org.allbinary.ag.weapon.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CompositeSound']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CompositeSound', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, soundInterface}, 'ExplosionBasicSound':new()),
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
        'CompositeSound':'$init'(This, "resource:/wav/explosion.wav"),
        init_fields(This).

getInstance() ->
        erlang:get(allbinary_java:static_key('ExplosionBasicSound', soundInterface)).

