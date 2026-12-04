Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380898;
	b=pK4Z6A0y3xtI6LmlALjiEX7cTplW3HliFUPjghFq6t84fqDOiMExtQSH+Yacu9l4yqyi
	 grbNXU9I+eAG6MOJLbOqkJX0+Me4j9/y+KU9O0kzr4hKEdCYmJJPmP2rIlAFEE05XbiWV
	 eG74gNHn4SsqL1g7zWUU3h+rACfuPpRrlMbNggxJB3AHZEdMp4cGHPVTzWaOnt7cwq6eI
	 PZtHo1iCTlbB4Kwj7RN1Be7uNIaeaxTKfxT8KoHgMThyNcVMnLymG2lz3BiEj72ODzvnZ
	 ZP+ot0p3OKiFeFtLDxdaHE6kVucMlRhc4QhoO63EGI6yP2XEK7KqI+RAOPd785/7Hww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iF2P756RDDouiqDeBcmd9uvvQqalJ8UND8XRN9NbPoY=;
	b=ycxdqtxtDY8rN9kYf8Fuuw5I/9Dxzbou0BrooW4pIfW2BSVScQyD6km59eWdw/3kCwnd
	 MR58dzAU/p5jGZa2x/iYHuCe2cW4gB8HZUckX6L73Nhj/ELa+9Hdwg+G6AuCa6c24bD+p
	 dJPxzfGKo4BF/tcMz1XsayXLcnKyNnEQsgakdD8cJOZRtftT+9d6IOt/xoQNGvzOAjPpw
	 Q4gXvPLlylpI9YxQ8wZfBaYeg/ohuxCdF5ZcDs4VUhk+/ycQSRUrJ0JbkN+Ef0EAkPcyM
	 OgjAjVr9cz2dHtZzuhBgdh+K+iPVSBLmkAkF3lQMfHdJKdXwpMY533kz2tXyCwIfVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LrcyjI5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3F2606A32C;
	Fri,  4 Dec 2026 10:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LrcyjI5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370081F000C2;
	Fri,  4 Dec 2026 10:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380897;
	bh=iF2P756RDDouiqDeBcmd9uvvQqalJ8UND8XRN9NbPoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LrcyjI5dZ8BBcgVM1c0XjY3fmHpCNF3nFO50/UhhNRua2hXG3b3TyzzSa8480QLbn
	 2tJYkz0RR9Cqcbfml7HHY+5lAmCN4aC73gpzbKlrIrQQ0/pJMWmszy+rws8QwHYTod
	 T5hHhBlUHWVu1G0HDg6L7xi4sDZQagY57WiYErY0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 470/742] fbdev: smscufx: dont free registered framebuffer on probe error
Date: Fri,  4 Dec 2026 19:05:34 +0900
Message-ID: <20261204100647.639785351@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit ed52e47133f72195f246a9f70c98e47431bb566d upstream.

register_framebuffer() can return an error after the framebuffer has
already been installed: do_register_framebuffer() bumps info->count,
creates /dev/fbN and stores the fb_info in registered_fb[] before it
returns the result of the console takeover, and that takeover may fail.
ufx_usb_probe() treats any error as "nothing was registered" and unwinds
through reset_active, which releases the fb_info and drops both
references to struct ufx_data, freeing @dev.

The framebuffer stays registered and can still be opened, so the next
open() of /dev/fbN reaches ufx_ops_open() with info->par pointing at
freed memory:

  refcount_t: addition on 0; use-after-free.
  WARNING: lib/refcount.c:25 at refcount_warn_saturate
  Call Trace:
   kref_get
   ufx_ops_open    drivers/video/fbdev/smscufx.c:1033
   fb_open         drivers/video/fbdev/core/fb_chrdev.c:351
   chrdev_open
   ...
  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:28 at refcount_warn_saturate
  Call Trace:
   ufx_ops_release drivers/video/fbdev/smscufx.c:1135
   fb_release       drivers/video/fbdev/core/fb_chrdev.c:378
   __fput

Reuse the "has this fb_info been registered" test that ufx_setup_modes()
already uses: take the error path only when refcount_read(&info->count)
says the core did not register the framebuffer.  A failed console
takeover is not fatal for the driver, so report it and keep the
framebuffer registered; the disconnect callback will unregister it
normally.

Fixes: 3c8a63e22a08 ("Add support for SMSC UFX6000/7000 USB display adapters")
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/smscufx.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/video/fbdev/smscufx.c
+++ b/drivers/video/fbdev/smscufx.c
@@ -1701,8 +1701,16 @@ static int ufx_usb_probe(struct usb_inte
 	dev_dbg(dev->gdev, "registering framebuffer");
 	retval = register_framebuffer(info);
 	if (retval < 0) {
-		dev_err(dev->gdev, "error %d register_framebuffer", retval);
-		goto reset_active;
+		/*
+		 * info is installed before the takeover can fail; freeing @dev
+		 * here would leave registered_fb[] and /dev/fbN pointing at
+		 * freed memory.
+		 */
+		if (!refcount_read(&info->count)) { /* not registered */
+			dev_err(dev->gdev, "error %d register_framebuffer", retval);
+			goto reset_active;
+		}
+		dev_warn(dev->gdev, "console takeover failed: %d\n", retval);
 	}
 
 	dev_info(dev->gdev, "SMSC UDX USB device /dev/fb%d attached. %dx%d resolution."


