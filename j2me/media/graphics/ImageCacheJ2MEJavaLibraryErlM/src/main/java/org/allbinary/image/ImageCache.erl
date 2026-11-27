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
% import org.allbinary.J2MEUtil
% import org.allbinary.TsUtil
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.system.Memory

-module('ImageCache').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageCacheBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageCacheBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_IMAGE_CACHE'}, 'ImageCache':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ImageCacheBase':'$init'(This),
    init_fields(This),
        ok.

addListener(This, Renderer) ->
        ok.

getIndex(This, Key) ->
        try
        GdResources = 'GDResources':getInstance(),
        ResourceStringArray = erlang:get({GdResources, resourceStringArray}),
        Size = array:size(ResourceStringArray),
        lists:foreach(fun(Index) ->
            case (array:get(Index, ResourceStringArray) =:= Key) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):putF(Target_N66414, (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):toString(Target_N66434) end)((fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):append(Target_N66441, (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):toString(Target_N66477, Key) end)('StringUtil':getInstance())) end)((fun(Target_N66448) -> (erlang:get({Target_N66448, '$class'})):append(Target_N66448, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66601', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N66601', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N66601', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N66601', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N66837) -> (erlang:get({Target_N66837, '$class'})):gc(Target_N66837) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66601', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            erlang:put({local, ?MODULE, 'N66601', widths}, erlang:get({This, widths})),
            case (erlang:get({This, nextIndex}) > (array:size(erlang:get({local, ?MODULE, 'N66601', widths})) - 1)) of
                true ->
                case (erlang:get({local, ?MODULE, 'N66601', foundIndex}) =:= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66601', foundIndex}, erlang:get({This, nextIndex})),
                    erlang:put({local, ?MODULE, 'N66601', widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({local, ?MODULE, 'N66601', widths}))),
                    erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                    erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                    false -> ok
                end,
                (fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):add(Target_N67213, erlang:get({local, ?MODULE, 'N66601', image})) end)(array:get(erlang:get({local, ?MODULE, 'N66601', foundIndex}), erlang:get({This, listOfList})));
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66601', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
getWithKey(This, Key) ->
        erlang:put({local, ?MODULE, 'N67386', image}, (erlang:get({This, '$class'})):getImage(This, Key)),
        case (erlang:get({local, ?MODULE, 'N67386', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            ResourceUtil = 'ResourceUtil':getInstance(),
            ResourceInputStream = (erlang:get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, Key),
            case (ResourceInputStream =:= undefined) of
                true ->
                erlang:error({'RuntimeException', (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):toString(Target_N67644) end)((fun(Target_N67651) -> (erlang:get({Target_N67651, '$class'})):append(Target_N67651, (fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):toString(Target_N67687, Key) end)('StringUtil':getInstance())) end)((fun(Target_N67658) -> (erlang:get({Target_N67658, '$class'})):append(Target_N67658, "Image resource is not available for key: ") end)('StringMaker':new())))});
                false -> ok
            end,
            try
                erlang:put({local, ?MODULE, 'N67386', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, ResourceInputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67805) -> (erlang:get({Target_N67805, '$class'})):put(Target_N67805, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N67865) -> (erlang:get({Target_N67865, '$class'})):putF(Target_N67865, (fun(Target_N67885) -> (erlang:get({Target_N67885, '$class'})):toString(Target_N67885) end)((fun(Target_N67892) -> (erlang:get({Target_N67892, '$class'})):append(Target_N67892, (fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):toString(Target_N67928, ResourceInputStream) end)('StringUtil':getInstance())) end)((fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):append(Target_N67899, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67994) -> (erlang:get({Target_N67994, '$class'})):gc(Target_N67994) end)(erlang:get({This, tsUtil})),
                (fun(Target_N68017) -> (erlang:get({Target_N68017, '$class'})):gc(Target_N68017) end)(erlang:get({This, tsUtil})),
                (fun(Target_N68040) -> (erlang:get({Target_N68040, '$class'})):putF(Target_N68040, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N67386', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, ResourceInputStream))
            end,
            case 'J2MEUtil':isHTML() of
                true ->
                ok;
                false ->
                (erlang:get({ResourceInputStream, '$class'})):close(ResourceInputStream)
            end,
            (fun(Target_N68250) -> (erlang:get({Target_N68250, '$class'})):put(Target_N68250, Key, erlang:get({local, ?MODULE, 'N67386', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67386', image}).

% throws Exception
loadImageForAnimation(This) ->
        ok.

progressEnded(This) ->
        ok.

runTask(This) ->
        ok.

isLazy(This) ->
        false.

