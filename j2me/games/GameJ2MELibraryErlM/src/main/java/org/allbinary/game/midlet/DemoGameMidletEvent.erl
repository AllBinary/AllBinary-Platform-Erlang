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
% package org.allbinary.game.midlet
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('DemoGameMidletEvent').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, demoGameMidletState, undefined),
    ok.


new(AnyType, DemoGameMidletState) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, DemoGameMidletState),
    This.

'$init'(This, AnyType, DemoGameMidletState) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This),
        erlang:put({This, demoGameMidletState}, DemoGameMidletState).

init(This, AnyType) ->
        (erlang:get({This, '$class'})):setSource(This, AnyType).

setDemoGameMidletState(This, DemoGameMidletState) ->
        erlang:put({This, demoGameMidletState}, DemoGameMidletState).

getDemoGameMidletState(This) ->
        erlang:get({This, demoGameMidletState}).

