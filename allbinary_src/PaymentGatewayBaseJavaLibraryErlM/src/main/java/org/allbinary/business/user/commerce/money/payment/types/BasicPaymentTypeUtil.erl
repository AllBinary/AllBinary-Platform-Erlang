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
% package org.allbinary.business.user.commerce.money.payment.types
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil

-module('BasicPaymentTypeUtil').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicPaymentTypeUtil':new()),
        ok,
    ok.

init_fields(This) ->
    erlang:put({This, paymentTypeVector}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicPaymentTypeUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

add(This, PaymentType) ->
        (fun(Target_N65869) -> (erlang:get({Target_N65869, '$class'})):add(Target_N65869, PaymentType) end)(erlang:get({This, paymentTypeVector})).

% throws Exception
get(This, PaymentTypeString) when (is_list(PaymentTypeString) orelse PaymentTypeString =:= undefined) ->
        try
        Size = (fun(Target_N65956) -> (erlang:get({Target_N65956, '$class'})):size(Target_N65956) end)(erlang:get({This, paymentTypeVector})),
        lists:foreach(fun(I) ->
            PaymentType = (fun(Target_N66009) -> (erlang:get({Target_N66009, '$class'})):get(Target_N66009, I) end)(erlang:get({This, paymentTypeVector})),
            case ((fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):compareTo(Target_N66071, PaymentTypeString) end)((erlang:get({PaymentType, '$class'})):getName(PaymentType)) =:= 0) of
                true ->
                throw({'$return', PaymentType});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', allbinary_java:string_concat(["Unknown PaymentType: ", PaymentTypeString])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isContain(This, PaymentType) ->
        (fun(Target_N66297) -> (erlang:get({Target_N66297, '$class'})):contains(Target_N66297, PaymentType) end)(erlang:get({This, paymentTypeVector})).

difference(This, A_PaymentTypeVector) ->
        Diff = 'BasicArrayListD':new(),
        Size = (fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):size(Target_N66424) end)(erlang:get({This, paymentTypeVector})),
        lists:foreach(fun(I) ->
            PaymentType = (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):get(Target_N66477, I) end)(erlang:get({This, paymentTypeVector})),
            case (not (erlang:get({A_PaymentTypeVector, '$class'})):contains(A_PaymentTypeVector, PaymentType)) of
                true ->
                (erlang:get({Diff, '$class'})):add(Diff, PaymentType);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Diff.

