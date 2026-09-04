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
      matching = "regex";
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
          border: 2px solid #88c0d0;
          background-color: #2e3440;
      }
      #input {
          margin: 5px;
          padding: 10px;
          border: none;
          color: #d8dee9;
          background-color: #3b4252;
      }
      #inner-box {
          margin: 5px;
          padding: 10px;
          border: none;
          background-color: #2e3440;
      }
      #outer-box {
          margin: 0px;
          padding: 5px;
          border: none;
          background-color: #2e3440;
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
          color: #d8dee9;
      }
      #entry:selected {
          background-color: #434c5e;
          border-radius: 5px;
      }
      #entry:selected #text {
          color: #88c0d0;
      }
    '';
  };
}
