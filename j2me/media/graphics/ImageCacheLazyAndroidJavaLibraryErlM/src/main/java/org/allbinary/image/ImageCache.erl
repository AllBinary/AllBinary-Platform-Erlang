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
        erlang:put({local, ?MODULE, 'N66187', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N66187', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N66187', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N66187', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):gc(Target_N66422) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66187', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            case (erlang:get({local, ?MODULE, 'N66187', foundIndex}) =:= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N66187', foundIndex}, erlang:get({This, nextIndex})),
                erlang:put({This, widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({This, widths}))),
                erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                false -> ok
            end,
            (fun(Target_N66706) -> (erlang:get({Target_N66706, '$class'})):add(Target_N66706, erlang:get({local, ?MODULE, 'N66187', image})) end)(array:get(erlang:get({local, ?MODULE, 'N66187', foundIndex}), erlang:get({This, listOfList})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66187', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
get(This, Key) ->
        ResourceUtil = 'ResourceUtil':getInstance(),
        ResourceId = (erlang:get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Key),
        erlang:put({local, ?MODULE, 'N66875', image}, (erlang:get({This, '$class'})):getImage(This, ResourceId)),
        case (erlang:get({local, ?MODULE, 'N66875', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            InputStream = undefined,
            try
                (fun(Target_N67144) -> (erlang:get({Target_N67144, '$class'})):putF(Target_N67144, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66875', image}, (erlang:get({This, '$class'})):createImage(This, Key, InputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67267) -> (erlang:get({Target_N67267, '$class'})):put(Target_N67267, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N67327) -> (erlang:get({Target_N67327, '$class'})):putF(Target_N67327, (fun(Target_N67347) -> (erlang:get({Target_N67347, '$class'})):toString(Target_N67347) end)((fun(Target_N67354) -> (erlang:get({Target_N67354, '$class'})):append(Target_N67354, (erlang:get({InputStream, '$class'})):toString(InputStream)) end)((fun(Target_N67361) -> (erlang:get({Target_N67361, '$class'})):append(Target_N67361, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):gc(Target_N67437) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):gc(Target_N67460) end)(erlang:get({This, tsUtil})),
                (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):putF(Target_N67483, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N66875', image}, (erlang:get({This, '$class'})):createImage(This, Key, InputStream))
            end,
            (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):put(Target_N67643, ResourceId, erlang:get({local, ?MODULE, 'N66875', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66875', image}).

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
        (fun(Target_N68053) -> (erlang:get({Target_N68053, '$class'})):putF(Target_N68053, (fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):toString(Target_N68073) end)((fun(Target_N68080) -> (erlang:get({Target_N68080, '$class'})):append(Target_N68080, (fun(Target_N68116) -> (erlang:get({Target_N68116, '$class'})):toString(Target_N68116, Key) end)('StringUtil':getInstance())) end)((fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):append(Target_N68087, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImage(This, Key, InputStream) ->
        'Image':createImageLater(Key, (-1), (-1)).

isLazy(This) ->
        erlang:error({'RuntimeException'}).

