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
% package org.allbinary.vector

-module('PointsUtil').
-allbinary_package('org.allbinary.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PointsUtil':new()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('PointsUtil', instance)).

adjustXY(This, Points, X, Y) when (is_tuple(Points) orelse Points =:= undefined), is_integer(X), is_integer(Y) ->
        Size = array:size(Points),
        erlang:put({local, ?MODULE, 'N65683', newPoints}, array:new(Size, {default, array:new(0, {default, array:new(0, {default, 0})})})),
        lists:foreach(fun(Index) ->
            Size2 = array:size(array:get(Index, Points)),
            erlang:put({local, ?MODULE, 'N65683', newPoints}, array:set(Index, array:new(Size2, {default, array:new(2, {default, 0})}), erlang:get({local, ?MODULE, 'N65683', newPoints}))),
            lists:foreach(fun(Index2) ->
                case (array:get(0, array:get(Index2, array:get(Index, Points))) =/= 1000) of
                    true ->
                    erlang:put({local, ?MODULE, 'N65683', newPoints}, array:set(Index, array:set(Index2, array:set(0, (array:get(0, array:get(Index2, array:get(Index, Points))) + X), array:get(Index2, array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints})))), array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints}))), erlang:get({local, ?MODULE, 'N65683', newPoints}))),
                    erlang:put({local, ?MODULE, 'N65683', newPoints}, array:set(Index, array:set(Index2, array:set(1, (array:get(1, array:get(Index2, array:get(Index, Points))) + Y), array:get(Index2, array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints})))), array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints}))), erlang:get({local, ?MODULE, 'N65683', newPoints})));
                    false ->
                    erlang:put({local, ?MODULE, 'N65683', newPoints}, array:set(Index, array:set(Index2, array:set(0, 1000, array:get(Index2, array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints})))), array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints}))), erlang:get({local, ?MODULE, 'N65683', newPoints}))),
                    erlang:put({local, ?MODULE, 'N65683', newPoints}, array:set(Index, array:set(Index2, array:set(1, 1000, array:get(Index2, array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints})))), array:get(Index, erlang:get({local, ?MODULE, 'N65683', newPoints}))), erlang:get({local, ?MODULE, 'N65683', newPoints})))
                end
            end, lists:seq(0, Size2 - 1))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N65683', newPoints}).

adjust(This, Points, Both) when (is_tuple(Points) orelse Points =:= undefined), is_integer(Both) ->
        (erlang:get({This, '$class'})):adjust(This, Points, Both, Both).

adjust(This, Points, X, Y) when (is_tuple(Points) orelse Points =:= undefined), is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N66720', newPoints}, array:new(array:size(Points), {default, array:new(2, {default, 0})})),
        lists:foreach(fun(Index2) ->
            case (array:get(0, array:get(Index2, Points)) =/= 1000) of
                true ->
                erlang:put({local, ?MODULE, 'N66720', newPoints}, array:set(Index2, array:set(0, (array:get(0, array:get(Index2, Points)) + X), array:get(Index2, erlang:get({local, ?MODULE, 'N66720', newPoints}))), erlang:get({local, ?MODULE, 'N66720', newPoints}))),
                erlang:put({local, ?MODULE, 'N66720', newPoints}, array:set(Index2, array:set(1, (array:get(1, array:get(Index2, Points)) + Y), array:get(Index2, erlang:get({local, ?MODULE, 'N66720', newPoints}))), erlang:get({local, ?MODULE, 'N66720', newPoints})));
                false ->
                erlang:put({local, ?MODULE, 'N66720', newPoints}, array:set(Index2, array:set(0, 1000, array:get(Index2, erlang:get({local, ?MODULE, 'N66720', newPoints}))), erlang:get({local, ?MODULE, 'N66720', newPoints}))),
                erlang:put({local, ?MODULE, 'N66720', newPoints}, array:set(Index2, array:set(1, 1000, array:get(Index2, erlang:get({local, ?MODULE, 'N66720', newPoints}))), erlang:get({local, ?MODULE, 'N66720', newPoints})))
            end
        end, lists:seq(0, array:size(Points) - 1)),
        erlang:get({local, ?MODULE, 'N66720', newPoints}).

