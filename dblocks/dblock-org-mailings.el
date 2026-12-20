(require 'bx-lcnt-lib)
(require 'dblock-governor)
(load "time-stamp")
(require 'loop)

(advice-add 'org-dblock-write:bxPanel:mailing/compose :around #'bx:dblock:control|wrapper)
(defun org-dblock-write:bxPanel:mailing/compose  (<params)
  "Creates terse links for navigation surrounding current panel in treeElem."
  (let* (
         (<governor (letGet$governor)) (<extGov (letGet$extGov))
         (<outLevel (letGet$outLevel 1)) (<model (letGet$model))
         (<style (letGet$style "openTerseNoNl" "closeContinue"))
         ;  [[elisp:(find-file "./mailing.ttytex")][Visit ./mailing.ttytex]] | [[elisp:(message-mode)][message-mode]] | [[elisp:(message-mode)][message-mode]] | [[elisp:(mtdt:setup-and-compose/with-curBuffer)][Compose]] | [[elisp:(mtdt:setup-and-originate/with-curBuffer)][Originate]];
         (<mailingFile (or (plist-get <params :mailingFile) "auto"))
         (<foldDesc (or (plist-get <params :foldDesc) nil))
         (<extraInfo (or (plist-get <params :extraInfo) nil))
         )

    (bxPanel:params$effective)

    (defun helpLine ()
      ":bxoId \"auto or bxoId\""
      )

    (defun bodyContentPlus ()
      ;;(bxPanel:lineDeliminator|top <realm)
      )

    (defun bodyContent ()
      "If there is user data, insert it."
      (let* (
             ($extensionFileName)
             ($mailingName)
             ($mailingBuf (find-file <mailingFile))
	     ($mailingParams (mtdt:mailing:params|from-buf $mailingBuf))
             ($type (or (plist-get $mailingParams :type) nil))
             )
        (setq $mailingName (mtdt:mailing:getName|with-file <mailingFile))
        (when <foldDesc
          (insert (format "  [[elisp:(org-cycle)][| /%s/ |]] " <foldDesc)))
        (insert (format "    [[elisp:(mtdt:setup-and-compose/with-file \"%s\")][%s]] " <mailingFile $mailingName))
        (when (equalp $type 'originate )
          (insert
           (s-lex-format
            "|| [[elisp:(mtdt:setup-and-originate/with-file \"${<mailingFile}\")][Originate]] ")))
        (message (format "%s" $type))
        (insert (format "|| [[file:%s][Visit]]   " <mailingFile))
        (when <extraInfo
          (insert (s-lex-format
                    "_${<extraInfo}_")))
        )
      )

    (bx:invoke:withStdArgs$bx:dblock:governor:process)
    ))


(advice-add 'org-dblock-write:bxPanel:mtdt/compose :around #'bx:dblock:control|wrapper)
(defun org-dblock-write:bxPanel:mtdt/compose  (<params)
  "Creates terse links for navigation surrounding current panel in treeElem."
  (let* (
         (<governor (letGet$governor)) (<extGov (letGet$extGov))
         (<outLevel (letGet$outLevel 1)) (<model (letGet$model))
         (<style (letGet$style "openTerseNoNl" "closeContinue"))
         ;  [[elisp:(find-file "./mailing.ttytex")][Visit ./mailing.ttytex]] | [[elisp:(message-mode)][message-mode]] | [[elisp:(message-mode)][message-mode]] | [[elisp:(mtdt:setup-and-compose/with-curBuffer)][Compose]] | [[elisp:(mtdt:setup-and-originate/with-curBuffer)][Originate]];
         (<mailingFile (or (plist-get <params :mailingFile) "auto"))
         (<foldDesc (or (plist-get <params :foldDesc) nil))
         (<extraInfo (or (plist-get <params :extraInfo) nil))
         )

    (bxPanel:params$effective)

    (defun helpLine ()
      ":bxoId \"auto or bxoId\""
      )

    (defun bodyContentPlus ()
      ;;(bxPanel:lineDeliminator|top <realm)
      )

    (defun bodyContent ()
      "If there is user data, insert it."
      (let* (
             ($extensionFileName)
             ($mailingName)
             ($mailingBuf (find-file <mailingFile))
	     ($mailingParams (mtdt:mailing:params|from-buf $mailingBuf))
             ($type (or (plist-get $mailingParams :type) nil))
             )
        (setq $mailingName (mtdt:mailing:getName|with-file <mailingFile))
        (when <foldDesc
          (insert (format "  [[elisp:(org-cycle)][| /%s/ |]] " <foldDesc)))
        (insert (format "    [[elisp:(mtdt:setup-and-compose/with-file \"%s\")][%s]] " <mailingFile $mailingName))
        (when (equalp $type 'originate )
          (insert
           (s-lex-format
            "|| [[elisp:(mtdt:setup-and-originate/with-file \"${<mailingFile}\")][Originate]] ")))
        (message (format "%s" $type))
        (insert (format "|| [[file:%s][Visit]]   " <mailingFile))
        (when <extraInfo
          (insert (s-lex-format
                    "_${<extraInfo}_")))
        )
      )

    (bx:invoke:withStdArgs$bx:dblock:governor:process)
    ))



(advice-add 'org-dblock-write:bx:mtdt:content/actions :around #'bx:dblock:control|wrapper)
(defun org-dblock-write:bx:mtdt:content/actions  (<params)
  "In a content.{mail,msgOrg} file insert orgActionLinks for what applies to that mailing.
Behaviour should be different based on what type of buffer we are in."
  (let* (
         (<governor (letGet$governor)) (<extGov (letGet$extGov))
         (<outLevel (letGet$outLevel 1)) (<model (letGet$model))
         (<style (letGet$style "openTerseNoNl" "closeContinue"))
         )

    (bxPanel:params$effective)   

    (defun helpLine ()
      ":bxoId \"auto or bxoId\""
      )

    (defun bodyContentPlus ()
      ;;(bxPanel:lineDeliminator|top <realm)      
      )

    (defun bodyContent ()
      "If there is user data, insert it."
      (let* (
             ($extensionFileName)
             ($mailingName)
             ($mailingBuf (current-buffer))
             ($mailingFile (buffer-file-name (current-buffer)))
             ($headersList)
             ;; When the dblock is itself inside a #+BEGIN_COMMENT, do not nest another one.
             ($inComment (org-in-block-p '("comment")))
             )
        ;;(setq $mailingName (mtdt:mailing:getName|with-file $mailingFile))
        ;;

        (defun selectLaTeX-ltr (<basePath)
          (insert (s-lex-format
                   "  [[elisp:(mtdt:mailing:baseDir|set \"${<basePath}\")][Select LTR Base]]")))

        (defun selectLaTeX-rtl (<basePath)
          (insert (s-lex-format
                   "  [[elisp:(mtdt:mailing:baseDir|set \"${<basePath}\")][Select RTL Base]]")))

        (save-excursion
          (beginning-of-buffer)
          (setq $headersList (mail-header-extract)))

        ;;(insert (format "%s\n" $headersList))

        (unless $inComment
          (insert "#+BEGIN_COMMENT\n"))

        (loop-for-each each $headersList
          ;; (insert (format "%s\n" each))
          ;; (insert (format "%s\n" (car each)))
          (when (equal 'x-tmp-mailingpath-rtl (car each))
            (selectLaTeX-rtl (cdr each)))
          (when (equal 'x-tmp-mailingpath-ltr (car each))
            (selectLaTeX-ltr (cdr each)))
          )

        (insert " ")
        ;; Only LaTeX based mailings have a ./mailing.ttytex next to them.
        (when (and $mailingFile
                   (file-exists-p (expand-file-name "mailing.ttytex" (file-name-directory $mailingFile))))
          (insert " [[elisp:(find-file \"./mailing.ttytex\")][Visit ./mailing.ttytex]] |"))
        (insert
         " [[elisp:(call-interactively 'org-msg-preview)][Browser Preview]]")
        (insert
         " | [[elisp:(message-mode)][message-mode]]")
        (insert
         " | [[elisp:(b:mtdt:mfp/deriveAndSelect (buffer-file-name))][Derive+Select]]")
        (insert
         " | [[elisp:(b:mtdt:mfp/compose (buffer-file-name))][Compose]]")
        (insert
         " | [[elisp:(popup-menu (symbol-value (b:mtdt:menu:mailing:main|define)))][MTDT Menu]]")
        (unless $inComment
          (insert "\n#+END_COMMENT"))
        )
      )

    (bodyContent)
    ;;(bx:invoke:withStdArgs$bx:dblock:governor:process)
    ))


;;;#+BEGIN: bx:dblock:lisp:provide :disabledP "false" :lib-name "dblock-org-mailings"
(lambda () "
*  [[elisp:(org-cycle)][| ]]  Provide                     :: Provide [[elisp:(org-cycle)][| ]]
")

(provide 'dblock-org-mailings)
;;;#+END:
