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
% package org.allbinary.logic.math.permutations
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.logic.string.StringMaker

-module('OrderedIntArrayPermutationUtil').
-allbinary_package('org.allbinary.logic.math.permutations').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OrderedIntArrayPermutationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TOTAL_ITERATIONS_TABLE'}, "Total Iterations: "),
    erlang:put({This, 'FINISHED'}, "\nFINISHED"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OrderedIntArrayPermutationUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getNext(This, Data) when (is_tuple(Data) orelse Data =:= undefined) ->
        Length = array:size(Data),
        erlang:put({local, ?MODULE, 'N65855', i}, (Length - 1)),
        (fun Loop() -> case (array:get((erlang:get({local, ?MODULE, 'N65855', i}) - 1), Data) >= array:get(erlang:get({local, ?MODULE, 'N65855', i}), Data)) of true ->
            erlang:put({local, ?MODULE, 'N65855', i}, (erlang:get({local, ?MODULE, 'N65855', i}) - 1)),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N65855', j}, Length),
        (fun Loop() -> case (array:get((erlang:get({local, ?MODULE, 'N65855', j}) - 1), Data) =< array:get((erlang:get({local, ?MODULE, 'N65855', i}) - 1), Data)) of true ->
            erlang:put({local, ?MODULE, 'N65855', j}, (erlang:get({local, ?MODULE, 'N65855', j}) - 1)),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, '$class'})):swap(This, Data, (erlang:get({local, ?MODULE, 'N65855', i}) - 1), (erlang:get({local, ?MODULE, 'N65855', j}) - 1)),
        erlang:put({local, ?MODULE, 'N65855', i}, erlang:get({local, ?MODULE, 'N65855', i}) + 1),
        erlang:put({local, ?MODULE, 'N65855', j}, Length),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65855', i}) < erlang:get({local, ?MODULE, 'N65855', j})) of true ->
            (erlang:get({This, '$class'})):swap(This, Data, (erlang:get({local, ?MODULE, 'N65855', i}) - 1), (erlang:get({local, ?MODULE, 'N65855', j}) - 1)),
            erlang:put({local, ?MODULE, 'N65855', i}, erlang:get({local, ?MODULE, 'N65855', i}) + 1),
            erlang:put({local, ?MODULE, 'N65855', j}, erlang:get({local, ?MODULE, 'N65855', j}) - 1),
            Loop();
        false -> ok end end)().

swap(This, Data, A, B) when (is_tuple(Data) orelse Data =:= undefined), is_integer(A), is_integer(B) ->
        erlang:put({local, ?MODULE, 'N66446', data}, Data),
        try
        Temp = array:get(A, erlang:get({local, ?MODULE, 'N66446', data})),
        erlang:put({local, ?MODULE, 'N66446', data}, array:set(A, array:get(B, erlang:get({local, ?MODULE, 'N66446', data})), erlang:get({local, ?MODULE, 'N66446', data}))),
        erlang:put({local, ?MODULE, 'N66446', data}, array:set(B, Temp, erlang:get({local, ?MODULE, 'N66446', data})))
        after
            allbinary_java:publish_array_update(Data, erlang:get({local, ?MODULE, 'N66446', data})),
            ok end.

factorial(This, DataLength) when is_integer(DataLength) ->
        erlang:put({local, ?MODULE, 'N66647', temp}, 1),
        case (DataLength > 1) of
            true ->
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N66647', temp}, (erlang:get({local, ?MODULE, 'N66647', temp}) * I))
            end, lists:seq(1, DataLength));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66647', temp}).

generate(This, Data, Visitor) when (is_tuple(Data) orelse Data =:= undefined) ->
        Iterations = (erlang:get({This, '$class'})):factorial(This, array:size(Data)),
        io:format("~ts", [allbinary_java:to_string(erlang:get({This, 'TOTAL_ITERATIONS_TABLE'}))]),
        io:format("~ts~n", [allbinary_java:to_string(Iterations)]),
        lists:foreach(fun(Count) ->
            (erlang:get({This, '$class'})):getNext(This, Data),
            (erlang:get({Visitor, '$class'})):visit(Visitor, This)
        end, lists:seq(0, (Iterations - 1) - 1)),
        io:format("~ts~n", [allbinary_java:to_string(erlang:get({This, 'FINISHED'}))]).

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        TOTAL = 3,
        erlang:put({local, ?MODULE, 'N67229', data}, array:new(TOTAL, {default, 0})),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N67229', data}, array:set(I, I, erlang:get({local, ?MODULE, 'N67229', data})))
        end, lists:seq(0, TOTAL - 1)),
        PermutationVisitor = 'IntPermutationVisitor':new(erlang:get({local, ?MODULE, 'N67229', data})),
        ORIGINAL_DATA_LABEL = "Original Data: ",
        io:format("~ts", [allbinary_java:to_string(ORIGINAL_DATA_LABEL)]),
        (erlang:get({PermutationVisitor, '$class'})):print(PermutationVisitor, erlang:get({local, ?MODULE, 'N67229', data}), 'StringMaker':new()),
        (fun(Target_N67624) -> (erlang:get({Target_N67624, '$class'})):generate(Target_N67624, erlang:get({local, ?MODULE, 'N67229', data}), PermutationVisitor) end)('OrderedIntArrayPermutationUtil':getInstance()).

