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
% import org.allbinary.game.input.mapping.InputToGameKeyMapping

-module('MotionJ2MEGameInputMapping').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['J2MEGameInputMapping']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('J2MEGameInputMapping', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'J2MEGameInputMapping':'$init'(This),
    init_fields(This).


getDefault(This) ->
        (fun(Target_N65640) -> (erlang:get({Target_N65640, '$class'})):getInputMapping(Target_N65640) end)('MotionJ2MEDefaultGameInputMapping':new()).

