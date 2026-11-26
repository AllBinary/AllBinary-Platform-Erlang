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
% package org.allbinary.game.tick
% import org.allbinary.layer.AllBinaryLayerManager

-module('NullTickable').
-allbinary_package('org.allbinary.game.tick').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TickableInterface
-allbinary_implements(['TickableInterface']).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NullTickable':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "NulLTickable"),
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
        erlang:get(allbinary_java:static_key('NullTickable', 'SINGLETON')).

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        ok.

getName(This) ->
        erlang:get({This, 'NAME'}).

