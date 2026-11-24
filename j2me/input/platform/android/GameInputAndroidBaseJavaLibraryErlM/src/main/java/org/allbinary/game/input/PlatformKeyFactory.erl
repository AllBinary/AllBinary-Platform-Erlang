% Generated Code Do Not Modify
% package org.allbinary.game.input
% import org.allbinary.logic.NullUtil

-module('PlatformKeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    put({This, androidKeyFactory}, 'ActivityFractureControllerUtilFactory':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        case (get(allbinary_java:static_key('PlatformKeyFactory', instance)) =:= get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            put(allbinary_java:static_key('PlatformKeyFactory', instance), 'PlatformKeyFactory':new());
            false -> ok
        end,
        get(allbinary_java:static_key('PlatformKeyFactory', instance)).

getString(This, KeyCode) when is_integer(KeyCode) ->
        'AndroidGameKey':getString(KeyCode).

isSubmission(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isSubmission(get({This, androidKeyFactory}), Input).

isDelete(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isDelete(get({This, androidKeyFactory}), Input).

isBackSpace(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isBackSpace(get({This, androidKeyFactory}), Input).

isLeft(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isLeft(get({This, androidKeyFactory}), Input).

isRight(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isRight(get({This, androidKeyFactory}), Input).

isUp(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isUp(get({This, androidKeyFactory}), Input).

isDown(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isDown(get({This, androidKeyFactory}), Input).

isEnter(This, Input) ->
        (get({get({This, androidKeyFactory}), '$class'})):isEnter(get({This, androidKeyFactory}), Input).

