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
% package org.allbinary.game.layer.special
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.layer.AllBinaryLayerManager

-module('SpecialAnalogRightGameInputProcessor').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialGameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SpecialGameInputProcessor', Function, Arguments).

init_fields(This) ->
    ok.


new(CollidableDestroyableDamageableLayer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CollidableDestroyableDamageableLayer),
    This.

'$init'(This, CollidableDestroyableDamageableLayer) ->
        'SpecialGameInputProcessor':'$init'(This, CollidableDestroyableDamageableLayer),
        init_fields(This).

% throws Exception
processAnalog(This, AllbinaryLayerManager, GameKeyEvent, XAnalogValue) when is_integer(XAnalogValue) ->
        (fun(Target_N65728) -> (erlang:get({Target_N65728, '$class'})):rightAnalog(Target_N65728, XAnalogValue) end)(erlang:get({This, collidableDestroyableDamageableLayer}));
processAnalog(This, Argument1, Argument2, Argument3) ->
    'SpecialGameInputProcessor':processAnalog(This, Argument1, Argument2, Argument3).

