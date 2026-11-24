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
% import org.allbinary.TsUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.system.Memory

-module('ImageCache').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageCacheBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageCacheBase', Function, Arguments).

static_init() ->
    put({?MODULE, 'NULL_IMAGE_CACHE'}, 'ImageCache':new()),
    ok.

init_fields(This) ->
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, systemWrapper}, 'ABSystemWrapper':getInstance()),
    put({This, tsUtil}, 'TsUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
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
        ResourceStringArray = get({GdResources, resourceStringArray}),
        Size = array:size(ResourceStringArray),
        lists:foreach(fun(Index) ->
            case (array:get(Index, ResourceStringArray) =:= Key) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N66455) -> (get({Target_N66455, '$class'})):toString(Target_N66455) end)((fun(Target_N66462) -> (get({Target_N66462, '$class'})):append(Target_N66462, (fun(Target_N66498) -> (get({Target_N66498, '$class'})):toString(Target_N66498, Key) end)('StringUtil':getInstance())) end)((fun(Target_N66469) -> (get({Target_N66469, '$class'})):append(Target_N66469, "unable to find key: ") end)('StringMaker':new()))), This, get({get({This, commonStrings}), 'RUN'})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        put({local, foundIndex}, (get({This, '$class'})):getIndexWH(This, Width, Height)),
        put({local, image}, (get({This, '$class'})):getFromAvailable(This, get({local, foundIndex}), Width, Height)),
        case (get({local, image}) =:= get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            put({This, volume}, (get({This, volume}) + (Width * Height))),
            case (get({This, volume}) > 32000) of
                true ->
                (get({get({This, tsUtil}), '$class'})):gc(get({This, tsUtil})),
                put({This, volume}, 0);
                false -> ok
            end,
            put({local, image}, (get({This, '$class'})):createImage(This, Caller, Width, Height)),
            case (get({local, foundIndex}) =:= (-1)) of
                true ->
                put({local, foundIndex}, get({This, nextIndex})),
                put({This, widths}, array:set(get({This, nextIndex}), Width, get({This, widths}))),
                put({This, heights}, array:set(get({This, nextIndex}), Height, get({This, heights}))),
                put({This, nextIndex}, get({This, nextIndex}) + 1);
                false -> ok
            end,
            (fun(Target_N67141) -> (get({Target_N67141, '$class'})):add(Target_N67141, get({local, image})) end)(array:get(get({local, foundIndex}), get({This, listOfList})));
            false -> ok
        end,
        get({local, image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
getWithKey(This, Key) ->
        ResourceUtil = 'ResourceUtil':getInstance(),
        ResourceId = (get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Key),
        put({local, image}, (get({This, '$class'})):getImage(This, ResourceId)),
        case (get({local, image}) =:= get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            InputStream = (get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, Key),
            try
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), 'Memory':getInfo(), This, get({get({This, commonStrings}), 'GET'})),
                put({local, image}, (get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Exception: Trying Again After GC", This, get({get({This, commonStrings}), 'GET'}), E),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N67814) -> (get({Target_N67814, '$class'})):toString(Target_N67814) end)((fun(Target_N67821) -> (get({Target_N67821, '$class'})):append(Target_N67821, (fun(Target_N67857) -> (get({Target_N67857, '$class'})):toString(Target_N67857, InputStream) end)('StringUtil':getInstance())) end)((fun(Target_N67828) -> (get({Target_N67828, '$class'})):append(Target_N67828, "InputStream: ") end)('StringMaker':new()))), This, get({get({This, commonStrings}), 'GET'})),
                (get({get({This, tsUtil}), '$class'})):gc(get({This, tsUtil})),
                (get({get({This, tsUtil}), '$class'})):gc(get({This, tsUtil})),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), 'Memory':getInfo(), This, get({get({This, commonStrings}), 'GET'})),
                timer:sleep(100),
                put({local, image}, (get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            end,
            (get({InputStream, '$class'})):close(InputStream),
            (get({get({This, hashtable}), '$class'})):put(get({This, hashtable}), ResourceId, get({local, image}));
            false -> ok
        end,
        get({local, image}).

runTask(This) ->
        ok.

isLazy(This) ->
        false.

