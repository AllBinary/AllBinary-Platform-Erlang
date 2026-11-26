% Generated Code Do Not Modify
% package org.allbinary.configuration
% import org.allbinary.game.configuration.feature.Feature
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('ApplicationConfiguration').
-allbinary_package('org.allbinary.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, fullscreen}, true),
    erlang:put({This, showTitleBar}, false),
    erlang:put({This, progressBarView}, false),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('ApplicationConfiguration', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('ApplicationConfiguration', instance), 'ApplicationConfiguration':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('ApplicationConfiguration', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            (erlang:get({This, '$class'})):read(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):put(Target_N66255, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
read(This) ->
        (erlang:get({This, '$class'})):setFullscreen(This, true),
        (erlang:get({This, '$class'})):setProgressBarView(This, false),
        (erlang:get({This, '$class'})):setShowTitleBar(This, false),
        (fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):putF(Target_N66450, allbinary_java:string_concat(["Read Configuration: ", (erlang:get({This, '$class'})):toString(This)]), This, "read") end)(erlang:get({This, logUtil})).

% throws Exception
write(This) ->
        ok.

% throws Exception
update(This, GameFeature) ->
        case (GameFeature =:= erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})) of
            true ->
            Features = 'Features':getInstance(),
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case (not (erlang:get({This, '$class'})):isFullscreen(This)) of
                    true ->
                    (erlang:get({This, '$class'})):setFullscreen(This, true),
                    (erlang:get({This, '$class'})):write(This);
                    false -> ok
                end;
                false ->
                case (erlang:get({This, '$class'})):isFullscreen(This) of
                    true ->
                    (erlang:get({This, '$class'})):setFullscreen(This, false),
                    (erlang:get({This, '$class'})):write(This);
                    false -> ok
                end
            end;
            false -> ok
        end.

setFullscreen(This, Fullscreen) when is_boolean(Fullscreen) ->
        erlang:put({This, fullscreen}, Fullscreen).

isFullscreen(This) ->
        erlang:get({This, fullscreen}).

setShowTitleBar(This, ShowTitleBar) when is_boolean(ShowTitleBar) ->
        erlang:put({This, showTitleBar}, ShowTitleBar).

isShowTitleBar(This) ->
        erlang:get({This, showTitleBar}).

setProgressBarView(This, ProgressBarView) when is_boolean(ProgressBarView) ->
        erlang:put({This, progressBarView}, ProgressBarView).

isProgressBarView(This) ->
        erlang:get({This, progressBarView}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "isFullscreen: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isFullscreen(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isProgressBarView: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isProgressBarView(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isShowTitleBar: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isShowTitleBar(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

