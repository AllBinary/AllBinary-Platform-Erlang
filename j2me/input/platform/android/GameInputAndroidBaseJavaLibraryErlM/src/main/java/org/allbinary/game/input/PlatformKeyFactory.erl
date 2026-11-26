% Generated Code Do Not Modify
% package org.allbinary.game.input
% import org.allbinary.logic.NullUtil

-module('PlatformKeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, androidKeyFactory}, 'ActivityFractureControllerUtilFactory':getInstance()),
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
        case (erlang:get(allbinary_java:static_key('PlatformKeyFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('PlatformKeyFactory', instance), 'PlatformKeyFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('PlatformKeyFactory', instance)).

getString(This, KeyCode) when is_integer(KeyCode) ->
        'AndroidGameKey':getString(KeyCode).

isSubmission(This, Input) ->
        (fun(Target_N65963) -> (erlang:get({Target_N65963, '$class'})):isSubmission(Target_N65963, Input) end)(erlang:get({This, androidKeyFactory})).

isDelete(This, Input) ->
        (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):isDelete(Target_N66043, Input) end)(erlang:get({This, androidKeyFactory})).

isBackSpace(This, Input) ->
        (fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):isBackSpace(Target_N66123, Input) end)(erlang:get({This, androidKeyFactory})).

isLeft(This, Input) ->
        (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):isLeft(Target_N66203, Input) end)(erlang:get({This, androidKeyFactory})).

isRight(This, Input) ->
        (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):isRight(Target_N66283, Input) end)(erlang:get({This, androidKeyFactory})).

isUp(This, Input) ->
        (fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):isUp(Target_N66363, Input) end)(erlang:get({This, androidKeyFactory})).

isDown(This, Input) ->
        (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):isDown(Target_N66443, Input) end)(erlang:get({This, androidKeyFactory})).

isEnter(This, Input) ->
        (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):isEnter(Target_N66523, Input) end)(erlang:get({This, androidKeyFactory})).

