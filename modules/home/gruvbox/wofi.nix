{ pkgs, ... }: 

{
  programs.wofi = {
    enable = true;
    settings = {
      show = "drun";
      location = "center";
      width = 700;
      lines = 8;
      columns = 2;
      dynamic_lines = false;
      allow_images = true;
      image_size = 36;
      matching = "fuzzy";
      insensitive = true;
      hide_scroll = false;
      term = "kitty";
      key_up = "Ctrl-k";
      key_down = "Ctrl-j";
      key_left = "Ctrl-h";
      key_right = "Ctrl-l";
      key_submit = "Return";
      key_forward = "Tab";
      key_backward = "Shift-ISO_Left_Tab";
    };
    style = ''
      * {
          font-family: "JetBrainsMono Nerd Font", monospace;
          font-size: 14px;
      }
      window {
          margin: 0px;
          padding: 10px;
          border: 2px solid #fe8019; /* Gruvbox Orange border */
          background-color: #282828;  /* Gruvbox bg0 */
      }
      #input {
          margin: 5px;
          padding: 10px;
          border: none;
          color: #ebdbb2;           /* Gruvbox fg1 */
          background-color: #3c3836; /* Gruvbox bg2 */
      }
      #inner-box {
          margin: 5px;
          padding: 10px;
          border: none;
          background-color: #282828;
      }
      #outer-box {
          margin: 0px;
          padding: 5px;
          border: none;
          background-color: #282828;
      }
      #scroll {
          margin: 0px;
          padding: 10px;
          border: none;
      }
      #text {
          margin: 5px;
          padding: 5px;
          border: none;
          color: #ebdbb2;
      }
      #entry:selected {
          background-color: #504945; /* Gruvbox bg3 */
          border-radius: 5px;
      }
      #entry:selected #text {
          color: #fabd2f;           /* Gruvbox Yellow */
      }
    '';
  };
}
