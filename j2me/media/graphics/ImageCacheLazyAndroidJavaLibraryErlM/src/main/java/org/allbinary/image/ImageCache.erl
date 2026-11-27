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
% import org.allbinary.logic.communication.log.LogUtil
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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66188', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N66188', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N66188', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N66188', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):gc(Target_N66424) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66188', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            case (erlang:get({local, ?MODULE, 'N66188', foundIndex}) =:= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N66188', foundIndex}, erlang:get({This, nextIndex})),
                erlang:put({This, widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({This, widths}))),
                erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                false -> ok
            end,
            (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):add(Target_N66708, erlang:get({local, ?MODULE, 'N66188', image})) end)(array:get(erlang:get({local, ?MODULE, 'N66188', foundIndex}), erlang:get({This, listOfList})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66188', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
get(This, Key) ->
        ResourceUtil = 'ResourceUtil':getInstance(),
        ResourceId = (erlang:get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Key),
        erlang:put({local, ?MODULE, 'N66878', image}, (erlang:get({This, '$class'})):getImage(This, ResourceId)),
        case (erlang:get({local, ?MODULE, 'N66878', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            InputStream = undefined,
            try
                (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):putF(Target_N67148, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66878', image}, (erlang:get({This, '$class'})):createImage(This, Key, InputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67271) -> (erlang:get({Target_N67271, '$class'})):put(Target_N67271, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N67331) -> (erlang:get({Target_N67331, '$class'})):putF(Target_N67331, (fun(Target_N67351) -> (erlang:get({Target_N67351, '$class'})):toString(Target_N67351) end)((fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):append(Target_N67358, (erlang:get({InputStream, '$class'})):toString(InputStream)) end)((fun(Target_N67365) -> (erlang:get({Target_N67365, '$class'})):append(Target_N67365, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):gc(Target_N67441) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):gc(Target_N67464) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67487) -> (erlang:get({Target_N67487, '$class'})):putF(Target_N67487, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N66878', image}, (erlang:get({This, '$class'})):createImage(This, Key, InputStream))
            end,
            (fun(Target_N67647) -> (erlang:get({Target_N67647, '$class'})):put(Target_N67647, ResourceId, erlang:get({local, ?MODULE, 'N66878', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66878', image}).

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
        (fun(Target_N68058) -> (erlang:get({Target_N68058, '$class'})):putF(Target_N68058, (fun(Target_N68078) -> (erlang:get({Target_N68078, '$class'})):toString(Target_N68078) end)((fun(Target_N68085) -> (erlang:get({Target_N68085, '$class'})):append(Target_N68085, (fun(Target_N68121) -> (erlang:get({Target_N68121, '$class'})):toString(Target_N68121, Key) end)('StringUtil':getInstance())) end)((fun(Target_N68092) -> (erlang:get({Target_N68092, '$class'})):append(Target_N68092, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImage(This, Key, InputStream) ->
        'MidpImage':createImageLater(Key, (-1), (-1)).

isLazy(This) ->
        erlang:error({'RuntimeException'}).

