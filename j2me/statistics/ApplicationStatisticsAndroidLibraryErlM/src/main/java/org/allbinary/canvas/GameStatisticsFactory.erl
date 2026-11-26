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
-allbinary_super(['AndroidGameStatistics']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AndroidGameStatistics', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'GameStatisticsFactory':new()),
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
    'AndroidGameStatistics':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameStatisticsFactory', 'SINGLETON')).

add(This, String) when (is_list(String) orelse String =:= undefined) ->
        case ((fun(Target_N65792) -> (erlang:get({Target_N65792, '$class'})):length(Target_N65792) end)(erlang:get({This, stringBuffer})) > 12000) of
            true ->
            (fun(Target_N65824) -> (erlang:get({Target_N65824, '$class'})):delete(Target_N65824, 0, (fun(Target_N65848) -> (erlang:get({Target_N65848, '$class'})):length(Target_N65848) end)(erlang:get({This, stringBuffer}))) end)(erlang:get({This, stringBuffer})),
            (fun(Target_N65873) -> (erlang:get({Target_N65873, '$class'})):append(Target_N65873, "Old Stats Cleared") end)(erlang:get({This, stringBuffer}));
            false -> ok
        end,
        (fun(Target_N65906) -> (erlang:get({Target_N65906, '$class'})):append(Target_N65906, String) end)(erlang:get({This, stringBuffer}));
add(This, Argument1) ->
    'AndroidGameStatistics':add(This, Argument1).

toString(This) ->
        (fun(Target_N66001) -> (erlang:get({Target_N66001, '$class'})):toString(Target_N66001) end)((fun(Target_N66008) -> (erlang:get({Target_N66008, '$class'})):append(Target_N66008, (fun(Target_N66051) -> (erlang:get({Target_N66051, '$class'})):toString(Target_N66051) end)(erlang:get({This, stringBuffer}))) end)((fun(Target_N66015) -> (erlang:get({Target_N66015, '$class'})):append(Target_N66015, 'AndroidGameStatistics':toString(This)) end)('StringMaker':new()))).

