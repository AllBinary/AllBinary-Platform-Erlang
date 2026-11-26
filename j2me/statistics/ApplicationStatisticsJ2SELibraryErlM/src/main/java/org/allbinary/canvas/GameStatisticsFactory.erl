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
% import org.allbinary.logic.string.StringMaker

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
    erlang:put({This, stringBuffer}, 'StringMaker':new()),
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
        case ((fun(Target_N65788) -> (erlang:get({Target_N65788, '$class'})):length(Target_N65788) end)(erlang:get({This, stringBuffer})) > 12000) of
            true ->
            (fun(Target_N65820) -> (erlang:get({Target_N65820, '$class'})):delete(Target_N65820, 0, (fun(Target_N65844) -> (erlang:get({Target_N65844, '$class'})):length(Target_N65844) end)(erlang:get({This, stringBuffer}))) end)(erlang:get({This, stringBuffer})),
            (fun(Target_N65869) -> (erlang:get({Target_N65869, '$class'})):append(Target_N65869, "Old Stats Cleared") end)(erlang:get({This, stringBuffer}));
            false -> ok
        end,
        (fun(Target_N65902) -> (erlang:get({Target_N65902, '$class'})):append(Target_N65902, String) end)(erlang:get({This, stringBuffer}));
add(This, Argument1) ->
    'BaseGameStatistics':add(This, Argument1).

toString(This) ->
        (fun(Target_N65997) -> (erlang:get({Target_N65997, '$class'})):toString(Target_N65997) end)((fun(Target_N66004) -> (erlang:get({Target_N66004, '$class'})):append(Target_N66004, (fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):toString(Target_N66047) end)(erlang:get({This, stringBuffer}))) end)((fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):append(Target_N66011, 'BaseGameStatistics':toString(This)) end)('StringMaker':new()))).

