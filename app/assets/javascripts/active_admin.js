//= require active_admin/base
//= require tinymce

$(document).ready(function() {
  // Initialize TinyMCE on textareas with class tinymce
  if (typeof tinyMCE !== 'undefined') {
    tinyMCE.init({
      selector: 'textarea.tinymce',
      // You can override config here or use the tinymce.yml file
    });
  }

  // Re-initialize TinyMCE when has_many fields are added
  $(document).on('has_many_add:after', function() {
    if (typeof tinyMCE !== 'undefined') {
      tinyMCE.init({
        selector: 'textarea.tinymce'
      });
    }
  });
});