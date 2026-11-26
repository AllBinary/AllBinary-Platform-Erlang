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
% package org.allbinary.game.input
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.util.BasicArrayListD

-module('NoPlayerGameInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NoPlayerGameInput':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NoPlayerGameInput', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'PlayerGameInput':'$init'(This, 'BasicArrayListD':new(), 'BasicArrayListD':new(), (-1)),
        init_fields(This).

onDownGameKeyEvent(This, GameKeyEvent) ->
        ok.

onUpGameKeyEvent(This, GameKeyEvent) ->
        ok.

