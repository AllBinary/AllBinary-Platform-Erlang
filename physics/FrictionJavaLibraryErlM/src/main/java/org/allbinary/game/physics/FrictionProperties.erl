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
% package org.allbinary.game.physics
% import org.allbinary.game.physics.friction.FrictionData
% import org.allbinary.game.physics.velocity.DragVelocityBehavior
% import org.allbinary.game.physics.velocity.VelocityProperties

-module('FrictionProperties').
-allbinary_package('org.allbinary.game.physics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

friction(This, VelocityProperties, Nominator) when is_integer(Nominator) ->
        (fun(Target_N65717) -> (erlang:get({Target_N65717, '$class'})):reduce(Target_N65717, VelocityProperties, Nominator, 'FrictionData':getFrictionDenominator()) end)(erlang:get(allbinary_java:static_key('DragVelocityBehavior', instance))).

