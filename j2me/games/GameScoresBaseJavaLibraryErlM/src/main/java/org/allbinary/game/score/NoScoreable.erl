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
% package org.allbinary.game.score

-module('NoScoreable').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Scoreable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Scoreable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NoScoreable':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NoScoreable', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'Scoreable':'$init'(This, 0),
        init_fields(This).

addPoints(This, Points) when is_integer(Points) ->
        ok;
addPoints(This, Argument1) ->
    'Scoreable':addPoints(This, Argument1).

removePoints(This, Points) when is_integer(Points) ->
        ok;
removePoints(This, Argument1) ->
    'Scoreable':removePoints(This, Argument1).

