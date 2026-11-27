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
    erlang:put({?MODULE, 'NULL_IMAGE_CACHE'}, 'ImageCache':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, systemWrapper}, 'ABSystemWrapper':getInstance()),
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
        (fun(Target_N66436) -> (erlang:get({Target_N66436, '$class'})):putF(Target_N66436, (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):toString(Target_N66456) end)((fun(Target_N66463) -> (erlang:get({Target_N66463, '$class'})):append(Target_N66463, (fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):toString(Target_N66499, Key) end)('StringUtil':getInstance())) end)((fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):append(Target_N66470, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66623', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N66623', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N66623', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N66623', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):gc(Target_N66859) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66623', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            case (erlang:get({local, ?MODULE, 'N66623', foundIndex}) =:= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N66623', foundIndex}, erlang:get({This, nextIndex})),
                erlang:put({This, widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({This, widths}))),
                erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                false -> ok
            end,
            (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):add(Target_N67143, erlang:get({local, ?MODULE, 'N66623', image})) end)(array:get(erlang:get({local, ?MODULE, 'N66623', foundIndex}), erlang:get({This, listOfList})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66623', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
getWithKey(This, Key) ->
        ResourceUtil = 'ResourceUtil':getInstance(),
        ResourceId = (erlang:get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Key),
        erlang:put({local, ?MODULE, 'N67313', image}, (erlang:get({This, '$class'})):getImage(This, ResourceId)),
        case (erlang:get({local, ?MODULE, 'N67313', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            InputStream = (erlang:get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, Key),
            try
                (fun(Target_N67615) -> (erlang:get({Target_N67615, '$class'})):putF(Target_N67615, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N67313', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):put(Target_N67738, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):putF(Target_N67798, (fun(Target_N67818) -> (erlang:get({Target_N67818, '$class'})):toString(Target_N67818) end)((fun(Target_N67825) -> (erlang:get({Target_N67825, '$class'})):append(Target_N67825, (fun(Target_N67861) -> (erlang:get({Target_N67861, '$class'})):toString(Target_N67861, InputStream) end)('StringUtil':getInstance())) end)((fun(Target_N67832) -> (erlang:get({Target_N67832, '$class'})):append(Target_N67832, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67927) -> (erlang:get({Target_N67927, '$class'})):gc(Target_N67927) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67950) -> (erlang:get({Target_N67950, '$class'})):gc(Target_N67950) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67973) -> (erlang:get({Target_N67973, '$class'})):putF(Target_N67973, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N67313', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            end,
            (erlang:get({InputStream, '$class'})):close(InputStream),
            (fun(Target_N68153) -> (erlang:get({Target_N68153, '$class'})):put(Target_N68153, ResourceId, erlang:get({local, ?MODULE, 'N67313', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67313', image}).

runTask(This) ->
        ok.

isLazy(This) ->
        false.

