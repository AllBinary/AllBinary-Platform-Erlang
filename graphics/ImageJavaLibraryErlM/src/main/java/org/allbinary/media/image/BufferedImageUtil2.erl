% Generated Code Do Not Modify
% package org.allbinary.media.image
% import java.awt.Graphics2D
% import java.awt.image.BufferedImage

-module('BufferedImageUtil2').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BufferedImageUtil2':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('BufferedImageUtil2', instance)).

createSpriteImage(This, BufferedImageArray) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65778', columns}, array:size(BufferedImageArray)),
        Max = erlang:get({local, ?MODULE, 'N65778', columns}),
        erlang:put({local, ?MODULE, 'N65778', rows}, 0),
        case (array:size(BufferedImageArray) < erlang:get({local, ?MODULE, 'N65778', columns})) of
            true ->
            erlang:put({local, ?MODULE, 'N65778', columns}, array:size(BufferedImageArray));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65778', rows}, ((array:size(BufferedImageArray) div erlang:get({local, ?MODULE, 'N65778', columns})))),
        case ((array:size(BufferedImageArray) rem erlang:get({local, ?MODULE, 'N65778', columns})) =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65778', rows}, erlang:get({local, ?MODULE, 'N65778', rows}) + 1);
            false -> ok
        end,
        BufferedImage = (fun(Target_N66091) -> (erlang:get({Target_N66091, '$class'})):create(Target_N66091, ((fun(Target_N66115) -> (erlang:get({Target_N66115, '$class'})):getWidth(Target_N66115, undefined) end)(array:get(0, BufferedImageArray)) * erlang:get({local, ?MODULE, 'N65778', columns})), ((fun(Target_N66158) -> (erlang:get({Target_N66158, '$class'})):getHeight(Target_N66158, undefined) end)(array:get(0, BufferedImageArray)) * erlang:get({local, ?MODULE, 'N65778', rows}))) end)(erlang:get({This, imageUtil})),
        G = (erlang:get({BufferedImage, '$class'})):createGraphics(BufferedImage),
        erlang:put({local, ?MODULE, 'N65778', columnIndex}, 0),
        erlang:put({local, ?MODULE, 'N65778', rowIndex}, 0),
        lists:foreach(fun(Index) ->
            case (((Index div Max) =/= 0) andalso ((Index rem Max) =:= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N65778', rowIndex}, erlang:get({local, ?MODULE, 'N65778', rowIndex}) + 1),
                erlang:put({local, ?MODULE, 'N65778', columnIndex}, 0);
                false -> ok
            end,
            (erlang:get({G, '$class'})):drawImage(G, array:get(Index, BufferedImageArray), ((fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):getWidth(Target_N66482, undefined) end)(array:get(Index, BufferedImageArray)) * erlang:get({local, ?MODULE, 'N65778', columnIndex})), ((fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):getHeight(Target_N66529, undefined) end)(array:get(Index, BufferedImageArray)) * erlang:get({local, ?MODULE, 'N65778', rowIndex})), (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):getWidth(Target_N66572, undefined) end)(array:get(Index, BufferedImageArray)), (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):getHeight(Target_N66606, undefined) end)(array:get(Index, BufferedImageArray)), undefined),
            erlang:put({local, ?MODULE, 'N65778', columnIndex}, erlang:get({local, ?MODULE, 'N65778', columnIndex}) + 1)
        end, lists:seq(0, array:size(BufferedImageArray) - 1)),
        (erlang:get({G, '$class'})):dispose(G),
        BufferedImage.

