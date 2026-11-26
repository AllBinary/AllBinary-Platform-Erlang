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
% package org.allbinary.logic.visual.media

-module('MediaDataFactory').
-allbinary_package('org.allbinary.logic.visual.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MediaDataFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'AVI'}, 'MediaData':new("avi")),
    erlang:put({This, 'BMP'}, 'MediaData':new("bmp")),
    erlang:put({This, 'CEL'}, 'MediaData':new("cel")),
    erlang:put({This, 'FITS'}, 'MediaData':new("fits")),
    erlang:put({This, 'FLI'}, 'MediaData':new("fli")),
    erlang:put({This, 'GBR'}, 'MediaData':new("gbr")),
    erlang:put({This, 'GIF'}, 'MediaData':new("gif")),
    erlang:put({This, 'GIH'}, 'MediaData':new("gih")),
    erlang:put({This, 'JPG'}, 'MediaData':new("jpg")),
    erlang:put({This, 'PIX'}, 'MediaData':new("pix")),
    erlang:put({This, 'PNG'}, 'MediaData':new("png")),
    erlang:put({This, 'PNM'}, 'MediaData':new("pnm")),
    erlang:put({This, 'PSD'}, 'MediaData':new("psd")),
    erlang:put({This, 'PSP'}, 'MediaData':new("psp")),
    erlang:put({This, 'PS'}, 'MediaData':new("ps")),
    erlang:put({This, 'SGI'}, 'MediaData':new("SGI")),
    erlang:put({This, 'SWF'}, 'MediaData':new("swf")),
    erlang:put({This, 'TGA'}, 'MediaData':new("tga")),
    erlang:put({This, 'TIFF'}, 'MediaData':new("tiff")),
    erlang:put({This, 'WMF'}, 'MediaData':new("wmf")),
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
        erlang:get(allbinary_java:static_key('MediaDataFactory', instance)).

