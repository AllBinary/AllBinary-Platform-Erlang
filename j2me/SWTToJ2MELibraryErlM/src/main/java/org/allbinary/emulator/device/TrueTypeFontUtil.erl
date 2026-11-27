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
% package org.allbinary.emulator.device
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.eclipse.swt.SWT
% import org.eclipse.swt.graphics.ImageData
% import org.eclipse.swt.graphics.ImageLoader
% import org.eclipse.swt.graphics.PaletteData
% import org.allbinary.AvianUtil
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.opengles.OpenGLCapabilities
% import org.allbinary.image.PreResourceImageUtil
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('TrueTypeFontUtil').
-allbinary_package('org.allbinary.emulator.device').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TrueTypeFontUtilBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TrueTypeFontUtilBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'TrueTypeFontUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, preResourceImageUtil}, 'PreResourceImageUtil':getInstance()),
    allbinary_java:init_field(This, widthFloatArray, undefined),
    erlang:put({This, fontImage}, erlang:get(allbinary_java:static_key('OpenGLESImage', 'NULL_OPENGL_IMAGE'))),
    allbinary_java:init_field(This, widthScale, 0.0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TrueTypeFontUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TrueTypeFontUtilBase':'$init'(This, 2),
        init_fields(This),
        case 'AvianUtil':isAvian() of
            true ->
            erlang:put({This, widthFloatArray}, array:from_list([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]));
            false ->
            erlang:put({This, widthFloatArray}, array:from_list([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]))
        end,
        erlang:put({This, widthScale}, case ((erlang:get({This, scale}) =:= 2)) of true -> 1.2; false -> 1.0 end).

getFontBitmapGL(This, Gl, Filename, CellSize, BasicColor) when (is_list(Filename) orelse Filename =:= undefined), is_integer(CellSize) ->
        try
        try
            case (erlang:get({This, fontImage}) =:= erlang:get(allbinary_java:static_key('OpenGLESImage', 'NULL_OPENGL_IMAGE'))) of
                true ->
                CanvasStrings = 'CanvasStrings':getInstance(),
                OpenGLCapabilities = 'OpenGLCapabilities':getInstance(),
                case ((erlang:get({OpenGLCapabilities, '$class'})):isTextureSizeValid(OpenGLCapabilities, 1024) andalso (erlang:get({This, scale}) =:= 2)) of
                    true ->
                    FONT_ATLAS_1024 = "/font_1024.png",
                    erlang:put({local, ?MODULE, 'N67470', image}, 'MidpImage':createImageFromInputStream((fun(Target_N68277) -> (erlang:get({Target_N68277, '$class'})):getResourceAsStream(Target_N68277, FONT_ATLAS_1024) end)('ResourceUtil':getInstance()))),
                    (fun(Target_N68334) -> (erlang:get({Target_N68334, '$class'})):setName(Target_N68334, erlang:get({CanvasStrings, 'FONT_ATLAS'})) end)(erlang:get({local, ?MODULE, 'N67470', image})),
                    erlang:put({This, fontImage}, (fun(Target_N68391) -> (erlang:get({Target_N68391, '$class'})):encapsulate(Target_N68391, erlang:get({local, ?MODULE, 'N67470', image})) end)(erlang:get({This, preResourceImageUtil})));
                    false ->
                    case (erlang:get({OpenGLCapabilities, '$class'})):isTextureSizeValid(OpenGLCapabilities, 512) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67470', 'FONT_ATLAS_512'}, "/font_512.png"),
                    erlang:put({local, ?MODULE, 'N67470', image}, 'MidpImage':createImageFromInputStream((fun(Target_N68040) -> (erlang:get({Target_N68040, '$class'})):getResourceAsStream(Target_N68040, erlang:get({local, ?MODULE, 'N67470', 'FONT_ATLAS_512'})) end)('ResourceUtil':getInstance()))),
                    (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):setName(Target_N68097, erlang:get({CanvasStrings, 'FONT_ATLAS'})) end)(erlang:get({local, ?MODULE, 'N67470', image})),
                    erlang:put({This, fontImage}, (fun(Target_N68154) -> (erlang:get({Target_N68154, '$class'})):encapsulate(Target_N68154, erlang:get({local, ?MODULE, 'N67470', image})) end)(erlang:get({This, preResourceImageUtil})));
                    false ->
                    erlang:put({local, ?MODULE, 'N67470', 'FONT_ATLAS_512'}, "/font_512.png"),
                    erlang:put({local, ?MODULE, 'N67470', image}, 'MidpImage':createImageFromInputStream((fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):getResourceAsStream(Target_N67804, erlang:get({local, ?MODULE, 'N67470', 'FONT_ATLAS_512'})) end)('ResourceUtil':getInstance()))),
                    (fun(Target_N67861) -> (erlang:get({Target_N67861, '$class'})):setName(Target_N67861, erlang:get({CanvasStrings, 'FONT_ATLAS'})) end)(erlang:get({local, ?MODULE, 'N67470', image})),
                    erlang:put({This, fontImage}, (fun(Target_N67918) -> (erlang:get({Target_N67918, '$class'})):encapsulate(Target_N67918, erlang:get({local, ?MODULE, 'N67470', image})) end)(erlang:get({This, preResourceImageUtil})))
                end
                end,
                throw({'$return', erlang:get({This, fontImage})});
                false ->
                throw({'$return', erlang:get({This, fontImage})})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'EXCEPTION'}), E),
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getFontBitmapGL(This, Argument1, Argument2, Argument3, Argument4) ->
    'TrueTypeFontUtilBase':getFontBitmapGL(This, Argument1, Argument2, Argument3, Argument4).

saveFontAtlasAsFile(This) ->
        Image = (erlang:get({This, '$class'})):getFontBitmap(This, undefined, erlang:get({This, cellSize}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
        ImageLoader = 'ImageLoader':new(),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        erlang:put({local, ?MODULE, 'N68737', pixels}, array:new((Width * Height), {default, 0})),
        (erlang:get({Image, '$class'})):getRGB(Image, erlang:get({local, ?MODULE, 'N68737', pixels}), 0, Width, 0, 0, Width, Height),
        ImageData = 'ImageData':new(Width, Height, 32, 'PaletteData':new(16#FF0000, 16#FF00, 16#FF)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68737', pixels}, array:set(Index, (array:get(Index, erlang:get({local, ?MODULE, 'N68737', pixels})) band 16#FFFFFF), erlang:get({local, ?MODULE, 'N68737', pixels})))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N68737', pixels})) - 1)),
        lists:foreach(fun(Row) ->
            (erlang:get({ImageData, '$class'})):setPixels(ImageData, 0, Row, Width, erlang:get({local, ?MODULE, 'N68737', pixels}), (Row * Width))
        end, lists:seq(0, Height - 1)),
        erlang:put({ImageData, transparentPixel}, (erlang:get({ImageData, '$class'})):getPixel(ImageData, 0, 0)),
        erlang:put({ImageLoader, data}, array:from_list([ImageData])),
        (erlang:get({ImageLoader, '$class'})):save(ImageLoader, (erlang:get({'CommonSeps':getInstance(), 'PERIOD'}) + erlang:get({'CanvasStrings':getInstance(), 'FONT_ATLAS'})), erlang:get(allbinary_java:static_key('SWT', 'IMAGE_PNG'))).

getFontBitmap(This, Filename, CellSize, BasicColor) when (is_list(Filename) orelse Filename =:= undefined), is_integer(CellSize) ->
        CellsPerRow2 = (erlang:get({This, 'CELLS_PER_ROW'}) * 2),
        CellsPerRow3 = (erlang:get({This, 'CELLS_PER_ROW'}) * 3),
        CellsPerRow4 = (erlang:get({This, 'CELLS_PER_ROW'}) * 4),
        CellsPerRow5 = (erlang:get({This, 'CELLS_PER_ROW'}) * 5),
        CellsPerRow6 = (erlang:get({This, 'CELLS_PER_ROW'}) * 6),
        CellsPerRow7 = (erlang:get({This, 'CELLS_PER_ROW'}) * 7),
        Image = 'MidpImage':createImage(erlang:get({This, textureSize}), erlang:get({This, textureSize})),
        Graphics = (erlang:get({Image, '$class'})):getGraphics(Image),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)),
        erlang:put({local, ?MODULE, 'N69693', biggestHeight}, 0),
        Bounds = 'GameRectangle':new((fun(Target_N70232) -> (erlang:get({Target_N70232, '$class'})):createXY(Target_N70232, 0, 0) end)('PointFactory':getInstance()), CellSize, CellSize),
        erlang:put({local, ?MODULE, 'N69693', x}, 0),
        erlang:put({local, ?MODULE, 'N69693', y}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({This, characterArray}, array:set(0, (fun(Target_N70386) -> (erlang:get({Target_N70386, '$class'})):charAt(Target_N70386, Index) end)(erlang:get({This, pattern})), erlang:get({This, characterArray}))),
            erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, '$class'})):getMaxX(Bounds), erlang:get({This, '_characterWidth'}))),
            case (((erlang:get({Bounds, '$class'})):getMaxY(Bounds) - (fun(Target_N70495) -> (erlang:get({Target_N70495, '$class'})):getX(Target_N70495) end)((erlang:get({Bounds, '$class'})):getPoint(Bounds))) > erlang:get({local, ?MODULE, 'N69693', biggestHeight})) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', biggestHeight}, ((erlang:get({Bounds, '$class'})):getMaxY(Bounds) - (fun(Target_N70564) -> (erlang:get({Target_N70564, '$class'})):getX(Target_N70564) end)((erlang:get({Bounds, '$class'})):getPoint(Bounds))));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N69693', x}, (((Index rem erlang:get({This, 'CELLS_PER_ROW'}))) * CellSize)),
            erlang:put({local, ?MODULE, 'N69693', x}, (erlang:get({local, ?MODULE, 'N69693', x}) + ((CellSize bsr 1)))),
            erlang:put({local, ?MODULE, 'N69693', x}, (erlang:get({local, ?MODULE, 'N69693', x}) - ((array:get(Index, erlang:get({This, '_characterWidth'})) bsr 1)))),
            erlang:put({local, ?MODULE, 'N69693', y}, (-(CellSize bsr 1))),
            case (Index >= erlang:get({This, 'CELLS_PER_ROW'})) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            case (Index >= CellsPerRow2) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            case (Index >= CellsPerRow3) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            case (Index >= CellsPerRow4) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            case (Index >= CellsPerRow5) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            case (Index >= CellsPerRow6) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            case (Index >= CellsPerRow7) of
                true ->
                erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) + CellSize)),
            erlang:put({local, ?MODULE, 'N69693', y}, (erlang:get({local, ?MODULE, 'N69693', y}) - ((CellSize bsr 2)))),
            (erlang:get({Graphics, '$class'})):drawChar(Graphics, array:get(0, erlang:get({This, characterArray})), erlang:get({local, ?MODULE, 'N69693', x}), erlang:get({local, ?MODULE, 'N69693', y}), 0)
        end, lists:seq(0, erlang:get({This, size}) - 1)),
        Image;
getFontBitmap(This, Argument1, Argument2, Argument3) ->
    'TrueTypeFontUtilBase':getFontBitmap(This, Argument1, Argument2, Argument3).

getFontWidths(This, Filename, FontSize) when (is_list(Filename) orelse Filename =:= undefined), is_integer(FontSize) ->
        CommonStrings = 'CommonStrings':getInstance(),
        lists:foreach(fun(Index) ->
            erlang:put({This, characterArray}, array:set(0, (fun(Target_N71531) -> (erlang:get({Target_N71531, '$class'})):charAt(Target_N71531, Index) end)(erlang:get({This, pattern})), erlang:get({This, characterArray}))),
            case (array:get(0, erlang:get({This, characterArray})) =:= $\s) of
                true ->
                erlang:put({This, '_characterWidth'}, array:set(Index, ((FontSize div 4)), erlang:get({This, '_characterWidth'})));
                false ->
                ShortPatternIndex = (fun(Target_N71614) -> (erlang:get({Target_N71614, '$class'})):indexOf(Target_N71614, array:get(0, erlang:get({This, characterArray}))) end)(erlang:get({This, shortPattern})),
                W = (trunc(((array:get(ShortPatternIndex, erlang:get({This, widthFloatArray})) / 75.0))) + 19),
                erlang:put({This, '_characterWidth'}, array:set(Index, W, erlang:get({This, '_characterWidth'}))),
                case ((array:get(0, erlang:get({This, characterArray})) =:= $.) orelse (array:get(0, erlang:get({This, characterArray})) =:= $1)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (array:get(Index, erlang:get({This, '_characterWidth'})) + 4), erlang:get({This, '_characterWidth'})));
                    false -> ok
                end,
                case ((array:get(0, erlang:get({This, characterArray})) >= $a) andalso (array:get(0, erlang:get({This, characterArray})) < $k)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (array:get(Index, erlang:get({This, '_characterWidth'})) - 2), erlang:get({This, '_characterWidth'})));
                    false -> ok
                end,
                case ((array:get(0, erlang:get({This, characterArray})) >= $k) andalso (array:get(0, erlang:get({This, characterArray})) < $v)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (array:get(Index, erlang:get({This, '_characterWidth'})) - 4), erlang:get({This, '_characterWidth'})));
                    false -> ok
                end,
                case ((array:get(0, erlang:get({This, characterArray})) >= $v) andalso (array:get(0, erlang:get({This, characterArray})) < $z)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (array:get(Index, erlang:get({This, '_characterWidth'})) - 8), erlang:get({This, '_characterWidth'})));
                    false -> ok
                end,
                case (array:get(0, erlang:get({This, characterArray})) =:= $D) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (array:get(Index, erlang:get({This, '_characterWidth'})) - 4), erlang:get({This, '_characterWidth'})));
                    false -> ok
                end,
                case ((array:get(0, erlang:get({This, characterArray})) >= $A) andalso (array:get(0, erlang:get({This, characterArray})) =< $Z)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (array:get(Index, erlang:get({This, '_characterWidth'})) - 2), erlang:get({This, '_characterWidth'})));
                    false -> ok
                end
            end,
            erlang:put({This, '_characterWidth'}, array:set(Index, trunc(((array:get(Index, erlang:get({This, '_characterWidth'})) * erlang:get({This, widthScale})))), erlang:get({This, '_characterWidth'})))
        end, lists:seq(0, erlang:get({This, size}) - 1)),
        erlang:get({This, '_characterWidth'});
getFontWidths(This, Argument1, Argument2) ->
    'TrueTypeFontUtilBase':getFontWidths(This, Argument1, Argument2).

