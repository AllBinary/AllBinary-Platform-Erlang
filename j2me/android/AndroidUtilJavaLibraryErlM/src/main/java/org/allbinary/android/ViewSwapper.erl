% Generated Code Do Not Modify
% package org.allbinary.android
% import android.app.Activity
% import android.view.View
% import android.view.ViewGroup

-module('ViewSwapper').
-allbinary_package('org.allbinary.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_VIEW_ARRAY'}, array:new(0, {default, undefined})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, rootViewId, 0),
    allbinary_java:init_field(This, activity, undefined),
    erlang:put({This, currentMainViewId}, (-1)),
    erlang:put({This, mainViewArray}, erlang:get(allbinary_java:static_key('ViewSwapper', 'NULL_VIEW_ARRAY'))),
    erlang:put({This, topViewArray}, erlang:get(allbinary_java:static_key('ViewSwapper', 'NULL_VIEW_ARRAY'))),
    ok.


new(Activity, RootViewId) when is_integer(RootViewId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Activity, RootViewId),
    This.

'$init'(This, Activity, RootViewId) when is_integer(RootViewId) ->
    init_fields(This),
        erlang:put({This, activity}, Activity),
        erlang:put({This, rootViewId}, RootViewId).

setMainViews(This, ViewArray) when (is_tuple(ViewArray) orelse ViewArray =:= undefined) ->
        erlang:put({This, mainViewArray}, ViewArray).

setTopViewArray(This, TopViewArray) when (is_tuple(TopViewArray) orelse TopViewArray =:= undefined) ->
        erlang:put({This, topViewArray}, TopViewArray).

setMainView(This, Id) when is_integer(Id) ->
        ViewGroup = (fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):findViewById(Target_N66201, erlang:get({This, rootViewId})) end)(erlang:get({This, activity})),
        case (Id =/= erlang:get({This, currentMainViewId})) of
            true ->
            lists:foreach(fun(Index) ->
                (erlang:get({ViewGroup, '$class'})):removeView(ViewGroup, array:get(Index, erlang:get({This, topViewArray})))
            end, lists:seq(0, array:size(erlang:get({This, topViewArray})) - 1)),
            lists:foreach(fun(Index) ->
                case (Id =/= (fun(Target_N66449) -> (erlang:get({Target_N66449, '$class'})):getId(Target_N66449) end)(array:get(Index, erlang:get({This, mainViewArray})))) of
                    true ->
                    (erlang:get({ViewGroup, '$class'})):removeView(ViewGroup, array:get(Index, erlang:get({This, mainViewArray})));
                    false -> ok
                end
            end, lists:seq(0, array:size(erlang:get({This, mainViewArray})) - 1)),
            lists:foreach(fun(Index) ->
                case (Id =:= (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):getId(Target_N66635) end)(array:get(Index, erlang:get({This, mainViewArray})))) of
                    true ->
                    (erlang:get({ViewGroup, '$class'})):addView(ViewGroup, array:get(Index, erlang:get({This, mainViewArray}))),
                    erlang:put({This, currentMainViewId}, Id);
                    false -> ok
                end
            end, lists:seq(0, array:size(erlang:get({This, mainViewArray})) - 1)),
            lists:foreach(fun(Index) ->
                (erlang:get({ViewGroup, '$class'})):addView(ViewGroup, array:get(Index, erlang:get({This, topViewArray})))
            end, lists:seq(0, array:size(erlang:get({This, topViewArray})) - 1));
            false -> ok
        end.

