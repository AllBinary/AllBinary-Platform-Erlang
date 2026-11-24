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
    put({?MODULE, instance}, 'GameStatisticsFactory':new()),
    ok.

init_fields(This) ->
    put({This, stringBuffer}, 'StringMaker':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseGameStatistics':'$init'(This),
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('GameStatisticsFactory', instance)).

add(This, String) when (is_list(String) orelse String =:= undefined) ->
        case ((get({get({This, stringBuffer}), '$class'})):length(get({This, stringBuffer})) > 12000) of
            true ->
            (get({get({This, stringBuffer}), '$class'})):delete(get({This, stringBuffer}), 0, (get({get({This, stringBuffer}), '$class'})):length(get({This, stringBuffer}))),
            (get({get({This, stringBuffer}), '$class'})):append(get({This, stringBuffer}), "Old Stats Cleared");
            false -> ok
        end,
        (get({get({This, stringBuffer}), '$class'})):append(get({This, stringBuffer}), String);
add(This, Argument1) ->
    'BaseGameStatistics':add(This, Argument1).

toString(This) ->
        (fun(Target_N65997) -> (get({Target_N65997, '$class'})):toString(Target_N65997) end)((fun(Target_N66004) -> (get({Target_N66004, '$class'})):append(Target_N66004, (get({get({This, stringBuffer}), '$class'})):toString(get({This, stringBuffer}))) end)((fun(Target_N66011) -> (get({Target_N66011, '$class'})):append(Target_N66011, 'BaseGameStatistics':toString(This)) end)('StringMaker':new()))).

