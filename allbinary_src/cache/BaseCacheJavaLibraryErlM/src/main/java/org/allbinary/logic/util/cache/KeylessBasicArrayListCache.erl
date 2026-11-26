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
% package org.allbinary.logic.util.cache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('KeylessBasicArrayListCache').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedBasicArrayListCache']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedBasicArrayListCache', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'IndexedBasicArrayListCache':'$init'(This),
    init_fields(This),
        ok.

get(This) ->
        try
        try
            case (erlang:get({This, index}) >= (fun(Target_N65874) -> (erlang:get({Target_N65874, '$class'})):size(Target_N65874) end)(erlang:get({This, list}))) of
                true ->
                (erlang:get({This, '$class'})):addDefault(This);
                false -> ok
            end,
            List = (erlang:get({This, '$class'})):getAt(This, allbinary_java:first(erlang:get({This, index}), erlang:put({This, index}, erlang:get({This, index}) + 1))),
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66020) -> (erlang:get({Target_N66020, '$class'})):put(Target_N66020, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N66095) -> (erlang:get({Target_N66095, '$class'})):getImmutableInstance(Target_N66095) end)(erlang:get({This, basicArrayListUtil}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        'IndexedBasicArrayListCache':clear(This),
        erlang:put({local, ?MODULE, 'N66159', basicArrayList}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66159', basicArrayList}, (array:get(Index, erlang:get({erlang:get({This, list}), objectArray})))),
            (fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):clear(Target_N66284) end)(erlang:get({local, ?MODULE, 'N66159', basicArrayList}))
        end, lists:seq(((fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):size(Target_N66334) end)(erlang:get({This, list})) - 1), 0, -1)).

log(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "S: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N66516) -> (erlang:get({Target_N66516, '$class'})):size(Target_N66516) end)(erlang:get({This, list}))),
        S_LABEL = " s: ",
        erlang:put({local, ?MODULE, 'N66415', basicArrayList}, undefined),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, S_LABEL),
            erlang:put({local, ?MODULE, 'N66415', basicArrayList}, (array:get(Index, erlang:get({erlang:get({This, list}), objectArray})))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):size(Target_N66726) end)(erlang:get({local, ?MODULE, 'N66415', basicArrayList})))
        end, lists:seq(((fun(Target_N66778) -> (erlang:get({Target_N66778, '$class'})):size(Target_N66778) end)(erlang:get({This, list})) - 1), 0, -1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

