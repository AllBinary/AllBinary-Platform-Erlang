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
% package org.allbinary.media.image
% import java.awt.Graphics2D
% import java.awt.geom.AffineTransform
% import java.awt.image.AffineTransformOp
% import java.awt.image.BufferedImage
% import org.allbinary.logic.communication.log.LogUtil

-module('MirrorImageUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MirrorImageUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('MirrorImageUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getImage(This, BufferedImage, Verticle, Horizontal) when is_boolean(Verticle), is_boolean(Horizontal) ->
        erlang:put({local, ?MODULE, 'N65935', bufferedImage}, BufferedImage),
        (fun(Target_N65946) -> (erlang:get({Target_N65946, '$class'})):putF(Target_N65946, "Starting", This, "getImage") end)(erlang:get({This, logUtil})),
        NewBufferedImage = (fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):create(Target_N65991, (fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):getWidth(Target_N66011, undefined) end)(erlang:get({local, ?MODULE, 'N65935', bufferedImage})), (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):getHeight(Target_N66033, undefined) end)(erlang:get({local, ?MODULE, 'N65935', bufferedImage}))) end)(erlang:get({This, imageUtil})),
        G = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        case Verticle of
            true ->
            erlang:put({local, ?MODULE, 'N65935', tx}, 'AffineTransform':getScaleInstance(1, (-1))),
            (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):translate(Target_N66194, 0, (-(fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):getHeight(Target_N66219, undefined) end)(erlang:get({local, ?MODULE, 'N65935', bufferedImage})))) end)(erlang:get({local, ?MODULE, 'N65935', tx})),
            erlang:put({local, ?MODULE, 'N65935', op}, 'AffineTransformOp':new(erlang:get({local, ?MODULE, 'N65935', tx}), erlang:get(allbinary_java:static_key('AffineTransformOp', 'TYPE_NEAREST_NEIGHBOR')))),
            erlang:put({local, ?MODULE, 'N65935', bufferedImage}, (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):filter(Target_N66326, erlang:get({local, ?MODULE, 'N65935', bufferedImage}), undefined) end)(erlang:get({local, ?MODULE, 'N65935', op})));
            false -> ok
        end,
        case Horizontal of
            true ->
            erlang:put({local, ?MODULE, 'N65935', tx}, 'AffineTransform':getScaleInstance((-1), 1)),
            (fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):translate(Target_N66439, (-(fun(Target_N66460) -> (erlang:get({Target_N66460, '$class'})):getWidth(Target_N66460, undefined) end)(erlang:get({local, ?MODULE, 'N65935', bufferedImage}))), 0) end)(erlang:get({local, ?MODULE, 'N65935', tx})),
            erlang:put({local, ?MODULE, 'N65935', op}, 'AffineTransformOp':new(erlang:get({local, ?MODULE, 'N65935', tx}), erlang:get(allbinary_java:static_key('AffineTransformOp', 'TYPE_NEAREST_NEIGHBOR')))),
            erlang:put({local, ?MODULE, 'N65935', bufferedImage}, (fun(Target_N66571) -> (erlang:get({Target_N66571, '$class'})):filter(Target_N66571, erlang:get({local, ?MODULE, 'N65935', bufferedImage}), undefined) end)(erlang:get({local, ?MODULE, 'N65935', op})));
            false -> ok
        end,
        (erlang:get({G, '$class'})):drawImage(G, erlang:get({local, ?MODULE, 'N65935', bufferedImage}), 0, 0, (fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):getWidth(Target_N66642, undefined) end)(erlang:get({local, ?MODULE, 'N65935', bufferedImage})), (fun(Target_N66664) -> (erlang:get({Target_N66664, '$class'})):getHeight(Target_N66664, undefined) end)(erlang:get({local, ?MODULE, 'N65935', bufferedImage})), undefined),
        (erlang:get({G, '$class'})):dispose(G),
        NewBufferedImage.

getImages(This, BufferedImage, Verticle, Horizontal) when is_boolean(Verticle), is_boolean(Horizontal) ->
        Width = (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage),
        Height = (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage),
        CellHeight = Height,
        CellWidth = Height,
        NumberOfFramesPerOrientation = (Width div CellWidth),
        erlang:put({local, ?MODULE, 'N66792', numberOfFrames}, NumberOfFramesPerOrientation),
        case Verticle of
            true ->
            erlang:put({local, ?MODULE, 'N66792', numberOfFrames}, (erlang:get({local, ?MODULE, 'N66792', numberOfFrames}) * 2));
            false -> ok
        end,
        case Horizontal of
            true ->
            erlang:put({local, ?MODULE, 'N66792', numberOfFrames}, (erlang:get({local, ?MODULE, 'N66792', numberOfFrames}) * 2));
            false -> ok
        end,
        (fun(Target_N67084) -> (erlang:get({Target_N67084, '$class'})):putF(Target_N67084, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["numberOfFramesPerOrientation: ", NumberOfFramesPerOrientation]), " numberOfFrames: "]), erlang:get({local, ?MODULE, 'N66792', numberOfFrames})]), This, "getImages") end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N66792', bufferedImageArray}, array:new(erlang:get({local, ?MODULE, 'N66792', numberOfFrames}), {default, undefined})),
        Y = 0,
        lists:foreach(fun(Index) ->
            X = (Index * CellWidth),
            erlang:put({local, ?MODULE, 'N66792', bufferedImageArray}, array:set(Index, (erlang:get({BufferedImage, '$class'})):getSubimage(BufferedImage, X, Y, CellWidth, CellHeight), erlang:get({local, ?MODULE, 'N66792', bufferedImageArray})))
        end, lists:seq(0, NumberOfFramesPerOrientation - 1)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66792', bufferedImageArray}, array:set((Index + NumberOfFramesPerOrientation), (erlang:get({This, '$class'})):getImage(This, array:get(Index, erlang:get({local, ?MODULE, 'N66792', bufferedImageArray})), Verticle, Horizontal), erlang:get({local, ?MODULE, 'N66792', bufferedImageArray})))
        end, lists:seq(0, NumberOfFramesPerOrientation - 1)),
        erlang:get({local, ?MODULE, 'N66792', bufferedImageArray}).

