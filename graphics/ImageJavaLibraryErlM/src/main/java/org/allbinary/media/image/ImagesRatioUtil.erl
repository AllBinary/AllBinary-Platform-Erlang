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
% import java.awt.Point
% import java.awt.Graphics2D
% import java.awt.image.BufferedImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonLabels

-module('ImagesRatioUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImagesRatioUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImagesRatioUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isEqual(This, BufferedImageArray, TotalImages) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(TotalImages) ->
        try
        erlang:put({local, ?MODULE, 'N65925', 'end'}, TotalImages),
        case (array:size(BufferedImageArray) < TotalImages) of
            true ->
            erlang:put({local, ?MODULE, 'N65925', 'end'}, array:size(BufferedImageArray));
            false -> ok
        end,
        Ratio = ((float((fun(Target_N66058) -> (erlang:get({Target_N66058, '$class'})):getWidth(Target_N66058) end)(array:get(0, BufferedImageArray))) / (fun(Target_N66087) -> (erlang:get({Target_N66087, '$class'})):getHeight(Target_N66087) end)(array:get(0, BufferedImageArray)))),
        lists:foreach(fun(Index) ->
            case (Ratio /= ((float((fun(Target_N66158) -> (erlang:get({Target_N66158, '$class'})):getWidth(Target_N66158) end)(array:get(Index, BufferedImageArray))) / (fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):getHeight(Target_N66191) end)(array:get(Index, BufferedImageArray))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq(1, erlang:get({local, ?MODULE, 'N65925', 'end'}) - 1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAverage(This, BufferedImageArray, TotalImages) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(TotalImages) ->
        erlang:put({local, ?MODULE, 'N66382', ratio}, 0.0),
        erlang:put({local, ?MODULE, 'N66382', 'end'}, TotalImages),
        case (array:size(BufferedImageArray) < TotalImages) of
            true ->
            erlang:put({local, ?MODULE, 'N66382', 'end'}, array:size(BufferedImageArray));
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66382', ratio}, (erlang:get({local, ?MODULE, 'N66382', ratio}) + ((float((fun(Target_N66547) -> (erlang:get({Target_N66547, '$class'})):getWidth(Target_N66547) end)(array:get(Index, BufferedImageArray))) / (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):getHeight(Target_N66580) end)(array:get(Index, BufferedImageArray))))))
        end, lists:seq(0, erlang:get({local, ?MODULE, 'N66382', 'end'}) - 1)),
        ((erlang:get({local, ?MODULE, 'N66382', ratio}) / float(erlang:get({local, ?MODULE, 'N66382', 'end'})))).

% throws Exception
fudge(This, BufferedImage, Ratio) when is_number(Ratio) ->
        ImageRatio = ((float((erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage)) / (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage))),
        Point = 'Point':new(),
        erlang:put({local, ?MODULE, 'N66785', newHeight}, (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)),
        erlang:put({local, ?MODULE, 'N66785', newWidth}, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage)),
        case (Ratio > ImageRatio) of
            true ->
            erlang:put({local, ?MODULE, 'N66785', newWidth}, trunc(((float((erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)) * Ratio)))),
            erlang:put({Point, x}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N66785', newWidth}) - (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage))), 2));
            false ->
            erlang:put({local, ?MODULE, 'N66785', newHeight}, trunc(((float((erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage)) / Ratio)))),
            erlang:put({Point, y}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N66785', newHeight}) - (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage))), 2))
        end,
        CommonLabels = 'CommonLabels':getInstance(),
        (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):putF(Target_N67352, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({CommonLabels, 'WIDTH_LABEL'}) + (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage)), " newWidth: "]), erlang:get({local, ?MODULE, 'N66785', newWidth})]), erlang:get({CommonLabels, 'HEIGHT_LABEL'})]), (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)]), " newHeight: "]), erlang:get({local, ?MODULE, 'N66785', newHeight})]), " needed ratio: "]), ((float(erlang:get({local, ?MODULE, 'N66785', newWidth})) / float(erlang:get({local, ?MODULE, 'N66785', newHeight}))))]), This, "fudge") end)(erlang:get({This, logUtil})),
        NewBufferedImage = (fun(Target_N67563) -> (erlang:get({Target_N67563, '$class'})):create(Target_N67563, erlang:get({local, ?MODULE, 'N66785', newWidth}), erlang:get({local, ?MODULE, 'N66785', newHeight})) end)(erlang:get({This, imageUtil})),
        G = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        case (erlang:get({Point, x}) > 0) of
            true ->
            FirstColumnBufferedImage = (erlang:get({BufferedImage, '$class'})):getSubimage(BufferedImage, 0, 0, 1, (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)),
            LastColumnBufferedImage = (erlang:get({BufferedImage, '$class'})):getSubimage(BufferedImage, ((erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage) - 1), 0, 1, (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)),
            (fun(Target_N67869) -> (erlang:get({Target_N67869, '$class'})):putF(Target_N67869, "Draw some columns to fill in gap", This, "fudge") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                (erlang:get({G, '$class'})):drawImage(G, FirstColumnBufferedImage, Index, 0, undefined),
                (erlang:get({G, '$class'})):drawImage(G, LastColumnBufferedImage, (erlang:get({local, ?MODULE, 'N66785', newWidth}) - Index), 0, undefined)
            end, lists:seq(0, erlang:get({Point, x}) - 1));
            false -> ok
        end,
        case (erlang:get({Point, y}) > 0) of
            true ->
            FirstRowBufferedImage = (erlang:get({BufferedImage, '$class'})):getSubimage(BufferedImage, 0, 0, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage), 1),
            LastRowBufferedImage = (erlang:get({BufferedImage, '$class'})):getSubimage(BufferedImage, 0, ((erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage) - 1), (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage), 1),
            (fun(Target_N68310) -> (erlang:get({Target_N68310, '$class'})):putF(Target_N68310, "Draw some rows to fill in gap", This, "fudge") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                (erlang:get({G, '$class'})):drawImage(G, FirstRowBufferedImage, 0, Index, undefined),
                (erlang:get({G, '$class'})):drawImage(G, LastRowBufferedImage, 0, (erlang:get({local, ?MODULE, 'N66785', newHeight}) - Index), undefined)
            end, lists:seq(0, erlang:get({Point, y}) - 1));
            false -> ok
        end,
        (erlang:get({G, '$class'})):drawImage(G, BufferedImage, erlang:get({Point, x}), erlang:get({Point, y}), (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage), (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage), undefined),
        NewBufferedImage.

% throws Exception
fudge(This, BufferedImageArray, TotalImages, Ratio) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(TotalImages), is_number(Ratio) ->
        erlang:put({local, ?MODULE, 'N68718', 'end'}, TotalImages),
        case (array:size(BufferedImageArray) < TotalImages) of
            true ->
            erlang:put({local, ?MODULE, 'N68718', 'end'}, array:size(BufferedImageArray));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N68718', fudgedBufferedImageArray}, array:new(erlang:get({local, ?MODULE, 'N68718', 'end'}), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68718', fudgedBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):fudge(This, array:get(Index, BufferedImageArray), Ratio), erlang:get({local, ?MODULE, 'N68718', fudgedBufferedImageArray})))
        end, lists:seq(0, erlang:get({local, ?MODULE, 'N68718', 'end'}) - 1)),
        erlang:get({local, ?MODULE, 'N68718', fudgedBufferedImageArray}).

