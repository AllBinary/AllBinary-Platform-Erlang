% Generated Code Do Not Modify
% package org.allbinary.game.input
% import org.allbinary.logic.string.StringUtil

-module('AndroidGameKey').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Input']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Input', Function, Arguments).

init_fields(This) ->
    ok.


new(KeyCode, Name) when is_integer(KeyCode), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, KeyCode, Name),
    This.

'$init'(This, KeyCode, Name) when is_integer(KeyCode), (is_list(Name) orelse Name =:= undefined) ->
        'Input':'$init'(This, KeyCode, Name),
        init_fields(This),
        InputFactory = 'InputFactory':getInstance(),
        erlang:put({InputFactory, inputIntegerArray}, array:set((erlang:get({This, '$class'})):getId(This), This, erlang:get({InputFactory, inputIntegerArray}))).

toString(This) ->
        allbinary_java:string_concat(["AndroidGameKey: ", 'Input':toString(This)]).

getString(KeyCode) when is_integer(KeyCode) ->
        try
        Input = (fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):getInstanceById(Target_N65858, KeyCode) end)('InputFactory':getInstance()),
        case (Input =/= undefined) of
            true ->
            throw({'$return', (erlang:get({Input, '$class'})):getName(Input)});
            false ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getString(Argument1) ->
    'Input':getString(Argument1).

