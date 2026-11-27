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
% package org.allbinary.image
% import java.io.InputStream
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('ImageCacheBase').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, imageFactory}, 'ImageFactory':getInstance()),
    erlang:put({This, hashtable}, (fun(Target_N65983) -> (erlang:get({Target_N65983, '$class'})):createHashtable(Target_N65983) end)('StdUtil':getInstance())),
    erlang:put({This, 'SIZE'}, 128),
    erlang:put({This, widths}, array:new(erlang:get({This, 'SIZE'}), {default, 0})),
    erlang:put({This, heights}, array:new(erlang:get({This, 'SIZE'}), {default, 0})),
    erlang:put({This, listOfList}, array:new(erlang:get({This, 'SIZE'}), {default, undefined})),
    erlang:put({This, availableListOfList}, array:new(erlang:get({This, 'SIZE'}), {default, undefined})),
    erlang:put({This, volume}, 0),
    erlang:put({This, nextIndex}, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        lists:foreach(fun(Index) ->
            erlang:put({This, listOfList}, array:set(Index, 'BasicArrayListD':new(), erlang:get({This, listOfList})))
        end, lists:seq((array:size(erlang:get({This, listOfList})) - 1), 0, -1)),
        lists:foreach(fun(Index) ->
            erlang:put({This, availableListOfList}, array:set(Index, 'BasicArrayListD':new(), erlang:get({This, availableListOfList})))
        end, lists:seq((array:size(erlang:get({This, availableListOfList})) - 1), 0, -1)).

getImage(This, ResourceId) ->
        try
        ImageCanBeNull = (fun(Target_N66731) -> (erlang:get({Target_N66731, '$class'})):get(Target_N66731, ResourceId) end)(erlang:get({This, hashtable})),
        case (ImageCanBeNull =:= undefined) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))});
            false -> ok
        end,
        ImageCanBeNull
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

releaseAll(This) ->
        lists:foreach(fun(Index) ->
            (fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):clear(Target_N66918) end)(array:get(Index, erlang:get({This, availableListOfList}))),
            (fun(Target_N66953) -> (erlang:get({Target_N66953, '$class'})):addAllList(Target_N66953, array:get(Index, erlang:get({This, listOfList}))) end)(array:get(Index, erlang:get({This, availableListOfList})))
        end, lists:seq((array:size(erlang:get({This, listOfList})) - 1), 0, -1)),
        (fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):putF(Target_N67100, (fun(Target_N67120) -> (erlang:get({Target_N67120, '$class'})):toString(Target_N67120) end)((fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):append(Target_N67127, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):append(Target_N67134, "ImageCache: ") end)('StringMaker':new()))), This, "releaseAll") end)(erlang:get({This, logUtil})).

getIndexWH(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        try
        erlang:put({local, ?MODULE, 'N67204', foundIndex}, (-1)),
        Size = array:size(erlang:get({This, widths})),
        lists:foreach(fun(Index) ->
            case ((array:get(Index, erlang:get({This, widths})) =:= Width) andalso (array:get(Index, erlang:get({This, heights})) =:= Height)) of
                true ->
                erlang:put({local, ?MODULE, 'N67204', foundIndex}, Index),
                throw({'$return', erlang:get({local, ?MODULE, 'N67204', foundIndex})});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67204', foundIndex})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getFromAvailable(This, FoundIndex, Width, Height) when is_integer(FoundIndex), is_integer(Width), is_integer(Height) ->
        try
        case (FoundIndex =/= (-1)) of
            true ->
            case ((fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):size(Target_N67603) end)(array:get(FoundIndex, erlang:get({This, availableListOfList}))) > 0) of
                true ->
                List = array:get(FoundIndex, erlang:get({This, availableListOfList})),
                throw({'$return', (erlang:get({List, '$class'})):removeAt(List, ((erlang:get({List, '$class'})):size(List) - 1))});
                false -> ok
            end;
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:error({'RuntimeException'}).

% throws Exception
getWithKey(This, Key) ->
        erlang:error({'RuntimeException'}).

% throws Exception
createImage(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        (fun(Target_N68096) -> (erlang:get({Target_N68096, '$class'})):createImage(Target_N68096, Caller, Width, Height) end)(erlang:get({This, imageFactory})).

% throws Exception
createImageFromInputStream(This, Key, InputStream) ->
        (fun(Target_N68255) -> (erlang:get({Target_N68255, '$class'})):createImageFromInputStream(Target_N68255, Key, InputStream) end)(erlang:get({This, imageFactory})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            Width = array:get(Index, erlang:get({This, widths})),
            Height = array:get(Index, erlang:get({This, heights})),
            Total = (fun(Target_N68565) -> (erlang:get({Target_N68565, '$class'})):size(Target_N68565) end)(array:get(Index, erlang:get({This, listOfList}))),
            TotalAvailable = (fun(Target_N68626) -> (erlang:get({Target_N68626, '$class'})):size(Target_N68626) end)(array:get(Index, erlang:get({This, availableListOfList}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " w: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Width),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " h: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Height),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'TOTAL_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Total),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " available: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, TotalAvailable)
        end, lists:seq((erlang:get({This, nextIndex}) - 1), 0, -1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getHashtableP(This) ->
        erlang:get({This, hashtable}).

init(This, Image) ->
        ok.

initProgress(This) ->
        ok.

