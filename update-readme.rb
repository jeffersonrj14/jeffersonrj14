#!/usr/bin/env ruby
# frozen_string_literal: true

WIB_OFFSET = "+07:00"

def today_wib
  Time.now.getlocal(WIB_OFFSET).strftime("%A")
end

def build
  <<~MD
    ## Hi there👋
    ### Independent Student from **Indonesia (GMT+7)**

    - 🌱 I'm currently learning independently using various resources.
    - ⚡ Fun fact: **I'm a night owl person**
    - 🔈&nbsp; I speak Indonesian, English (Advanced) and Japanese (Advanced)
    - 💻 Tools I mostly use: **[VS Code](https://code.visualstudio.com/)**, **[IntelliJ IDEA](https://www.jetbrains.com/idea/)**, **[Blender](https://www.blender.org/)**

    Have a great #{today_wib}!
  MD
end

File.write("README.md", build)
puts "README.md written for #{today_wib}."