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
% package org.allbinary.input.motion.button
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('TouchButtonFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'TouchButtonFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LIST'}, (fun(Target_N65761) -> (erlang:get({Target_N65761, '$class'})):getImmutableInstance(Target_N65761) end)('BasicArrayListUtil':getInstance())),
    erlang:put({This, list}, erlang:get({This, 'LIST'})),
    erlang:put({This, savedList}, erlang:get({This, 'LIST'})),
    erlang:put({This, saved}, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TouchButtonFactory', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

defaultList(This) ->
        erlang:put({This, list}, erlang:get({This, 'LIST'})),
        (erlang:get({This, '$class'})):toggle(This, false, erlang:get({This, 'LIST'})).

toggle(This, Save, List) when is_boolean(Save) ->
        case (List =/= (fun(Target_N66046) -> (erlang:get({Target_N66046, '$class'})):getImmutableInstance(Target_N66046) end)('BasicArrayListUtil':getInstance())) of
            true ->
            erlang:put({This, savedList}, List),
            case (not erlang:get({This, saved})) of
                true ->
                erlang:put({This, list}, erlang:get({This, savedList}));
                false -> ok
            end;
            false ->
            case Save of
                true ->
                case (not erlang:get({This, saved})) of
                    true ->
                    erlang:put({This, saved}, true),
                    erlang:put({This, savedList}, erlang:get({This, list})),
                    erlang:put({This, list}, erlang:get({This, 'LIST'}));
                    false ->
                    ok
                end;
                false ->
                erlang:put({This, list}, erlang:get({This, savedList})),
                erlang:put({This, saved}, false)
            end
        end.

% throws Exception
setList(This, List) ->
        case (List =:= undefined) of
            true ->
            erlang:error({'Exception', "Null List"});
            false -> ok
        end,
        erlang:put({This, list}, List).

getList(This) ->
        erlang:get({This, list}).

