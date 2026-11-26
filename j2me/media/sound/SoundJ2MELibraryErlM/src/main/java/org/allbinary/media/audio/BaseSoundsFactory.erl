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
% package org.allbinary.media.audio

-module('BaseSoundsFactory').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements SoundsFactoryInterface
-allbinary_implements(['SoundsFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, initialized, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


init(This) ->
        ok.

% throws Exception
getSoundInterfaceArray(This) ->
        array:new(0, {default, undefined}).

setInitialized(This, Initialized) when is_boolean(Initialized) ->
        erlang:put({This, initialized}, Initialized).

isInitialized(This) ->
        erlang:get({This, initialized}).

