(define (script-fu-batch-resize-overwrite img drw folder-path)
  (script-fu-use-v3)
  (let* ((pattern (string-append folder-path DIR-SEPARATOR "*.jpg"))
         (filelist (file-glob pattern 1)))
    
    (if (null? filelist)
        (gimp-message "指定されたフォルダにJPGファイルが見つかりません。")
        (let loop ((files filelist))
          (if (not (null? files))
              (let* ((filename (car files))
                     (image (gimp-file-load RUN-NONINTERACTIVE filename))
                     (drawable (vector-ref (gimp-image-get-selected-drawables image) 0))
                     (width (gimp-image-get-width image))
                     (height (gimp-image-get-height image))
                     (new-width (inexact->exact (round (* width 0.4))))
                     (new-height (inexact->exact (round (* height 0.4)))))
                
                ; リサイズの実行
                (gimp-image-scale image new-width new-height)
                
                ; 上書き保存 (GIMP 3用)
                (gimp-file-save RUN-NONINTERACTIVE image filename)
                
                ; メモリ解放
                (gimp-image-delete image)
                
                ; 次のファイルへ
                (loop (cdr files))))))
    
    (gimp-message "40%リサイズ＆上書き保存が完了しました！")))

(script-fu-register
 "script-fu-batch-resize-overwrite"
 "Batch Resize 40% (Overwrite)..."
 "Resize all JPGs in a folder to 40% and overwrite them."
 "Author"
 "Author"
 "2026"
 "RGB*, GRAY*"
 SF-IMAGE    "Input Image (Dummy)" 0
 SF-DRAWABLE "Input Drawable (Dummy)" 0
 SF-DIRNAME  "Target Folder" ""
)

(script-fu-menu-register "script-fu-batch-resize-overwrite" "<Image>/File")