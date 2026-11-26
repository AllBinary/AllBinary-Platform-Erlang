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
% import java.awt.Image
% import java.awt.image.BufferedImage

-module('ImageJ2SERotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageJ2SERotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    erlang:put({This, imageJ2SEUtil}, 'ImageJ2SEUtil':getInstance()),
    erlang:put({This, 'TWO_PIE'}, (2 * erlang:get(allbinary_java:static_key('Math', 'PI')))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageJ2SERotationUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getRotatedImage(This, BufferedImage, TotalAngle) when is_integer(TotalAngle) ->
        (erlang:get({This, '$class'})):getRotatedImageRadians(This, BufferedImage, ((erlang:get({This, 'TWO_PIE'}) * float(TotalAngle)) / 360.0)).

getRotatedImageRadians(This, BufferedImage, Radians) when is_number(Radians) ->
        NewBufferedImage = (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):create(Target_N66033, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage, undefined), (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage, undefined)) end)(erlang:get({This, imageUtil})),
        (erlang:get({This, '$class'})):drawRotatedImageRadians(This, BufferedImage, NewBufferedImage, (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage), Radians).

drawRotatedImageRadians(This, BufferedImage, NewBufferedImage, G, Radians) when is_number(Radians) ->
        (erlang:get({G, '$class'})):rotate(G, Radians, allbinary_java:divide((erlang:get({NewBufferedImage, '$class'})):getWidth(NewBufferedImage, undefined), 2), allbinary_java:divide((erlang:get({NewBufferedImage, '$class'})):getHeight(NewBufferedImage, undefined), 2)),
        (erlang:get({G, '$class'})):drawImage(G, BufferedImage, 0, 0, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage, undefined), (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage, undefined), undefined),
        (erlang:get({G, '$class'})):dispose(G),
        NewBufferedImage.

rotateImage(This, BufferedImage, NewBufferedImage, TotalAngle) when is_integer(TotalAngle) ->
        G = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        (erlang:get({G, '$class'})):setBackground(G, erlang:get({erlang:get({This, imageJ2SEUtil}), 'TRANSPARENT_COLOR'})),
        (erlang:get({G, '$class'})):clearRect(G, 0, 0, (erlang:get({NewBufferedImage, '$class'})):getWidth(NewBufferedImage), (erlang:get({NewBufferedImage, '$class'})):getHeight(NewBufferedImage)),
        (erlang:get({This, '$class'})):drawRotatedImageRadians(This, BufferedImage, NewBufferedImage, G, ((erlang:get({This, 'TWO_PIE'}) * float(TotalAngle)) / 360.0)).

createRotatedImage(This, BufferedImage, NewBufferedImage, TotalAngle) when is_integer(TotalAngle) ->
        G = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        (erlang:get({This, '$class'})):drawRotatedImageRadians(This, BufferedImage, NewBufferedImage, G, ((erlang:get({This, 'TWO_PIE'}) * float(TotalAngle)) / 360.0)).

getRotatedImages(This, BufferedImage, NumberOfFrames, TotalAngle) when is_integer(NumberOfFrames), is_integer(TotalAngle) ->
        erlang:put({local, ?MODULE, 'N67192', bufferedImageArray}, array:new(NumberOfFrames, {default, undefined})),
        Arc = (((erlang:get({This, 'TWO_PIE'})) * float(TotalAngle)) / 360.0),
        Size = array:size(erlang:get({local, ?MODULE, 'N67192', bufferedImageArray})),
        lists:foreach(fun(Index) ->
            Radians = (((Arc / float(Size))) * float(Index)),
            erlang:put({local, ?MODULE, 'N67192', bufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):getRotatedImageRadians(This, BufferedImage, Radians), erlang:get({local, ?MODULE, 'N67192', bufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67192', bufferedImageArray}).

createSpriteImage(This, BufferedImageArray) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67686', columns}, 9),
        erlang:put({local, ?MODULE, 'N67686', rows}, 0),
        Size = array:size(BufferedImageArray),
        case (Size < erlang:get({local, ?MODULE, 'N67686', columns})) of
            true ->
            erlang:put({local, ?MODULE, 'N67686', columns}, Size);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67686', rows}, ((Size div erlang:get({local, ?MODULE, 'N67686', columns})))),
        case ((Size rem erlang:get({local, ?MODULE, 'N67686', columns})) =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67686', rows}, erlang:get({local, ?MODULE, 'N67686', rows}) + 1);
            false -> ok
        end,
        FirstBufferedImage = array:get(0, BufferedImageArray),
        BufferedImage = (fun(Target_N68023) -> (erlang:get({Target_N68023, '$class'})):create(Target_N68023, ((erlang:get({FirstBufferedImage, '$class'})):getWidth(FirstBufferedImage, undefined) * erlang:get({local, ?MODULE, 'N67686', columns})), ((erlang:get({FirstBufferedImage, '$class'})):getHeight(FirstBufferedImage, undefined) * erlang:get({local, ?MODULE, 'N67686', rows}))) end)(erlang:get({This, imageUtil})),
        G = (erlang:get({BufferedImage, '$class'})):createGraphics(BufferedImage),
        erlang:put({local, ?MODULE, 'N67686', columnIndex}, 0),
        erlang:put({local, ?MODULE, 'N67686', rowIndex}, 0),
        erlang:put({local, ?MODULE, 'N67686', nextBufferedImage}, undefined),
        lists:foreach(fun(Index) ->
            case (((Index div 9) =/= 0) andalso ((Index rem 9) =:= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N67686', rowIndex}, erlang:get({local, ?MODULE, 'N67686', rowIndex}) + 1),
                erlang:put({local, ?MODULE, 'N67686', columnIndex}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67686', nextBufferedImage}, array:get(Index, BufferedImageArray)),
            (erlang:get({G, '$class'})):drawImage(G, erlang:get({local, ?MODULE, 'N67686', nextBufferedImage}), ((fun(Target_N68449) -> (erlang:get({Target_N68449, '$class'})):getWidth(Target_N68449, undefined) end)(erlang:get({local, ?MODULE, 'N67686', nextBufferedImage})) * erlang:get({local, ?MODULE, 'N67686', columnIndex})), ((fun(Target_N68484) -> (erlang:get({Target_N68484, '$class'})):getHeight(Target_N68484, undefined) end)(erlang:get({local, ?MODULE, 'N67686', nextBufferedImage})) * erlang:get({local, ?MODULE, 'N67686', rowIndex})), (fun(Target_N68515) -> (erlang:get({Target_N68515, '$class'})):getWidth(Target_N68515, undefined) end)(erlang:get({local, ?MODULE, 'N67686', nextBufferedImage})), (fun(Target_N68537) -> (erlang:get({Target_N68537, '$class'})):getHeight(Target_N68537, undefined) end)(erlang:get({local, ?MODULE, 'N67686', nextBufferedImage})), undefined),
            erlang:put({local, ?MODULE, 'N67686', columnIndex}, erlang:get({local, ?MODULE, 'N67686', columnIndex}) + 1)
        end, lists:seq(0, Size - 1)),
        (erlang:get({G, '$class'})):dispose(G),
        BufferedImage.

