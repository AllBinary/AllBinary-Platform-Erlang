% Generated Code Do Not Modify
% package org.allbinary.logic.visual.media
% import javax.imageio.ImageIO

-module('MediaIOUtil').
-allbinary_package('org.allbinary.logic.visual.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MediaIOUtil':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('MediaIOUtil', instance)).

getReaderFormatNames(This) ->
        'ImageIO':getReaderFormatNames().

getWriterFormatNames(This) ->
        'ImageIO':getWriterFormatNames().

