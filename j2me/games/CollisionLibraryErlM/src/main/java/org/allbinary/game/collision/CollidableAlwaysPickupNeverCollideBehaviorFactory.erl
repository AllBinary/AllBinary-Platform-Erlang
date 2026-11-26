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
% package org.allbinary.game.collision

-module('CollidableAlwaysPickupNeverCollideBehaviorFactory').
-allbinary_package('org.allbinary.game.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableBaseBehaviorFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableBaseBehaviorFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'CollidableAlwaysPickupNeverCollideBehaviorFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, instance}, 'CollidableAlwaysPickupNeverCollideBehavior':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CollidableBaseBehaviorFactory':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CollidableAlwaysPickupNeverCollideBehaviorFactory', instanceC)).

createBehavior(This) ->
        erlang:get({This, instance}).

