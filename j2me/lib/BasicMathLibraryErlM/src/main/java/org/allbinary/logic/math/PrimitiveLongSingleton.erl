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
% package org.allbinary.logic.math
% import org.allbinary.logic.string.StringMaker

-module('PrimitiveLongSingleton').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PrimitiveLongSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'UNK'}, array:from_list([$U, $n, $k])),
    erlang:put({This, 'NUMBER_ARRAY'}, array:from_list([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])),
    erlang:put({This, 'NUMBER_CHAR_ARRAY'}, array:from_list([$0, $1, $2, $3, $4, $5, $6, $7, $8, $9])),
    erlang:put({This, 'NUMBER_CHAR_ARRAYS'}, array:from_list([array:from_list([$0]), array:from_list([$1]), array:from_list([$2]), array:from_list([$3]), array:from_list([$4]), array:from_list([$5]), array:from_list([$6]), array:from_list([$7]), array:from_list([$8]), array:from_list([$9])])),
    erlang:put({This, 'ZERO'}, array:from_list([array:get(0, erlang:get({This, 'NUMBER_CHAR_ARRAY'}))])),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('PrimitiveLongSingleton', instance)).

% throws Exception
getNumberFromChar(This, NumberAsChar) when is_integer(NumberAsChar) ->
        try
        Size = array:size(erlang:get({This, 'NUMBER_CHAR_ARRAY'})),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, 'NUMBER_CHAR_ARRAY'})) =:= NumberAsChar) of
                true ->
                throw({'$return', array:get(Index, erlang:get({This, 'NUMBER_ARRAY'}))});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):toString(Target_N66392) end)((fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):appendchar(Target_N66399, NumberAsChar) end)((fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):append(Target_N66406, "numberAsChar was not in array: ") end)('StringMaker':new())))})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

