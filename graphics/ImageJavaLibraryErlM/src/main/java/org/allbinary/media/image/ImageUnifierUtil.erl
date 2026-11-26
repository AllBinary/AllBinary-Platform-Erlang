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
% import java.awt.GraphicsEnvironment
% import java.awt.GraphicsDevice
% import java.awt.GraphicsConfiguration
% import java.awt.Graphics2D
% import java.awt.image.BufferedImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonLabels

-module('ImageUnifierUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageUnifierUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageUnifierUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getDefaultConfiguration(This) ->
        Ge = 'GraphicsEnvironment':getLocalGraphicsEnvironment(),
        Gd = (erlang:get({Ge, '$class'})):getDefaultScreenDevice(Ge),
        (erlang:get({Gd, '$class'})):getDefaultConfiguration(Gd).

getImage(This, BufferedImageArray, ImageUnifierProperties) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        NewBufferedImage = (fun(Target_N66110) -> (erlang:get({Target_N66110, '$class'})):create(Target_N66110, (erlang:get({ImageUnifierProperties, '$class'})):getWidth(ImageUnifierProperties), (erlang:get({ImageUnifierProperties, '$class'})):getHeight(ImageUnifierProperties)) end)(erlang:get({This, imageUtil})),
        CommonLabels = 'CommonLabels':getInstance(),
        (fun(Target_N66233) -> (erlang:get({Target_N66233, '$class'})):putF(Target_N66233, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Setting Image - ", erlang:get({CommonLabels, 'WIDTH_LABEL'})]), (erlang:get({NewBufferedImage, '$class'})):getWidth(NewBufferedImage)]), erlang:get({CommonLabels, 'HEIGHT_LABEL'})]), (erlang:get({NewBufferedImage, '$class'})):getHeight(NewBufferedImage)]), This, "getImage") end)(erlang:get({This, logUtil})),
        G = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        erlang:put({local, ?MODULE, 'N66091', columnIndex}, 0),
        erlang:put({local, ?MODULE, 'N66091', rowIndex}, 0),
        lists:foreach(fun(Index) ->
            X = ((fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):intValue(Target_N66471) end)((fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):getWidth(Target_N66478) end)((erlang:get({ImageUnifierProperties, '$class'})):getImageUnifierCell(ImageUnifierProperties))) * allbinary_java:first(erlang:get({local, ?MODULE, 'N66091', columnIndex}), erlang:put({local, ?MODULE, 'N66091', columnIndex}, erlang:get({local, ?MODULE, 'N66091', columnIndex}) + 1))),
            Y = ((fun(Target_N66544) -> (erlang:get({Target_N66544, '$class'})):intValue(Target_N66544) end)((fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):getHeight(Target_N66551) end)((erlang:get({ImageUnifierProperties, '$class'})):getImageUnifierCell(ImageUnifierProperties))) * erlang:get({local, ?MODULE, 'N66091', rowIndex})),
            (fun(Target_N66600) -> (erlang:get({Target_N66600, '$class'})):putF(Target_N66600, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Adding Image: ", Index]), " x: "]), X]), " y: "]), Y]), This, "getImage") end)(erlang:get({This, logUtil})),
            (erlang:get({G, '$class'})):drawImage(G, array:get(Index, BufferedImageArray), X, Y, (fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):intValue(Target_N66751) end)((fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):getWidth(Target_N66758) end)((erlang:get({ImageUnifierProperties, '$class'})):getImageUnifierCell(ImageUnifierProperties))), (fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):intValue(Target_N66783) end)((fun(Target_N66790) -> (erlang:get({Target_N66790, '$class'})):getHeight(Target_N66790) end)((erlang:get({ImageUnifierProperties, '$class'})):getImageUnifierCell(ImageUnifierProperties))), undefined),
            TotalColumnsMinusOne = (((fun(Target_N66839) -> (erlang:get({Target_N66839, '$class'})):intValue(Target_N66839) end)((erlang:get({ImageUnifierProperties, '$class'})):getColumns(ImageUnifierProperties)) - 1)),
            case (erlang:get({local, ?MODULE, 'N66091', columnIndex}) > TotalColumnsMinusOne) of
                true ->
                erlang:put({local, ?MODULE, 'N66091', rowIndex}, erlang:get({local, ?MODULE, 'N66091', rowIndex}) + 1),
                erlang:put({local, ?MODULE, 'N66091', columnIndex}, 0);
                false -> ok
            end
        end, lists:seq(0, array:size(BufferedImageArray) - 1)),
        (erlang:get({G, '$class'})):dispose(G),
        NewBufferedImage.

