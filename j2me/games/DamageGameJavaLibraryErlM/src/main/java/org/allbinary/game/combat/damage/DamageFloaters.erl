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
% package org.allbinary.game.combat.damage
% import org.allbinary.graphics.paint.Paintable

-module('DamageFloaters').
-allbinary_package('org.allbinary.game.combat.damage').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'DamageFloaters':new()),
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
    'Paintable':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('DamageFloaters', 'SINGLETON')).

add(This, Damage) when is_integer(Damage) ->
        ok;
add(This, Argument1) ->
    'Paintable':add(This, Argument1).

