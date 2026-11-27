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
% import java.io.File
% import java.io.FileOutputStream
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import android.graphics.Bitmap
% import android.graphics.Canvas
% import android.graphics.Paint
% import android.graphics.Rect
% import android.graphics.Typeface
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.image.PreResourceImageUtil
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings
% import org.microemu.android.device.AndroidImageInterface
% import org.microemu.android.device.AndroidImmutableImage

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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, preResourceImageUtil}, 'PreResourceImageUtil':getInstance()),
    erlang:put({This, realFontSize}, 18),
    erlang:put({This, fontImage}, erlang:get(allbinary_java:static_key('OpenGLESImage', 'NULL_OPENGL_IMAGE'))),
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
        'TrueTypeFontUtilBase':'$init'(This, 1),
        init_fields(This).

saveFontAtlasAsFile(This) ->
        try
            erlang:put({local, ?MODULE, 'N66412', commonStrings}, 'CommonStrings':getInstance()),
            File = (fun(Target_N66496) -> (erlang:get({Target_N66496, '$class'})):getFilesDir(Target_N66496) end)((fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):getContext(Target_N66503) end)('ResourceUtil':getInstance())),
            Path = ((erlang:get({File, '$class'})):getAbsolutePath(File) + erlang:get({'CanvasStrings':getInstance(), 'FONT_ATLAS'})),
            (fun(Target_N66626) -> (erlang:get({Target_N66626, '$class'})):putF(Target_N66626, Path, This, erlang:get({erlang:get({local, ?MODULE, 'N66412', commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Fos = 'FileOutputStream':new(Path),
            Bitmap = (fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):getBitmap(Target_N66751) end)(((fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):getImage(Target_N66764) end)(erlang:get({erlang:get({This, fontImage}), openGLBitmap})))),
            (erlang:get({Bitmap, '$class'})):compress(Bitmap, erlang:get({erlang:get(allbinary_java:static_key('Bitmap', 'CompressFormat')), 'PNG'}), 100, Fos)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66412', commonStrings}, 'CommonStrings':getInstance()),
            'PreLogUtil':putOE(erlang:get({erlang:get({local, ?MODULE, 'N66412', commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({local, ?MODULE, 'N66412', commonStrings}), 'EXCEPTION'}), E)
        end.

getFontBitmapGL(This, Gl, Filename, CellSize, BasicColor) when (is_list(Filename) orelse Filename =:= undefined), is_integer(CellSize) ->
        try
        case (erlang:get({This, fontImage}) =:= erlang:get(allbinary_java:static_key('OpenGLESImage', 'NULL_OPENGL_IMAGE'))) of
            true ->
            CellsPerRow2 = (erlang:get({This, 'CELLS_PER_ROW'}) * 2),
            CellsPerRow3 = (erlang:get({This, 'CELLS_PER_ROW'}) * 3),
            CellsPerRow4 = (erlang:get({This, 'CELLS_PER_ROW'}) * 4),
            CellsPerRow5 = (erlang:get({This, 'CELLS_PER_ROW'}) * 5),
            CellsPerRow6 = (erlang:get({This, 'CELLS_PER_ROW'}) * 6),
            CellsPerRow7 = (erlang:get({This, 'CELLS_PER_ROW'}) * 7),
            Typeface = erlang:get(allbinary_java:static_key('Typeface', 'DEFAULT')),
            TextureSize = (erlang:get({This, '$class'})):getAsTextureSize(This, (erlang:get({This, 'CELLS_PER_ROW'}) * CellSize)),
            Bitmap = 'Bitmap':createBitmap(TextureSize, TextureSize, erlang:get({erlang:get(allbinary_java:static_key('Bitmap', 'Config')), 'ARGB_8888'})),
            Canvas = 'Canvas':new(Bitmap),
            Paint = 'Paint':new(),
            (erlang:get({Paint, '$class'})):setTypeface(Paint, Typeface),
            (erlang:get({Paint, '$class'})):setTextSize(Paint, float(erlang:get({This, realFontSize}))),
            (erlang:get({Paint, '$class'})):setAlpha(Paint, trunc(erlang:get({BasicColor, alpha}))),
            (erlang:get({Paint, '$class'})):setColor(Paint, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)),
            erlang:put({local, ?MODULE, 'N67048', biggestHeight}, 0),
            Bounds = 'Rect':new(),
            erlang:put({local, ?MODULE, 'N67048', x}, 0),
            erlang:put({local, ?MODULE, 'N67048', y}, 0),
            lists:foreach(fun(Index) ->
                erlang:put({This, characterArray}, array:set(0, (fun(Target_N68060) -> (erlang:get({Target_N68060, '$class'})):charAt(Target_N68060, Index) end)(erlang:get({This, pattern})), erlang:get({This, characterArray}))),
                (erlang:get({Paint, '$class'})):getTextBounds(Paint, erlang:get({This, characterArray}), 0, 1, Bounds),
                erlang:put({This, '_characterWidth'}, array:set(Index, erlang:get({Bounds, right}), erlang:get({This, '_characterWidth'}))),
                case ((erlang:get({Bounds, bottom}) - erlang:get({Bounds, top})) > erlang:get({local, ?MODULE, 'N67048', biggestHeight})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', biggestHeight}, (erlang:get({Bounds, bottom}) - erlang:get({Bounds, top})));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67048', x}, (((Index rem erlang:get({This, 'CELLS_PER_ROW'}))) * CellSize)),
                erlang:put({local, ?MODULE, 'N67048', x}, (erlang:get({local, ?MODULE, 'N67048', x}) + ((CellSize bsr 1)))),
                erlang:put({local, ?MODULE, 'N67048', x}, (erlang:get({local, ?MODULE, 'N67048', x}) - ((array:get(Index, erlang:get({This, '_characterWidth'})) bsr 1)))),
                erlang:put({local, ?MODULE, 'N67048', y}, 0),
                case (Index >= erlang:get({This, 'CELLS_PER_ROW'})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                case (Index >= CellsPerRow2) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                case (Index >= CellsPerRow3) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                case (Index >= CellsPerRow4) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                case (Index >= CellsPerRow5) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                case (Index >= CellsPerRow6) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                case (Index >= CellsPerRow7) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) + CellSize)),
                erlang:put({local, ?MODULE, 'N67048', y}, (erlang:get({local, ?MODULE, 'N67048', y}) - ((CellSize bsr 2)))),
                (erlang:get({Canvas, '$class'})):drawText(Canvas, erlang:get({This, characterArray}), 0, 1, (float(erlang:get({local, ?MODULE, 'N67048', x})) - 3.0), (float(erlang:get({local, ?MODULE, 'N67048', y})) - 6.0), Paint)
            end, lists:seq(0, erlang:get({This, size}) - 1)),
            (erlang:get({Canvas, '$class'})):save(Canvas),
            Image = 'AndroidImmutableImage':create(Bitmap),
            erlang:put({This, fontImage}, (fun(Target_N69212) -> (erlang:get({Target_N69212, '$class'})):encapsulate(Target_N69212, Image) end)(erlang:get({This, preResourceImageUtil}))),
            throw({'$return', erlang:get({This, fontImage})});
            false ->
            throw({'$return', erlang:get({This, fontImage})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getFontBitmapGL(This, Argument1, Argument2, Argument3, Argument4) ->
    'TrueTypeFontUtilBase':getFontBitmapGL(This, Argument1, Argument2, Argument3, Argument4).

getFontWidths(This, Filename, FontSize) when (is_list(Filename) orelse Filename =:= undefined), is_integer(FontSize) ->
        Typeface = erlang:get(allbinary_java:static_key('Typeface', 'DEFAULT')),
        Paint = 'Paint':new(),
        (erlang:get({Paint, '$class'})):setTypeface(Paint, Typeface),
        (erlang:get({Paint, '$class'})):setTextSize(Paint, float(FontSize)),
        (erlang:get({Paint, '$class'})):setARGB(Paint, 255, 255, 255, 255),
        Bounds = 'Rect':new(),
        lists:foreach(fun(Index) ->
            erlang:put({This, characterArray}, array:set(0, (fun(Target_N69690) -> (erlang:get({Target_N69690, '$class'})):charAt(Target_N69690, Index) end)(erlang:get({This, pattern})), erlang:get({This, characterArray}))),
            (erlang:get({Paint, '$class'})):getTextBounds(Paint, erlang:get({This, characterArray}), 0, 1, Bounds),
            case (Index < erlang:get({This, lastCapIndex})) of
                true ->
                case (array:get(0, erlang:get({This, characterArray})) =:= $1) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) + 3), erlang:get({This, '_characterWidth'})));
                    false ->
                    case (((((((array:get(0, erlang:get({This, characterArray})) =:= $J) orelse (array:get(0, erlang:get({This, characterArray})) =:= $V)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $2)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $9)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $I)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $N)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $U)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) + 1), erlang:get({This, '_characterWidth'})));
                    false ->
                    case ((((array:get(0, erlang:get({This, characterArray})) =:= $4) orelse (array:get(0, erlang:get({This, characterArray})) =:= $C)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $E)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $O)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 2), erlang:get({This, '_characterWidth'})));
                    false ->
                    case ((((((array:get(0, erlang:get({This, characterArray})) =:= $B) orelse (array:get(0, erlang:get({This, characterArray})) =:= $D)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $G)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $H)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $T)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $W)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 3), erlang:get({This, '_characterWidth'})));
                    false ->
                    case (((array:get(0, erlang:get({This, characterArray})) =:= $A) orelse (array:get(0, erlang:get({This, characterArray})) =:= $Q)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $R)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 5), erlang:get({This, '_characterWidth'})));
                    false ->
                    case (array:get(0, erlang:get({This, characterArray})) =:= $M) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 6), erlang:get({This, '_characterWidth'})));
                    false ->
                    case (array:get(0, erlang:get({This, characterArray})) =:= $m) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 8), erlang:get({This, '_characterWidth'})));
                    false ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, erlang:get({Bounds, right}), erlang:get({This, '_characterWidth'})))
                end
                end
                end
                end
                end
                end
                end;
                false ->
                case (array:get(0, erlang:get({This, characterArray})) =:= $\s) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) + 10), erlang:get({This, '_characterWidth'})));
                    false ->
                    case ((((((array:get(0, erlang:get({This, characterArray})) =:= $l) orelse (array:get(0, erlang:get({This, characterArray})) =:= $i)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $j)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $.)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $!)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $|)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) + 6), erlang:get({This, '_characterWidth'})));
                    false ->
                    case ((((array:get(0, erlang:get({This, characterArray})) =:= $f) orelse (array:get(0, erlang:get({This, characterArray})) =:= $t)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $u)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $v)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) + 1), erlang:get({This, '_characterWidth'})));
                    false ->
                    case (array:get(0, erlang:get({This, characterArray})) =:= $r) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) + 2), erlang:get({This, '_characterWidth'})));
                    false ->
                    case ((((array:get(0, erlang:get({This, characterArray})) =:= $a) orelse (array:get(0, erlang:get({This, characterArray})) =:= $b)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $g)) orelse (array:get(0, erlang:get({This, characterArray})) =:= $u)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 1), erlang:get({This, '_characterWidth'})));
                    false ->
                    case ((array:get(0, erlang:get({This, characterArray})) =:= $o) orelse (array:get(0, erlang:get({This, characterArray})) =:= $e)) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 2), erlang:get({This, '_characterWidth'})));
                    false ->
                    case (array:get(0, erlang:get({This, characterArray})) =:= $m) of
                    true ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, (erlang:get({Bounds, right}) - 7), erlang:get({This, '_characterWidth'})));
                    false ->
                    erlang:put({This, '_characterWidth'}, array:set(Index, erlang:get({Bounds, right}), erlang:get({This, '_characterWidth'})))
                end
                end
                end
                end
                end
                end
                end
            end
        end, lists:seq(0, erlang:get({This, size}) - 1)),
        erlang:put({This, '_characterWidth'}, array:set(0, (((FontSize bsr 1)) - 2), erlang:get({This, '_characterWidth'}))),
        erlang:get({This, '_characterWidth'});
getFontWidths(This, Argument1, Argument2) ->
    'TrueTypeFontUtilBase':getFontWidths(This, Argument1, Argument2).

