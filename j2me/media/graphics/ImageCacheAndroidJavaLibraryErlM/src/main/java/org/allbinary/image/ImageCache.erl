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
        (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):putF(Target_N66435, (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):toString(Target_N66455) end)((fun(Target_N66462) -> (erlang:get({Target_N66462, '$class'})):append(Target_N66462, (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):toString(Target_N66498, Key) end)('StringUtil':getInstance())) end)((fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):append(Target_N66469, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66622', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N66622', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N66622', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N66622', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):gc(Target_N66857) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66622', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            case (erlang:get({local, ?MODULE, 'N66622', foundIndex}) =:= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N66622', foundIndex}, erlang:get({This, nextIndex})),
                erlang:put({This, widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({This, widths}))),
                erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                false -> ok
            end,
            (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):add(Target_N67141, erlang:get({local, ?MODULE, 'N66622', image})) end)(array:get(erlang:get({local, ?MODULE, 'N66622', foundIndex}), erlang:get({This, listOfList})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66622', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
getWithKey(This, Key) ->
        ResourceUtil = 'ResourceUtil':getInstance(),
        ResourceId = (erlang:get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Key),
        erlang:put({local, ?MODULE, 'N67310', image}, (erlang:get({This, '$class'})):getImage(This, ResourceId)),
        case (erlang:get({local, ?MODULE, 'N67310', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            InputStream = (erlang:get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, Key),
            try
                (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):putF(Target_N67611, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N67310', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67734) -> (erlang:get({Target_N67734, '$class'})):put(Target_N67734, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N67794) -> (erlang:get({Target_N67794, '$class'})):putF(Target_N67794, (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):toString(Target_N67814) end)((fun(Target_N67821) -> (erlang:get({Target_N67821, '$class'})):append(Target_N67821, (fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):toString(Target_N67857, InputStream) end)('StringUtil':getInstance())) end)((fun(Target_N67828) -> (erlang:get({Target_N67828, '$class'})):append(Target_N67828, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67923) -> (erlang:get({Target_N67923, '$class'})):gc(Target_N67923) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67946) -> (erlang:get({Target_N67946, '$class'})):gc(Target_N67946) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):putF(Target_N67969, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N67310', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            end,
            (erlang:get({InputStream, '$class'})):close(InputStream),
            (fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):put(Target_N68149, ResourceId, erlang:get({local, ?MODULE, 'N67310', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67310', image}).

runTask(This) ->
        ok.

isLazy(This) ->
        false.

