% Generated Code Do Not Modify
% package org.allbinary.media.image
% import java.awt.Graphics2D
% import java.awt.image.BufferedImage

-module('BufferedImageUtil2').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'BufferedImageUtil2':new()),
    ok.

init_fields(This) ->
    put({This, imageUtil}, 'ImageUtil':getInstance()),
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
        get(allbinary_java:static_key('BufferedImageUtil2', instance)).

createSpriteImage(This, BufferedImageArray) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        put({local, columns}, array:size(BufferedImageArray)),
        Max = get({local, columns}),
        put({local, rows}, 0),
        case (array:size(BufferedImageArray) < get({local, columns})) of
            true ->
            put({local, columns}, array:size(BufferedImageArray));
            false -> ok
        end,
        put({local, rows}, ((array:size(BufferedImageArray) div get({local, columns})))),
        case ((array:size(BufferedImageArray) rem get({local, columns})) =/= 0) of
            true ->
            put({local, rows}, get({local, rows}) + 1);
            false -> ok
        end,
        BufferedImage = (get({get({This, imageUtil}), '$class'})):create(get({This, imageUtil}), ((fun(Target_N66115) -> (get({Target_N66115, '$class'})):getWidth(Target_N66115, undefined) end)(array:get(0, BufferedImageArray)) * get({local, columns})), ((fun(Target_N66158) -> (get({Target_N66158, '$class'})):getHeight(Target_N66158, undefined) end)(array:get(0, BufferedImageArray)) * get({local, rows}))),
        G = (get({BufferedImage, '$class'})):createGraphics(BufferedImage),
        put({local, columnIndex}, 0),
        put({local, rowIndex}, 0),
        lists:foreach(fun(Index) ->
            case (((Index div Max) =/= 0) andalso ((Index rem Max) =:= 0)) of
                true ->
                put({local, rowIndex}, get({local, rowIndex}) + 1),
                put({local, columnIndex}, 0);
                false -> ok
            end,
            (get({G, '$class'})):drawImage(G, array:get(Index, BufferedImageArray), ((fun(Target_N66482) -> (get({Target_N66482, '$class'})):getWidth(Target_N66482, undefined) end)(array:get(Index, BufferedImageArray)) * get({local, columnIndex})), ((fun(Target_N66529) -> (get({Target_N66529, '$class'})):getHeight(Target_N66529, undefined) end)(array:get(Index, BufferedImageArray)) * get({local, rowIndex})), (fun(Target_N66572) -> (get({Target_N66572, '$class'})):getWidth(Target_N66572, undefined) end)(array:get(Index, BufferedImageArray)), (fun(Target_N66606) -> (get({Target_N66606, '$class'})):getHeight(Target_N66606, undefined) end)(array:get(Index, BufferedImageArray)), undefined),
            put({local, columnIndex}, get({local, columnIndex}) + 1)
        end, lists:seq(0, array:size(BufferedImageArray) - 1)),
        (get({G, '$class'})):dispose(G),
        BufferedImage.

