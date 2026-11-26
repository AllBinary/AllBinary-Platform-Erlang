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

-module('EarlySoundsFactory').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseSoundsFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseSoundsFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'EarlySoundsFactory':new()),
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
    'BaseSoundsFactory':'$init'(This),
    init_fields(This).


% throws Exception
getSoundInterfaceArray(This) ->
        erlang:put({local, ?MODULE, 'N65641', soundInterfaceArray}, array:new(2, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65641', index}, 0),
        erlang:put({local, ?MODULE, 'N65641', soundInterfaceArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N65641', index}), erlang:put({local, ?MODULE, 'N65641', index}, erlang:get({local, ?MODULE, 'N65641', index}) + 1)), 'SelectSound':getInstance(), erlang:get({local, ?MODULE, 'N65641', soundInterfaceArray}))),
        erlang:put({local, ?MODULE, 'N65641', soundInterfaceArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N65641', index}), erlang:put({local, ?MODULE, 'N65641', index}, erlang:get({local, ?MODULE, 'N65641', index}) + 1)), 'ErrorSound':getInstance(), erlang:get({local, ?MODULE, 'N65641', soundInterfaceArray}))),
        erlang:get({local, ?MODULE, 'N65641', soundInterfaceArray}).

getInstance() ->
        erlang:get(allbinary_java:static_key('EarlySoundsFactory', instance)).

