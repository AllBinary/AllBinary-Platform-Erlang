% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import java.awt.image.BufferedImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('SpriteSplitterUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SpriteSplitterUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'ANIMATIONS_LABELS'}, array:from_list(["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"])),
    erlang:put({This, 'DIRECTIONAL_ANIMATIONS'}, "Directional DLRU"),
    erlang:put({This, 'HORIZONTAL_ANIMATIONS'}, "Horizontal Animations"),
    erlang:put({This, 'HORIZONTAL_SPRITE'}, "Horizontal A=R=Y F=C=X"),
    erlang:put({This, 'ROW_NAME'}, array:from_list(["idle", "walk", "attack", "defeat"])),
    erlang:put({This, '_ROW'}, "_row"),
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
        erlang:get(allbinary_java:static_key('SpriteSplitterUtil', instance)).

% throws Exception
process(This, ImageProcessorInput, TotalFrames, TotalAnimations, WidthReduction, HeightReduction, IncreaseWidth, IncreaseHeight, SpriteType, Visitor) when is_integer(TotalFrames), is_integer(TotalAnimations), is_integer(WidthReduction), is_integer(HeightReduction), is_integer(IncreaseWidth), is_integer(IncreaseHeight), (is_list(SpriteType) orelse SpriteType =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66277', bufferedImage}, undefined),
        erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, undefined),
        BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66277', bufferedImage}, array:get(Index, BufferedImageArray)),
            (fun(Target_N66452) -> (erlang:get({Target_N66452, '$class'})):putF(Target_N66452, SpriteType, This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            case (SpriteType =:= erlang:get({This, 'HORIZONTAL_SPRITE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66277', cellHeight}, allbinary_java:divide((fun(Target_N68832) -> (erlang:get({Target_N68832, '$class'})):getHeight(Target_N68832) end)(erlang:get({local, ?MODULE, 'N66277', bufferedImage})), TotalAnimations)),
                erlang:put({local, ?MODULE, 'N66277', cellWidth}, allbinary_java:divide((fun(Target_N68891) -> (erlang:get({Target_N68891, '$class'})):getWidth(Target_N68891) end)(erlang:get({local, ?MODULE, 'N66277', bufferedImage})), TotalFrames)),
                erlang:put({local, ?MODULE, 'N66277', columns}, TotalFrames),
                erlang:put({local, ?MODULE, 'N66277', rows}, TotalAnimations),
                erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, array:new(erlang:get({local, ?MODULE, 'N66277', rows}), {default, array:new(erlang:get({local, ?MODULE, 'N66277', columns}), {default, undefined})})),
                (fun(Target_N69063) -> (erlang:get({Target_N69063, '$class'})):putF(Target_N69063, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Processing Individual Cells columns: ", erlang:get({local, ?MODULE, 'N66277', columns})]), " rows: "]), erlang:get({local, ?MODULE, 'N66277', rows})]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N69150) -> (erlang:get({Target_N69150, '$class'})):putF(Target_N69150, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Processing Individual Cells cellHeight: ", erlang:get({local, ?MODULE, 'N66277', cellHeight})]), " cellWidth: "]), erlang:get({local, ?MODULE, 'N66277', cellWidth})]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                ImageUtil = 'ImageUtil':getInstance(),
                erlang:put({local, ?MODULE, 'N66277', nameEnding}, undefined),
                erlang:put({local, ?MODULE, 'N66277', x}, 0),
                erlang:put({local, ?MODULE, 'N66277', y}, 0),
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N66277', y}, (erlang:get({local, ?MODULE, 'N66277', cellHeight}) * Index2)),
                    lists:foreach(fun(Index3) ->
                        erlang:put({local, ?MODULE, 'N66277', x}, (erlang:get({local, ?MODULE, 'N66277', cellWidth}) * Index3)),
                        erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, array:set(Index2, array:set(Index3, (fun(Target_N69499) -> (erlang:get({Target_N69499, '$class'})):getSubimage(Target_N69499, (erlang:get({local, ?MODULE, 'N66277', x}) + WidthReduction), (erlang:get({local, ?MODULE, 'N66277', y}) + HeightReduction), (erlang:get({local, ?MODULE, 'N66277', cellWidth}) - ((WidthReduction * 2))), (erlang:get({local, ?MODULE, 'N66277', cellHeight}) - ((HeightReduction * 2)))) end)(erlang:get({local, ?MODULE, 'N66277', bufferedImage})), array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))),
                        case ((IncreaseWidth =/= 0) orelse (IncreaseHeight =/= 0)) of
                            true ->
                            erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, array:set(Index2, array:set(Index3, (erlang:get({ImageUtil, '$class'})):createBufferedImageAllowTranslate(ImageUtil, array:get(Index3, array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), (erlang:get({local, ?MODULE, 'N66277', cellWidth}) + IncreaseWidth), (erlang:get({local, ?MODULE, 'N66277', cellHeight}) + IncreaseHeight), false, true), array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray})));
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N66277', nameEnding}, (fun(Target_N69837) -> (erlang:get({Target_N69837, '$class'})):toString(Target_N69837) end)((fun(Target_N69844) -> (erlang:get({Target_N69844, '$class'})):appendint(Target_N69844, Index3) end)((fun(Target_N69851) -> (erlang:get({Target_N69851, '$class'})):append(Target_N69851, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N69858) -> (erlang:get({Target_N69858, '$class'})):appendint(Target_N69858, Index2) end)('StringMaker':new()))))),
                        (erlang:get({Visitor, '$class'})):visit(Visitor, array:get(Index3, array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', nameEnding}), Index)
                    end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', columns}) - 1))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', rows}) - 1)),
                (fun(Target_N70133) -> (erlang:get({Target_N70133, '$class'})):putF(Target_N70133, "Processing Rows from Cells", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66277', imageUnifierProperties}, 'ImageUnifierProperties':new()),
                (fun(Target_N70231) -> (erlang:get({Target_N70231, '$class'})):setRows(Target_N70231, allbinary_java:to_string(1)) end)(erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})),
                (fun(Target_N70277) -> (erlang:get({Target_N70277, '$class'})):setColumns(Target_N70277, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66277', columns}))) end)(erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})),
                erlang:put({local, ?MODULE, 'N66277', imageUnifierCell}, 'ImageUnifierCell':new(allbinary_java:to_string((erlang:get({local, ?MODULE, 'N66277', cellWidth}) - ((2 * WidthReduction)))), allbinary_java:to_string((erlang:get({local, ?MODULE, 'N66277', cellHeight}) - ((2 * HeightReduction)))))),
                (fun(Target_N70482) -> (erlang:get({Target_N70482, '$class'})):setImageUnifierCell(Target_N70482, erlang:get({local, ?MODULE, 'N66277', imageUnifierCell})) end)(erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})),
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N66277', y}, (erlang:get({local, ?MODULE, 'N66277', cellHeight}) * Index2)),
                    erlang:put({local, ?MODULE, 'N66277', tempBufferedImageArray}, array:new(erlang:get({local, ?MODULE, 'N66277', columns}), {default, undefined})),
                    lists:foreach(fun(Index3) ->
                        erlang:put({local, ?MODULE, 'N66277', tempBufferedImageArray}, array:set(Index3, array:get(Index3, array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', tempBufferedImageArray}))),
                        erlang:put({local, ?MODULE, 'N66277', nameEnding}, (fun(Target_N70710) -> (erlang:get({Target_N70710, '$class'})):toString(Target_N70710) end)((fun(Target_N70717) -> (erlang:get({Target_N70717, '$class'})):append(Target_N70717, erlang:get({This, '_ROW'})) end)((fun(Target_N70724) -> (erlang:get({Target_N70724, '$class'})):appendint(Target_N70724, 1) end)((fun(Target_N70731) -> (erlang:get({Target_N70731, '$class'})):append(Target_N70731, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N70738) -> (erlang:get({Target_N70738, '$class'})):appendint(Target_N70738, Index2) end)('StringMaker':new()))))))
                    end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', columns}) - 1)),
                    erlang:put({local, ?MODULE, 'N66277', generatedBufferedImage}, (fun(Target_N70906) -> (erlang:get({Target_N70906, '$class'})):getImage(Target_N70906, erlang:get({local, ?MODULE, 'N66277', tempBufferedImageArray}), erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})) end)('ImageUnifierUtil':getInstance())),
                    (erlang:get({Visitor, '$class'})):visit(Visitor, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImage}), erlang:get({local, ?MODULE, 'N66277', nameEnding}), Index)
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', rows}) - 1));
                false ->
                case (SpriteType =:= erlang:get({This, 'HORIZONTAL_ANIMATIONS'})) of
                true ->
                ok;
                false ->
                case (SpriteType =:= erlang:get({This, 'DIRECTIONAL_ANIMATIONS'})) of
                true ->
                TotalFrames2 = 4,
                erlang:put({local, ?MODULE, 'N66277', cellHeight}, allbinary_java:divide((fun(Target_N66644) -> (erlang:get({Target_N66644, '$class'})):getHeight(Target_N66644) end)(erlang:get({local, ?MODULE, 'N66277', bufferedImage})), TotalFrames2)),
                erlang:put({local, ?MODULE, 'N66277', cellWidth}, allbinary_java:divide((fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):getWidth(Target_N66703) end)(erlang:get({local, ?MODULE, 'N66277', bufferedImage})), TotalAnimations)),
                erlang:put({local, ?MODULE, 'N66277', columns}, TotalAnimations),
                erlang:put({local, ?MODULE, 'N66277', rows}, TotalFrames2),
                erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, array:new(erlang:get({local, ?MODULE, 'N66277', rows}), {default, array:new(erlang:get({local, ?MODULE, 'N66277', columns}), {default, undefined})})),
                (fun(Target_N66875) -> (erlang:get({Target_N66875, '$class'})):putF(Target_N66875, "Processing Individual Cells for each Direction", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66277', nameEnding}, undefined),
                erlang:put({local, ?MODULE, 'N66277', x}, 0),
                erlang:put({local, ?MODULE, 'N66277', y}, 0),
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N66277', y}, (erlang:get({local, ?MODULE, 'N66277', cellHeight}) * Index2)),
                    lists:foreach(fun(Index3) ->
                        erlang:put({local, ?MODULE, 'N66277', x}, (erlang:get({local, ?MODULE, 'N66277', cellWidth}) * Index3)),
                        erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, array:set(Index2, array:set(Index3, (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):getSubimage(Target_N67139, (erlang:get({local, ?MODULE, 'N66277', x}) + WidthReduction), (erlang:get({local, ?MODULE, 'N66277', y}) + HeightReduction), (erlang:get({local, ?MODULE, 'N66277', cellWidth}) - ((WidthReduction * 2))), (erlang:get({local, ?MODULE, 'N66277', cellHeight}) - ((HeightReduction * 2)))) end)(erlang:get({local, ?MODULE, 'N66277', bufferedImage})), array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))),
                        case ((IncreaseWidth =/= 0) orelse (IncreaseHeight =/= 0)) of
                            true ->
                            erlang:put({local, ?MODULE, 'N66277', generatedBufferedImageArray}, array:set(Index2, array:set(Index3, (fun(Target_N67356) -> (erlang:get({Target_N67356, '$class'})):createBufferedImageAllowTranslate(Target_N67356, array:get(Index3, array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), (erlang:get({local, ?MODULE, 'N66277', cellWidth}) + IncreaseWidth), (erlang:get({local, ?MODULE, 'N66277', cellHeight}) + IncreaseHeight), false, true) end)('ImageUtil':getInstance()), array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray})));
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N66277', nameEnding}, (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):toString(Target_N67485) end)((fun(Target_N67492) -> (erlang:get({Target_N67492, '$class'})):appendint(Target_N67492, Index3) end)((fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):append(Target_N67499, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):append(Target_N67506, array:get(Index2, erlang:get({erlang:get({This, commonStrings}), 'DIRECTION_NAME'}))) end)('StringMaker':new()))))),
                        (erlang:get({Visitor, '$class'})):visit(Visitor, array:get(Index3, array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', nameEnding}), Index)
                    end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', columns}) - 1))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', rows}) - 1)),
                erlang:put({local, ?MODULE, 'N66277', imageUnifierProperties}, 'ImageUnifierProperties':new()),
                (fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):setRows(Target_N67850, allbinary_java:to_string(1)) end)(erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})),
                (fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):setColumns(Target_N67896, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66277', columns}))) end)(erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})),
                erlang:put({local, ?MODULE, 'N66277', imageUnifierCell}, 'ImageUnifierCell':new((allbinary_java:to_string((erlang:get({local, ?MODULE, 'N66277', cellWidth}) - ((2 * WidthReduction)))) + IncreaseWidth), allbinary_java:to_string(((erlang:get({local, ?MODULE, 'N66277', cellHeight}) - ((2 * HeightReduction))) + IncreaseHeight)))),
                (fun(Target_N68127) -> (erlang:get({Target_N68127, '$class'})):setImageUnifierCell(Target_N68127, erlang:get({local, ?MODULE, 'N66277', imageUnifierCell})) end)(erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})),
                (fun(Target_N68158) -> (erlang:get({Target_N68158, '$class'})):putF(Target_N68158, "Processing Rows from Cells for each Direction", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N66277', y}, (erlang:get({local, ?MODULE, 'N66277', cellHeight}) * Index2)),
                    erlang:put({local, ?MODULE, 'N66277', tempBufferedImageArray}, array:new(erlang:get({local, ?MODULE, 'N66277', columns}), {default, undefined})),
                    lists:foreach(fun(Index3) ->
                        erlang:put({local, ?MODULE, 'N66277', tempBufferedImageArray}, array:set(Index3, array:get(Index3, array:get(Index2, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImageArray}))), erlang:get({local, ?MODULE, 'N66277', tempBufferedImageArray}))),
                        erlang:put({local, ?MODULE, 'N66277', nameEnding}, (fun(Target_N68407) -> (erlang:get({Target_N68407, '$class'})):toString(Target_N68407) end)((fun(Target_N68414) -> (erlang:get({Target_N68414, '$class'})):append(Target_N68414, erlang:get({This, '_ROW'})) end)((fun(Target_N68421) -> (erlang:get({Target_N68421, '$class'})):appendint(Target_N68421, 1) end)((fun(Target_N68428) -> (erlang:get({Target_N68428, '$class'})):append(Target_N68428, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N68435) -> (erlang:get({Target_N68435, '$class'})):append(Target_N68435, array:get(Index2, erlang:get({erlang:get({This, commonStrings}), 'DIRECTION_NAME'}))) end)('StringMaker':new()))))))
                    end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', columns}) - 1)),
                    erlang:put({local, ?MODULE, 'N66277', generatedBufferedImage}, (fun(Target_N68626) -> (erlang:get({Target_N68626, '$class'})):getImage(Target_N68626, erlang:get({local, ?MODULE, 'N66277', tempBufferedImageArray}), erlang:get({local, ?MODULE, 'N66277', imageUnifierProperties})) end)('ImageUnifierUtil':getInstance())),
                    (erlang:get({Visitor, '$class'})):visit(Visitor, erlang:get({local, ?MODULE, 'N66277', generatedBufferedImage}), erlang:get({local, ?MODULE, 'N66277', nameEnding}), Index)
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N66277', rows}) - 1));
                false -> ok
            end
            end
            end
        end, lists:seq(0, array:size(BufferedImageArray) - 1)).

