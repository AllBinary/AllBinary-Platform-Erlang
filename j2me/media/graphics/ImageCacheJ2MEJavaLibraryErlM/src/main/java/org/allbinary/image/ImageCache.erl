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
% import javax.microedition.lcdui.Image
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
        (fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):putF(Target_N66413, (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):toString(Target_N66433) end)((fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):append(Target_N66440, (fun(Target_N66476) -> (erlang:get({Target_N66476, '$class'})):toString(Target_N66476, Key) end)('StringUtil':getInstance())) end)((fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):append(Target_N66447, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66600', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N66600', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N66600', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N66600', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):gc(Target_N66835) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66600', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            erlang:put({local, ?MODULE, 'N66600', widths}, erlang:get({This, widths})),
            case (erlang:get({This, nextIndex}) > (array:size(erlang:get({local, ?MODULE, 'N66600', widths})) - 1)) of
                true ->
                case (erlang:get({local, ?MODULE, 'N66600', foundIndex}) =:= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66600', foundIndex}, erlang:get({This, nextIndex})),
                    erlang:put({local, ?MODULE, 'N66600', widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({local, ?MODULE, 'N66600', widths}))),
                    erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                    erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                    false -> ok
                end,
                (fun(Target_N67211) -> (erlang:get({Target_N67211, '$class'})):add(Target_N67211, erlang:get({local, ?MODULE, 'N66600', image})) end)(array:get(erlang:get({local, ?MODULE, 'N66600', foundIndex}), erlang:get({This, listOfList})));
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66600', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
getWithKey(This, Key) ->
        erlang:put({local, ?MODULE, 'N67383', image}, (erlang:get({This, '$class'})):getImage(This, Key)),
        case (erlang:get({local, ?MODULE, 'N67383', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            ResourceUtil = 'ResourceUtil':getInstance(),
            ResourceInputStream = (erlang:get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, Key),
            case (ResourceInputStream =:= undefined) of
                true ->
                erlang:error({'RuntimeException', (fun(Target_N67640) -> (erlang:get({Target_N67640, '$class'})):toString(Target_N67640) end)((fun(Target_N67647) -> (erlang:get({Target_N67647, '$class'})):append(Target_N67647, (fun(Target_N67683) -> (erlang:get({Target_N67683, '$class'})):toString(Target_N67683, Key) end)('StringUtil':getInstance())) end)((fun(Target_N67654) -> (erlang:get({Target_N67654, '$class'})):append(Target_N67654, "Image resource is not available for key: ") end)('StringMaker':new())))});
                false -> ok
            end,
            try
                erlang:put({local, ?MODULE, 'N67383', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, ResourceInputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67801) -> (erlang:get({Target_N67801, '$class'})):put(Target_N67801, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N67861) -> (erlang:get({Target_N67861, '$class'})):putF(Target_N67861, (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):toString(Target_N67881) end)((fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):append(Target_N67888, (fun(Target_N67924) -> (erlang:get({Target_N67924, '$class'})):toString(Target_N67924, ResourceInputStream) end)('StringUtil':getInstance())) end)((fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):append(Target_N67895, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):gc(Target_N67990) end)(erlang:get({This, tsUtil})),
                (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):gc(Target_N68013) end)(erlang:get({This, tsUtil})),
                (fun(Target_N68036) -> (erlang:get({Target_N68036, '$class'})):putF(Target_N68036, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N67383', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, ResourceInputStream))
            end,
            case 'J2MEUtil':isHTML() of
                true ->
                ok;
                false ->
                (erlang:get({ResourceInputStream, '$class'})):close(ResourceInputStream)
            end,
            (fun(Target_N68246) -> (erlang:get({Target_N68246, '$class'})):put(Target_N68246, Key, erlang:get({local, ?MODULE, 'N67383', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67383', image}).

% throws Exception
loadImageForAnimation(This) ->
        ok.

progressEnded(This) ->
        ok.

runTask(This) ->
        ok.

isLazy(This) ->
        false.

