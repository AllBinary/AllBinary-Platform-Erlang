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
% package org.allbinary.image.gui
% import java.awt.image.BufferedImage
% import java.io.File
% import javax.swing.DefaultListModel
% import javax.swing.ImageIcon
% import javax.swing.Icon
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.ImageUnifierCell
% import org.allbinary.media.image.ImageUnifierProperties
% import org.allbinary.media.image.ImageUnifierUtil
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.ImagesRatioUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.KeyAdapter
% import java.awt.event.KeyEvent
% import java.beans.PropertyChangeEvent
% import java.beans.PropertyChangeListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('ImageUnifierJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageProcessorInputCompositeInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['ImageProcessorInputCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
    erlang:put({This, imagesRatioUtil}, 'ImagesRatioUtil':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, icon, undefined),
    allbinary_java:init_field(This, imageUnifierProperties, undefined),
    allbinary_java:init_field(This, result, undefined),
    erlang:put({This, isImageFillIn}, true),
    allbinary_java:init_field(This, avgRatioJTextField, undefined),
    allbinary_java:init_field(This, cellHeightJTextField, undefined),
    allbinary_java:init_field(This, cellRatioJTextField, undefined),
    allbinary_java:init_field(This, cellWidthJTextField, undefined),
    allbinary_java:init_field(This, columnsJTextField, undefined),
    allbinary_java:init_field(This, downJButton, undefined),
    allbinary_java:init_field(This, fudgeItJButton, undefined),
    allbinary_java:init_field(This, imageJList, undefined),
    allbinary_java:init_field(This, jButton1, undefined),
    allbinary_java:init_field(This, jButton2, undefined),
    allbinary_java:init_field(This, jButtonOrder, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jScrollPane1, undefined),
    allbinary_java:init_field(This, jScrollPane2, undefined),
    allbinary_java:init_field(This, rowsJTextField, undefined),
    allbinary_java:init_field(This, upJButton, undefined),
    ok.


new(ImageProcessorInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (erlang:get({This, '$class'})):setImageProcessorInput(This, ImageProcessorInput).

init(This) ->
        try
            ImageProcessorInput = (erlang:get({This, '$class'})):getImageProcessorInput(This),
            BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
            erlang:put({This, icon}, array:new(array:size(BufferedImageArray), {default, undefined})),
            DefaultListModel = 'DefaultListModel':new(),
            lists:foreach(fun(Index) ->
                Width = (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):getWidth(Target_N67190) end)(array:get(Index, BufferedImageArray)),
                Height = (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):getHeight(Target_N67248) end)(array:get(Index, BufferedImageArray)),
                NewWidth = 52,
                OldRatio = (Width / Height),
                NewHeight = trunc(((float(NewWidth) / OldRatio))),
                IconBufferedImage = (fun(Target_N67454) -> (erlang:get({Target_N67454, '$class'})):createBufferedImage(Target_N67454, array:get(Index, BufferedImageArray), NewWidth, NewHeight, true) end)('ImageUtil':getInstance()),
                erlang:put({This, icon}, array:set(Index, 'ImageIconUnique':new(IconBufferedImage, Index), erlang:get({This, icon}))),
                (erlang:get({DefaultListModel, '$class'})):addElement(DefaultListModel, array:get(Index, erlang:get({This, icon})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            (fun(Target_N67723) -> (erlang:get({Target_N67723, '$class'})):setModel(Target_N67723, DefaultListModel) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateOnPropertiesChange(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67784) -> (erlang:get({Target_N67784, '$class'})):put(Target_N67784, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

updateImage(This) ->
        try
            BufferedImageArray = (fun(Target_N67929) -> (erlang:get({Target_N67929, '$class'})):getBufferedImageArray(Target_N67929) end)((erlang:get({This, '$class'})):getImageProcessorInput(This)),
            erlang:put({local, ?MODULE, 'N67895', tempBufferedImageArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
            lists:foreach(fun(Index) ->
                IndexedImageIcon = (fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):getElementAt(Target_N68072, Index) end)((fun(Target_N68079) -> (erlang:get({Target_N68079, '$class'})):getModel(Target_N68079) end)(erlang:get({This, imageJList}))),
                BufferedImage = (fun(Target_N68153) -> (erlang:get({Target_N68153, '$class'})):createBufferedImage(Target_N68153, array:get((erlang:get({IndexedImageIcon, '$class'})):getId(IndexedImageIcon), BufferedImageArray), (fun(Target_N68206) -> (erlang:get({Target_N68206, '$class'})):getWidth(Target_N68206) end)((fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):getImageUnifierCell(Target_N68213) end)(erlang:get({This, imageUnifierProperties}))), (fun(Target_N68233) -> (erlang:get({Target_N68233, '$class'})):getHeight(Target_N68233) end)((fun(Target_N68240) -> (erlang:get({Target_N68240, '$class'})):getImageUnifierCell(Target_N68240) end)(erlang:get({This, imageUnifierProperties}))), false) end)('ImageUtil':getInstance()),
                erlang:put({local, ?MODULE, 'N67895', tempBufferedImageArray}, array:set(Index, BufferedImage, erlang:get({local, ?MODULE, 'N67895', tempBufferedImageArray})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            TotalImages = ((fun(Target_N68408) -> (erlang:get({Target_N68408, '$class'})):getRows(Target_N68408) end)(erlang:get({This, imageUnifierProperties})) * (fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):getColumns(Target_N68427) end)(erlang:get({This, imageUnifierProperties}))),
            AverageRatio = (fun(Target_N68470) -> (erlang:get({Target_N68470, '$class'})):getAverage(Target_N68470, erlang:get({local, ?MODULE, 'N67895', tempBufferedImageArray}), TotalImages) end)(erlang:get({This, imagesRatioUtil})),
            erlang:put({local, ?MODULE, 'N67895', averageRatioString}, (erlang:get({AverageRatio, '$class'})):toString(AverageRatio)),
            case (string:length(erlang:get({local, ?MODULE, 'N67895', averageRatioString})) > 4) of
                true ->
                erlang:put({local, ?MODULE, 'N67895', averageRatioString}, string:slice(erlang:get({local, ?MODULE, 'N67895', averageRatioString}), 0, (4) - (0)));
                false -> ok
            end,
            (fun(Target_N68661) -> (erlang:get({Target_N68661, '$class'})):setText(Target_N68661, erlang:get({local, ?MODULE, 'N67895', averageRatioString})) end)(erlang:get({This, avgRatioJTextField})),
            (fun(Target_N68695) -> (erlang:get({Target_N68695, '$class'})):setEnabled(Target_N68695, false) end)(erlang:get({This, fudgeItJButton})),
            case (not (fun(Target_N68733) -> (erlang:get({Target_N68733, '$class'})):isEqual(Target_N68733, erlang:get({local, ?MODULE, 'N67895', tempBufferedImageArray}), TotalImages) end)(erlang:get({This, imagesRatioUtil}))) of
                true ->
                case erlang:get({This, isImageFillIn}) of
                    true ->
                    (fun(Target_N68799) -> (erlang:get({Target_N68799, '$class'})):setEnabled(Target_N68799, true) end)(erlang:get({This, fudgeItJButton}));
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({This, '$class'})):updateImage(This, erlang:get({local, ?MODULE, 'N67895', tempBufferedImageArray}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68877) -> (erlang:get({Target_N68877, '$class'})):put(Target_N68877, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateImage", E) end)(erlang:get({This, logUtil}))
        end.

updateImageWithFudgedImages(This) ->
        try
            BufferedImageArray = (fun(Target_N69007) -> (erlang:get({Target_N69007, '$class'})):getBufferedImageArray(Target_N69007) end)((erlang:get({This, '$class'})):getImageProcessorInput(This)),
            erlang:put({local, ?MODULE, 'N68973', tempBufferedImageArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
            lists:foreach(fun(Index) ->
                IndexedImageIcon = (fun(Target_N69150) -> (erlang:get({Target_N69150, '$class'})):getElementAt(Target_N69150, Index) end)((fun(Target_N69157) -> (erlang:get({Target_N69157, '$class'})):getModel(Target_N69157) end)(erlang:get({This, imageJList}))),
                BufferedImage = (fun(Target_N69231) -> (erlang:get({Target_N69231, '$class'})):createBufferedImage(Target_N69231, array:get((erlang:get({IndexedImageIcon, '$class'})):getId(IndexedImageIcon), BufferedImageArray), (fun(Target_N69284) -> (erlang:get({Target_N69284, '$class'})):getWidth(Target_N69284) end)((fun(Target_N69291) -> (erlang:get({Target_N69291, '$class'})):getImageUnifierCell(Target_N69291) end)(erlang:get({This, imageUnifierProperties}))), (fun(Target_N69311) -> (erlang:get({Target_N69311, '$class'})):getHeight(Target_N69311) end)((fun(Target_N69318) -> (erlang:get({Target_N69318, '$class'})):getImageUnifierCell(Target_N69318) end)(erlang:get({This, imageUnifierProperties}))), false) end)('ImageUtil':getInstance()),
                erlang:put({local, ?MODULE, 'N68973', tempBufferedImageArray}, array:set(Index, BufferedImage, erlang:get({local, ?MODULE, 'N68973', tempBufferedImageArray})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            TotalImages = ((fun(Target_N69493) -> (erlang:get({Target_N69493, '$class'})):getRows(Target_N69493) end)(erlang:get({This, imageUnifierProperties})) * (fun(Target_N69512) -> (erlang:get({Target_N69512, '$class'})):getColumns(Target_N69512) end)(erlang:get({This, imageUnifierProperties}))),
            AverageRatio = (fun(Target_N69562) -> (erlang:get({Target_N69562, '$class'})):getAverage(Target_N69562, erlang:get({local, ?MODULE, 'N68973', tempBufferedImageArray}), TotalImages) end)(erlang:get({This, imagesRatioUtil})),
            FudgedBufferedImageArray = (fun(Target_N69630) -> (erlang:get({Target_N69630, '$class'})):fudge(Target_N69630, erlang:get({local, ?MODULE, 'N68973', tempBufferedImageArray}), TotalImages, AverageRatio) end)(erlang:get({This, imagesRatioUtil})),
            (erlang:get({This, '$class'})):updateImage(This, FudgedBufferedImageArray)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69735) -> (erlang:get({Target_N69735, '$class'})):put(Target_N69735, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateImageWithFudgedImages", E) end)(erlang:get({This, logUtil}))
        end.

updateImage(This, TempBufferedImageArray) when (is_tuple(TempBufferedImageArray) orelse TempBufferedImageArray =:= undefined) ->
        erlang:put({This, result}, (fun(Target_N69857) -> (erlang:get({Target_N69857, '$class'})):getImage(Target_N69857, TempBufferedImageArray, erlang:get({This, imageUnifierProperties})) end)('ImageUnifierUtil':getInstance())),
        Image = 'ImageIcon':new(erlang:get({This, result})),
        Label = 'JLabel':new(Image),
        (fun(Target_N70025) -> (erlang:get({Target_N70025, '$class'})):add(Target_N70025, Label) end)((fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):getViewport(Target_N70032) end)(erlang:get({This, jScrollPane2}))),
        (erlang:get({This, '$class'})):updateUI(This);
updateImage(This, Argument1) ->
    'JPanel':updateImage(This, Argument1).

updateOnPropertiesChange(This) ->
        case (((((fun(Target_N70155) -> (erlang:get({Target_N70155, '$class'})):length(Target_N70155) end)((fun(Target_N70162) -> (erlang:get({Target_N70162, '$class'})):getText(Target_N70162) end)(erlang:get({This, rowsJTextField}))) > 0) andalso ((fun(Target_N70191) -> (erlang:get({Target_N70191, '$class'})):length(Target_N70191) end)((fun(Target_N70198) -> (erlang:get({Target_N70198, '$class'})):getText(Target_N70198) end)(erlang:get({This, columnsJTextField}))) > 0)) andalso ((fun(Target_N70228) -> (erlang:get({Target_N70228, '$class'})):length(Target_N70228) end)((fun(Target_N70235) -> (erlang:get({Target_N70235, '$class'})):getText(Target_N70235) end)(erlang:get({This, cellWidthJTextField}))) > 0)) andalso ((fun(Target_N70265) -> (erlang:get({Target_N70265, '$class'})):length(Target_N70265) end)((fun(Target_N70272) -> (erlang:get({Target_N70272, '$class'})):getText(Target_N70272) end)(erlang:get({This, cellHeightJTextField}))) > 0)) of
            true ->
            erlang:put({This, imageUnifierProperties}, 'ImageUnifierProperties':new()),
            (fun(Target_N70338) -> (erlang:get({Target_N70338, '$class'})):setRows(Target_N70338, (fun(Target_N70371) -> (erlang:get({Target_N70371, '$class'})):getText(Target_N70371) end)(erlang:get({This, rowsJTextField}))) end)(erlang:get({This, imageUnifierProperties})),
            (fun(Target_N70398) -> (erlang:get({Target_N70398, '$class'})):setColumns(Target_N70398, (fun(Target_N70431) -> (erlang:get({Target_N70431, '$class'})):getText(Target_N70431) end)(erlang:get({This, columnsJTextField}))) end)(erlang:get({This, imageUnifierProperties})),
            ImageUnifierCell = 'ImageUnifierCell':new((fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):getText(Target_N70499) end)(erlang:get({This, cellWidthJTextField})), (fun(Target_N70533) -> (erlang:get({Target_N70533, '$class'})):getText(Target_N70533) end)(erlang:get({This, cellHeightJTextField}))),
            (fun(Target_N70575) -> (erlang:get({Target_N70575, '$class'})):setImageUnifierCell(Target_N70575, ImageUnifierCell) end)(erlang:get({This, imageUnifierProperties})),
            CellRatio = ((float((erlang:get({ImageUnifierCell, '$class'})):getWidth(ImageUnifierCell)) / (erlang:get({ImageUnifierCell, '$class'})):getHeight(ImageUnifierCell))),
            erlang:put({local, ?MODULE, 'N70128', cellRatioString}, (erlang:get({CellRatio, '$class'})):toString(CellRatio)),
            case (string:length(erlang:get({local, ?MODULE, 'N70128', cellRatioString})) > 4) of
                true ->
                erlang:put({local, ?MODULE, 'N70128', cellRatioString}, string:slice(erlang:get({local, ?MODULE, 'N70128', cellRatioString}), 0, (4) - (0)));
                false -> ok
            end,
            (fun(Target_N70826) -> (erlang:get({Target_N70826, '$class'})):setText(Target_N70826, erlang:get({local, ?MODULE, 'N70128', cellRatioString})) end)(erlang:get({This, cellRatioJTextField})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

initComponents(This) ->
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        erlang:put({This, jScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, imageJList}, 'JList':new()),
        erlang:put({This, jScrollPane2}, 'JScrollPane':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, jButton1}, 'JButton':new()),
        erlang:put({This, upJButton}, 'JButton':new()),
        erlang:put({This, downJButton}, 'JButton':new()),
        erlang:put({This, fudgeItJButton}, 'JButton':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, columnsJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, rowsJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, cellWidthJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, cellHeightJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, cellRatioJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, avgRatioJTextField}, 'JTextField':new()),
        erlang:put({This, jButton2}, 'JButton':new()),
        erlang:put({This, jButtonOrder}, 'JButton':new()),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(500, 375)),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(0, 0)),
        (fun(Target_N71733) -> (erlang:get({Target_N71733, '$class'})):setMinimumSize(Target_N71733, 'Dimension':new(50, 0)) end)(erlang:get({This, imageJList})),
        (fun(Target_N71782) -> (erlang:get({Target_N71782, '$class'})):setViewportView(Target_N71782, erlang:get({This, imageJList})) end)(erlang:get({This, jScrollPane1})),
        (fun(Target_N71819) -> (erlang:get({Target_N71819, '$class'})):setText(Target_N71819, "Save") end)(erlang:get({This, jButton1})),
        (fun(Target_N71849) -> (erlang:get({Target_N71849, '$class'})):addActionListener(Target_N71849, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButton1})),
        (fun(Target_N71958) -> (erlang:get({Target_N71958, '$class'})):setText(Target_N71958, "Up") end)(erlang:get({This, upJButton})),
        (fun(Target_N71988) -> (erlang:get({Target_N71988, '$class'})):addActionListener(Target_N71988, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, upJButton})),
        (fun(Target_N72097) -> (erlang:get({Target_N72097, '$class'})):setText(Target_N72097, "Down") end)(erlang:get({This, downJButton})),
        (fun(Target_N72127) -> (erlang:get({Target_N72127, '$class'})):addActionListener(Target_N72127, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, downJButton})),
        (fun(Target_N72236) -> (erlang:get({Target_N72236, '$class'})):setText(Target_N72236, "Fudge It!") end)(erlang:get({This, fudgeItJButton})),
        (fun(Target_N72266) -> (erlang:get({Target_N72266, '$class'})):addActionListener(Target_N72266, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, fudgeItJButton})),
        (fun(Target_N72375) -> (erlang:get({Target_N72375, '$class'})):setText(Target_N72375, "Columns:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N72405) -> (erlang:get({Target_N72405, '$class'})):setText(Target_N72405, erlang:get({CommonPhoneStrings, 'TWO'})) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72447) -> (erlang:get({Target_N72447, '$class'})):addActionListener(Target_N72447, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72556) -> (erlang:get({Target_N72556, '$class'})):addPropertyChangeListener(Target_N72556, 'PropertyChangeListener':new() % Java anonymous class body: implement it as a module
%             ok % propertyChange
) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72665) -> (erlang:get({Target_N72665, '$class'})):addKeyListener(Target_N72665, 'KeyAdapter':new() % Java anonymous class body: implement it as a module
%             ok % keyPressed
%             ok % keyTyped
) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72842) -> (erlang:get({Target_N72842, '$class'})):setText(Target_N72842, "Rows:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N72872) -> (erlang:get({Target_N72872, '$class'})):setText(Target_N72872, erlang:get({CommonPhoneStrings, 'TWO'})) end)(erlang:get({This, rowsJTextField})),
        (fun(Target_N72914) -> (erlang:get({Target_N72914, '$class'})):addActionListener(Target_N72914, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, rowsJTextField})),
        (fun(Target_N73023) -> (erlang:get({Target_N73023, '$class'})):setText(Target_N73023, "Cell Width:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N73053) -> (erlang:get({Target_N73053, '$class'})):setText(Target_N73053, "200") end)(erlang:get({This, cellWidthJTextField})),
        (fun(Target_N73083) -> (erlang:get({Target_N73083, '$class'})):addActionListener(Target_N73083, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, cellWidthJTextField})),
        (fun(Target_N73192) -> (erlang:get({Target_N73192, '$class'})):setText(Target_N73192, "Cell Height:") end)(erlang:get({This, jLabel4})),
        (fun(Target_N73222) -> (erlang:get({Target_N73222, '$class'})):setText(Target_N73222, "150") end)(erlang:get({This, cellHeightJTextField})),
        (fun(Target_N73252) -> (erlang:get({Target_N73252, '$class'})):addActionListener(Target_N73252, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, cellHeightJTextField})),
        (fun(Target_N73361) -> (erlang:get({Target_N73361, '$class'})):setText(Target_N73361, "Cell Ratio:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N73391) -> (erlang:get({Target_N73391, '$class'})):setEditable(Target_N73391, false) end)(erlang:get({This, cellRatioJTextField})),
        (fun(Target_N73421) -> (erlang:get({Target_N73421, '$class'})):setText(Target_N73421, "Avg Image Ratio:") end)(erlang:get({This, jLabel6})),
        (fun(Target_N73451) -> (erlang:get({Target_N73451, '$class'})):setEditable(Target_N73451, false) end)(erlang:get({This, avgRatioJTextField})),
        (fun(Target_N73481) -> (erlang:get({Target_N73481, '$class'})):setText(Target_N73481, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, jButton2})),
        (fun(Target_N73526) -> (erlang:get({Target_N73526, '$class'})):addActionListener(Target_N73526, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButton2})),
        (fun(Target_N73635) -> (erlang:get({Target_N73635, '$class'})):setText(Target_N73635, "Order") end)(erlang:get({This, jButtonOrder})),
        (fun(Target_N73665) -> (erlang:get({Target_N73665, '$class'})):addActionListener(Target_N73665, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButtonOrder})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N73827) -> (erlang:get({Target_N73827, '$class'})):setLayout(Target_N73827, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N73878) -> (erlang:get({Target_N73878, '$class'})):addGroup(Target_N73878, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N73954) -> (erlang:get({Target_N73954, '$class'})):addContainerGap(Target_N73954) end)((fun(Target_N73961) -> (erlang:get({Target_N73961, '$class'})):addGroup(Target_N73961, (fun(Target_N73994) -> (erlang:get({Target_N73994, '$class'})):addComponent(Target_N73994, erlang:get({This, jButtonOrder}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74001) -> (erlang:get({Target_N74001, '$class'})):addGroup(Target_N74001, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N75206) -> (erlang:get({Target_N75206, '$class'})):addGroup(Target_N75206, (fun(Target_N75358) -> (erlang:get({Target_N75358, '$class'})):addGroup(Target_N75358, (fun(Target_N75465) -> (erlang:get({Target_N75465, '$class'})):addGap(Target_N75465, 1, 1, 1) end)((fun(Target_N75472) -> (erlang:get({Target_N75472, '$class'})):addComponent(Target_N75472, erlang:get({This, columnsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 102, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N75365) -> (erlang:get({Target_N75365, '$class'})):addComponent(Target_N75365, erlang:get({This, rowsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 103, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N75213) -> (erlang:get({Target_N75213, '$class'})):addPreferredGap(Target_N75213, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75220) -> (erlang:get({Target_N75220, '$class'})):addGroup(Target_N75220, (fun(Target_N75245) -> (erlang:get({Target_N75245, '$class'})):addComponent(Target_N75245, erlang:get({This, jLabel1})) end)((fun(Target_N75252) -> (erlang:get({Target_N75252, '$class'})):addComponent(Target_N75252, erlang:get({This, jLabel2})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((fun(Target_N74008) -> (erlang:get({Target_N74008, '$class'})):addComponent(Target_N74008, erlang:get({This, jButton2}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74015) -> (erlang:get({Target_N74015, '$class'})):addComponent(Target_N74015, erlang:get({This, cellWidthJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74022) -> (erlang:get({Target_N74022, '$class'})):addComponent(Target_N74022, erlang:get({This, cellHeightJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74029) -> (erlang:get({Target_N74029, '$class'})):addComponent(Target_N74029, erlang:get({This, jLabel5}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74036) -> (erlang:get({Target_N74036, '$class'})):addComponent(Target_N74036, erlang:get({This, cellRatioJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74043) -> (erlang:get({Target_N74043, '$class'})):addComponent(Target_N74043, erlang:get({This, jLabel6}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74050) -> (erlang:get({Target_N74050, '$class'})):addComponent(Target_N74050, erlang:get({This, avgRatioJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74057) -> (erlang:get({Target_N74057, '$class'})):addGroup(Target_N74057, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N74584) -> (erlang:get({Target_N74584, '$class'})):addPreferredGap(Target_N74584, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 96, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74591) -> (erlang:get({Target_N74591, '$class'})):addComponent(Target_N74591, erlang:get({This, jLabel4})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N74064) -> (erlang:get({Target_N74064, '$class'})):addGroup(Target_N74064, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N74466) -> (erlang:get({Target_N74466, '$class'})):addPreferredGap(Target_N74466, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 99, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74473) -> (erlang:get({Target_N74473, '$class'})):addComponent(Target_N74473, erlang:get({This, jLabel3})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N74071) -> (erlang:get({Target_N74071, '$class'})):addComponent(Target_N74071, erlang:get({This, fudgeItJButton}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74078) -> (erlang:get({Target_N74078, '$class'})):addGroup(Target_N74078, (fun(Target_N74185) -> (erlang:get({Target_N74185, '$class'})):addComponent(Target_N74185, erlang:get({This, downJButton}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 70, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74192) -> (erlang:get({Target_N74192, '$class'})):addPreferredGap(Target_N74192, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 10, 'Short':'MAX_VALUE'()) end)((fun(Target_N74199) -> (erlang:get({Target_N74199, '$class'})):addComponent(Target_N74199, erlang:get({This, upJButton}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 71, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((fun(Target_N74085) -> (erlang:get({Target_N74085, '$class'})):addComponent(Target_N74085, erlang:get({This, jButton1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))))))))))))))) end)((fun(Target_N73968) -> (erlang:get({Target_N73968, '$class'})):addContainerGap(Target_N73968) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N75641) -> (erlang:get({Target_N75641, '$class'})):addGroup(Target_N75641, (fun(Target_N75693) -> (erlang:get({Target_N75693, '$class'})):addGap(Target_N75693, 66, 66, 66) end)((fun(Target_N75700) -> (erlang:get({Target_N75700, '$class'})):addComponent(Target_N75700, erlang:get({This, avgRatioJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75707) -> (erlang:get({Target_N75707, '$class'})):addPreferredGap(Target_N75707, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75714) -> (erlang:get({Target_N75714, '$class'})):addComponent(Target_N75714, erlang:get({This, jLabel6})) end)((fun(Target_N75721) -> (erlang:get({Target_N75721, '$class'})):addGap(Target_N75721, 7, 7, 7) end)((fun(Target_N75728) -> (erlang:get({Target_N75728, '$class'})):addComponent(Target_N75728, erlang:get({This, cellRatioJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75735) -> (erlang:get({Target_N75735, '$class'})):addPreferredGap(Target_N75735, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N75742) -> (erlang:get({Target_N75742, '$class'})):addComponent(Target_N75742, erlang:get({This, jLabel5})) end)((fun(Target_N75749) -> (erlang:get({Target_N75749, '$class'})):addPreferredGap(Target_N75749, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75756) -> (erlang:get({Target_N75756, '$class'})):addComponent(Target_N75756, erlang:get({This, jButton2})) end)((fun(Target_N75763) -> (erlang:get({Target_N75763, '$class'})):addPreferredGap(Target_N75763, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75770) -> (erlang:get({Target_N75770, '$class'})):addComponent(Target_N75770, erlang:get({This, cellHeightJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75777) -> (erlang:get({Target_N75777, '$class'})):addPreferredGap(Target_N75777, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75784) -> (erlang:get({Target_N75784, '$class'})):addComponent(Target_N75784, erlang:get({This, jLabel4})) end)((fun(Target_N75791) -> (erlang:get({Target_N75791, '$class'})):addPreferredGap(Target_N75791, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75798) -> (erlang:get({Target_N75798, '$class'})):addComponent(Target_N75798, erlang:get({This, cellWidthJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75805) -> (erlang:get({Target_N75805, '$class'})):addPreferredGap(Target_N75805, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75812) -> (erlang:get({Target_N75812, '$class'})):addComponent(Target_N75812, erlang:get({This, jLabel3})) end)((fun(Target_N75819) -> (erlang:get({Target_N75819, '$class'})):addPreferredGap(Target_N75819, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75826) -> (erlang:get({Target_N75826, '$class'})):addGroup(Target_N75826, (fun(Target_N76323) -> (erlang:get({Target_N76323, '$class'})):addComponent(Target_N76323, erlang:get({This, rowsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N76330) -> (erlang:get({Target_N76330, '$class'})):addComponent(Target_N76330, erlang:get({This, jLabel1})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75833) -> (erlang:get({Target_N75833, '$class'})):addPreferredGap(Target_N75833, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75840) -> (erlang:get({Target_N75840, '$class'})):addGroup(Target_N75840, (fun(Target_N76162) -> (erlang:get({Target_N76162, '$class'})):addComponent(Target_N76162, erlang:get({This, columnsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N76169) -> (erlang:get({Target_N76169, '$class'})):addComponent(Target_N76169, erlang:get({This, jLabel2})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75847) -> (erlang:get({Target_N75847, '$class'})):addPreferredGap(Target_N75847, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75854) -> (erlang:get({Target_N75854, '$class'})):addComponent(Target_N75854, erlang:get({This, fudgeItJButton})) end)((fun(Target_N75861) -> (erlang:get({Target_N75861, '$class'})):addPreferredGap(Target_N75861, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75868) -> (erlang:get({Target_N75868, '$class'})):addComponent(Target_N75868, erlang:get({This, jButtonOrder})) end)((fun(Target_N75875) -> (erlang:get({Target_N75875, '$class'})):addPreferredGap(Target_N75875, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75882) -> (erlang:get({Target_N75882, '$class'})):addGroup(Target_N75882, (fun(Target_N75969) -> (erlang:get({Target_N75969, '$class'})):addComponent(Target_N75969, erlang:get({This, downJButton})) end)((fun(Target_N75976) -> (erlang:get({Target_N75976, '$class'})):addComponent(Target_N75976, erlang:get({This, upJButton})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75889) -> (erlang:get({Target_N75889, '$class'})):addPreferredGap(Target_N75889, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75896) -> (erlang:get({Target_N75896, '$class'})):addComponent(Target_N75896, erlang:get({This, jButton1})) end)((fun(Target_N75903) -> (erlang:get({Target_N75903, '$class'})):addContainerGap(Target_N75903) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))))))))))))))))))))))))))))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N77138) -> (erlang:get({Target_N77138, '$class'})):addGroup(Target_N77138, (fun(Target_N77190) -> (erlang:get({Target_N77190, '$class'})):addComponent(Target_N77190, erlang:get({This, jScrollPane2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 527, 'Short':'MAX_VALUE'()) end)((fun(Target_N77197) -> (erlang:get({Target_N77197, '$class'})):addPreferredGap(Target_N77197, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N77204) -> (erlang:get({Target_N77204, '$class'})):addComponent(Target_N77204, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N77211) -> (erlang:get({Target_N77211, '$class'})):addPreferredGap(Target_N77211, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N77218) -> (erlang:get({Target_N77218, '$class'})):addComponent(Target_N77218, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 84, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N77478) -> (erlang:get({Target_N77478, '$class'})):addGroup(Target_N77478, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N77554) -> (erlang:get({Target_N77554, '$class'})):addContainerGap(Target_N77554) end)((fun(Target_N77561) -> (erlang:get({Target_N77561, '$class'})):addGroup(Target_N77561, (fun(Target_N77586) -> (erlang:get({Target_N77586, '$class'})):addComponent(Target_N77586, erlang:get({This, jScrollPane1}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 445, 'Short':'MAX_VALUE'()) end)((fun(Target_N77593) -> (erlang:get({Target_N77593, '$class'})):addComponent(Target_N77593, erlang:get({This, jScrollPane2}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 445, 'Short':'MAX_VALUE'()) end)((fun(Target_N77600) -> (erlang:get({Target_N77600, '$class'})):addComponent(Target_N77600, erlang:get({This, jPanel1}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), 0, 445, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

jButton2ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

columnsJTextFieldKeyPressed(This, Evt) ->
        ok.

columnsJTextFieldKeyTyped(This, Evt) ->
        ok.

columnsJTextFieldPropertyChange(This, Evt) ->
        ok.

fudgeItJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateImageWithFudgedImages(This).

cellHeightJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

cellWidthJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

columnsJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

rowsJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

jButton1ActionPerformed(This, Evt) ->
        try
            FileArray = (fun(Target_N78586) -> (erlang:get({Target_N78586, '$class'})):getFiles(Target_N78586) end)(erlang:get({This, imageProcessorInput})),
            File = array:get(0, FileArray),
            erlang:put({local, ?MODULE, 'N78552', filePath}, (erlang:get({File, '$class'})):getAbsolutePath(File)),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N78552', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N78552', filePath}, (fun(Target_N78802) -> (erlang:get({Target_N78802, '$class'})):toString(Target_N78802) end)((fun(Target_N78809) -> (erlang:get({Target_N78809, '$class'})):append(Target_N78809, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N78816) -> (erlang:get({Target_N78816, '$class'})):append(Target_N78816, "_Unified") end)((fun(Target_N78823) -> (erlang:get({Target_N78823, '$class'})):appendint(Target_N78823, trunc((fun(Target_N78966) -> (erlang:get({Target_N78966, '$class'})):getRows(Target_N78966) end)(erlang:get({This, imageUnifierProperties})))) end)((fun(Target_N78830) -> (erlang:get({Target_N78830, '$class'})):append(Target_N78830, "_By_") end)((fun(Target_N78837) -> (erlang:get({Target_N78837, '$class'})):appendint(Target_N78837, trunc((fun(Target_N78935) -> (erlang:get({Target_N78935, '$class'})):getColumns(Target_N78935) end)(erlang:get({This, imageUnifierProperties})))) end)((fun(Target_N78844) -> (erlang:get({Target_N78844, '$class'})):append(Target_N78844, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N78851) -> (erlang:get({Target_N78851, '$class'})):append(Target_N78851, string:slice(erlang:get({local, ?MODULE, 'N78552', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new()))))))))),
            (fun(Target_N79024) -> (erlang:get({Target_N79024, '$class'})):putF(Target_N79024, allbinary_java:string_concat(["New File Path: ", erlang:get({local, ?MODULE, 'N78552', filePath})]), This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, logUtil})),
            OutputFile = 'JavaFile':new(erlang:get({local, ?MODULE, 'N78552', filePath})),
            (fun(Target_N79151) -> (erlang:get({Target_N79151, '$class'})):saveWithBatik(Target_N79151, 'FileWrapperUtil':wrapFile(OutputFile), erlang:get({This, result})) end)('ImagePersistanceUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N79236) -> (erlang:get({Target_N79236, '$class'})):put(Target_N79236, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "jButton1ActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

downJButtonActionPerformed(This, Evt) ->
        Index = (fun(Target_N79389) -> (erlang:get({Target_N79389, '$class'})):getSelectedIndex(Target_N79389) end)(erlang:get({This, imageJList})),
        DefaultListModel = (fun(Target_N79438) -> (erlang:get({Target_N79438, '$class'})):getModel(Target_N79438) end)(erlang:get({This, imageJList})),
        case ((Index >= 0) andalso ((Index + 1) < (erlang:get({DefaultListModel, '$class'})):size(DefaultListModel))) of
            true ->
            IndexedImageIcon = (erlang:get({DefaultListModel, '$class'})):remove(DefaultListModel, Index),
            (erlang:get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Index + 1)),
            (fun(Target_N79667) -> (erlang:get({Target_N79667, '$class'})):setSelectedIndex(Target_N79667, (Index + 1)) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

upJButtonActionPerformed(This, Evt) ->
        Index = (fun(Target_N79799) -> (erlang:get({Target_N79799, '$class'})):getSelectedIndex(Target_N79799) end)(erlang:get({This, imageJList})),
        case (Index > 0) of
            true ->
            DefaultListModel = (fun(Target_N79873) -> (erlang:get({Target_N79873, '$class'})):getModel(Target_N79873) end)(erlang:get({This, imageJList})),
            IndexedImageIcon = (erlang:get({DefaultListModel, '$class'})):remove(DefaultListModel, Index),
            (erlang:get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Index - 1)),
            (fun(Target_N80034) -> (erlang:get({Target_N80034, '$class'})):setSelectedIndex(Target_N80034, (Index - 1)) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

jButtonOrderActionPerformed(This, Evt) ->
        DefaultListModel = (fun(Target_N80169) -> (erlang:get({Target_N80169, '$class'})):getModel(Target_N80169) end)(erlang:get({This, imageJList})),
        Size = (erlang:get({DefaultListModel, '$class'})):size(DefaultListModel),
        Last = (Size - 1),
        lists:foreach(fun(Index) ->
            IndexedImageIcon = (erlang:get({DefaultListModel, '$class'})):remove(DefaultListModel, Last),
            (erlang:get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Last - Index))
        end, lists:seq(Last, 0, -1)),
        case (Size > 0) of
            true ->
            (fun(Target_N80516) -> (erlang:get({Target_N80516, '$class'})):setSelectedIndex(Target_N80516, 0) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput),
        (erlang:get({This, '$class'})):init(This).

