% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.AvianUtil
% import org.allbinary.logic.string.StringUtil

-module('TrueTypeFontUtilBase').
-allbinary_package('org.allbinary.emulator.device').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, shortPattern, undefined),
    erlang:put({This, patternAsBytes}, array:from_list([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, (-62), (-84), (-62), (-84), 34, (-62), (-93), (-62), (-93), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, (-62), (-82), (-62), (-82), (-62), (-87), (-62), (-87)])),
    erlang:put({This, pattern}, allbinary_java:to_string(erlang:get({This, patternAsBytes}))),
    erlang:put({This, charArray}, array:from_list([16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#6f, 16#50, 16#56, 16#6b, 16#51, 16#52, 16#5a, 16#6a, 16#5c, 16#60, 16#5b, 16#62, 16#72, 16#63, 16#4b, 16#73, 16#1, 16#2, 16#3, 16#4, 16#5, 16#6, 16#7, 16#8, 16#9, 16#a, 16#6c, 16#69, 16#74, 16#64, 16#75, 16#4c, 16#70, 16#b, 16#c, 16#10, 16#11, 16#12, 16#13, 16#14, 16#15, 16#16, 16#17, 16#18, 16#19, 16#1a, 16#1b, 16#1c, 16#20, 16#21, 16#22, 16#23, 16#24, 16#25, 16#26, 16#27, 16#28, 16#29, 16#2a, 16#65, 16#76, 16#66, 16#59, 16#61, 16#53, 16#2b, 16#2c, 16#30, 16#31, 16#32, 16#33, 16#34, 16#35, 16#36, 16#37, 16#38, 16#39, 16#3a, 16#3b, 16#3c, 16#40, 16#41, 16#42, 16#43, 16#44, 16#45, 16#46, 16#47, 16#48, 16#49, 16#4a, 16#67, 16#77, 16#68, 16#71, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#58, 16#0, 16#0, 16#0, 16#0, 16#0, 16#7b, 16#0, 16#0, 16#55, 16#0, 16#79, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0, 16#0])),
    erlang:put({This, '_characterWidth'}, array:new(string:length(erlang:get({This, pattern})), {default, 0})),
    erlang:put({This, characterArray}, array:new(1, {default, 0})),
    erlang:put({This, size}, string:length(erlang:get({This, pattern}))),
    erlang:put({This, lastCapIndex}, allbinary_java:index_of(erlang:get({This, pattern}), $Z)),
    erlang:put({This, currentFont}, 'MidpFont':getDefaultFont()),
    allbinary_java:init_field(This, scale, 0),
    allbinary_java:init_field(This, 'CELLS_PER_ROW', 0),
    allbinary_java:init_field(This, fontSize, 0),
    allbinary_java:init_field(This, baseCharWidth, 0),
    allbinary_java:init_field(This, cellSize, 0),
    allbinary_java:init_field(This, textureSize, 0),
    allbinary_java:init_field(This, actualCellsPerRow, 0),
    ok.


new(Scale) when is_integer(Scale) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Scale),
    This.

'$init'(This, Scale) when is_integer(Scale) ->
    init_fields(This),
        erlang:put({local, ?MODULE, 'N67977', shortPattern}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case 'AvianUtil':isAvian() of
            true ->
            erlang:put({local, ?MODULE, 'N67977', shortPatterAsByteArray}, array:from_list([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, (-62), (-84), (-62), (-84), 34, (-62), (-93), (-62), (-93), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, (-62), (-82), (-62), (-82), (-62), (-87), (-62), (-87)])),
            erlang:put({local, ?MODULE, 'N67977', shortPattern}, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N67977', shortPatterAsByteArray})));
            false ->
            erlang:put({local, ?MODULE, 'N67977', shortPatterAsByteArray}, array:from_list([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, (-62), (-84), 34, (-62), (-93), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, (-62), (-82), (-62), (-87)])),
            erlang:put({local, ?MODULE, 'N67977', shortPattern}, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N67977', shortPatterAsByteArray})))
        end,
        erlang:put({This, shortPattern}, erlang:get({local, ?MODULE, 'N67977', shortPattern})),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'CELLS_PER_ROW'}, 16),
        erlang:put({This, fontSize}, (((20 + 6)) * erlang:get({This, scale}))),
        erlang:put({This, baseCharWidth}, (erlang:get({This, fontSize}) + ((6 * erlang:get({This, scale}))))),
        erlang:put({This, cellSize}, (erlang:get({This, fontSize}) + ((6 * erlang:get({This, scale}))))),
        erlang:put({This, textureSize}, (erlang:get({This, '$class'})):getAsTextureSize(This, (erlang:get({This, 'CELLS_PER_ROW'}) * erlang:get({This, cellSize})))),
        erlang:put({This, actualCellsPerRow}, (erlang:get({This, textureSize}) div erlang:get({This, cellSize}))).

getAsTextureSize(This, TextureSize) when is_integer(TextureSize) ->
        erlang:put({local, ?MODULE, 'N69628', textureSize}, TextureSize),
        case (erlang:get({local, ?MODULE, 'N69628', textureSize}) =< 64) of
            true ->
            erlang:put({local, ?MODULE, 'N69628', textureSize}, 64);
            false ->
            case (erlang:get({local, ?MODULE, 'N69628', textureSize}) =< 128) of
            true ->
            erlang:put({local, ?MODULE, 'N69628', textureSize}, 128);
            false ->
            case (erlang:get({local, ?MODULE, 'N69628', textureSize}) =< 256) of
            true ->
            erlang:put({local, ?MODULE, 'N69628', textureSize}, 256);
            false ->
            case (erlang:get({local, ?MODULE, 'N69628', textureSize}) =< 512) of
            true ->
            erlang:put({local, ?MODULE, 'N69628', textureSize}, 512);
            false ->
            case (erlang:get({local, ?MODULE, 'N69628', textureSize}) =< 1024) of
            true ->
            erlang:put({local, ?MODULE, 'N69628', textureSize}, 1024);
            false -> ok
        end
        end
        end
        end
        end,
        erlang:get({local, ?MODULE, 'N69628', textureSize}).

getCellSize(This, CellSize) when is_integer(CellSize) ->
        erlang:put({local, ?MODULE, 'N69927', cellSize}, CellSize),
        case (erlang:get({local, ?MODULE, 'N69927', cellSize}) =< 16) of
            true ->
            erlang:put({local, ?MODULE, 'N69927', cellSize}, 16);
            false ->
            case (erlang:get({local, ?MODULE, 'N69927', cellSize}) =< 32) of
            true ->
            erlang:put({local, ?MODULE, 'N69927', cellSize}, 32);
            false ->
            case (erlang:get({local, ?MODULE, 'N69927', cellSize}) =< 64) of
            true ->
            erlang:put({local, ?MODULE, 'N69927', cellSize}, 64);
            false ->
            case (erlang:get({local, ?MODULE, 'N69927', cellSize}) =< 128) of
            true ->
            erlang:put({local, ?MODULE, 'N69927', cellSize}, 128);
            false ->
            case (erlang:get({local, ?MODULE, 'N69927', cellSize}) =< 256) of
            true ->
            erlang:put({local, ?MODULE, 'N69927', cellSize}, 256);
            false -> ok
        end
        end
        end
        end
        end,
        erlang:get({local, ?MODULE, 'N69927', cellSize}).

getYOffset(This) ->
        ((((erlang:get({This, scale}) - 1)) * erlang:get({This, cellSize}))).

