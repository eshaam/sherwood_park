class FroalaEditorInput < Formtastic::Inputs::TextInput
  def input_html_options
    super.merge(
      class: 'froala-editor',
      data: {
        froala_editor: true
      }
    )
  end
end