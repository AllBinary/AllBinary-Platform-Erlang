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
% package org.allbinary.canvas

-module('GameStatisticsFactory').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseGameStatistics']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseGameStatistics', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameStatisticsFactory':new()),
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
    'BaseGameStatistics':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameStatisticsFactory', instance)).

add(This, String) when (is_list(String) orelse String =:= undefined) ->
        ok;
add(This, Argument1) ->
    'BaseGameStatistics':add(This, Argument1).

toString(This) ->
        erlang:error({'RuntimeException'}).

