Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382377;
	b=yoRajdEutPCD7SieTKqiWL0/yOIZu2MhQLUJ9+Wh1nG4vg0M+JWMYCifhleBwBOY1Vzs
	 dKVaqmpAPKgp9QQRNaTHKG5rm7Ec5Xk3mjV5R44rs/VAE4SoeEyLridrT4OwVpemuYuDe
	 58240eT3gjQeaBW0PnouVX0z0GlqJZIqHA4jG5jK34sX7I+4KEXWyl6wr/fpvRPpQZV93
	 kz7JEJZHwOlGuIKO+vBpNHnc44KWSNjziV7+q9tQBHCnTwB454A+F5fuBGuogYPBclk51
	 2E4TNMHtVi0meH9hmB9lVfgkeaHQL8+b49gmHOX26hfIHS4HJnNcSf+eHDx+Onl8bzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CUz7VbeiZlSYngwD/Ch6pO/cp1jCLnNUg0GNk6Zevc8=;
	b=cJ8+hDNfu34RqxPt83l3LIaM+0YF4/7uovqOndnFGqgPR51QqRdMunUBoGcENPeB9XgN
	 6g4wAMjKDgrlo5qbX58gcPmcZSLTGbS8CLjxpMVX6iYa0NABsNsBEN2RN5VUTI7bT6t0G
	 w5sBwRGw7I1dMMGoMTDXMYM/NAkjrvmk1D9Yq+U/YTalWOqyljC4QipAlHZFwd5EfkynC
	 FkrkxVg88flqFzrRAGQiF/SGLzu9oAMLyKImja+3u+2u9XPqw35wJr7vaFQJUJGCjoTzF
	 BeT4E4Kc4ShvFm5OJ0okBg5YjZtfLbPwDzDTz2iyEONLgIbVfETXCcmUb0dhBdyRaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTyuGw8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE6F606A335;
	Fri,  4 Dec 2026 11:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTyuGw8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63501F000CE;
	Fri,  4 Dec 2026 11:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382377;
	bh=CUz7VbeiZlSYngwD/Ch6pO/cp1jCLnNUg0GNk6Zevc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yTyuGw8xOJY9mLvkfaUiAUe7Ffeqg1omz5APbJ6E8rS1f1NF+3MKFsVHyf/tUjbNH
	 dO0gXhTOe/n5IDq3HmqBk9XURRlf2+G8EsAg7crEVjpBvPmxpY7Rq1SAUCD2p8YNmO
	 3XhqmJgXn2bGIPoDbuuxzoIcy7tPe+7vBdAAqkRI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+b0df61d49532b2ee@bugs.sh,
	Helge Deller <deller@gmx.de>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH 6.18 427/703] fbdev: vfb: Validate framebuffer geometry and memory size
Date: Fri,  4 Dec 2026 19:05:26 +0900
Message-ID: <20261204100639.179710403@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Weiming Shi <bestswngs@gmail.com>

commit b438bb88f65a8b464ad08057873db9605cdae945 upstream.

FBIOPUT_VSCREENINFO can supply a virtual width large enough to
overflow get_line_length()'s int multiplication and bypass the
video-memory limit, allowing fbcon to write past the framebuffer. The
offset additions can also wrap, while an excessive videomemorysize
module parameter can be truncated when PAGE_ALIGN() is assigned to
unsigned int.

Limit virtual geometry and offsets to 8192 x 8192 and cap video
memory at 512 MiB, keeping the stride, framebuffer-size, and generic
fbdev drawing calculations within their destination types.

KASAN reports:

  BUG: KASAN: vmalloc-out-of-bounds in sys_fillrect
    drivers/video/fbdev/core/sysfillrect.c:24
  Write of size 8 at addr ffa0000001671000 by task poc/198
  sys_fillrect
    drivers/video/fbdev/core/sysfillrect.c:24
  bit_clear_margins
    drivers/video/fbdev/core/bitblit.c:247
  fbcon_clear_margins.constprop.0
    drivers/video/fbdev/core/fbcon.c:1410
  fbcon_switch
    drivers/video/fbdev/core/fbcon.c:2261
  redraw_screen
    drivers/tty/vt/vt.c:994
  fbcon_modechanged
    drivers/video/fbdev/core/fbcon.c:2693
  fbcon_update_vcs
    drivers/video/fbdev/core/fbcon.c:2732

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: co+b0df61d49532b2ee@bugs.sh
Suggested-by: Helge Deller <deller@gmx.de>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/vfb.c |   18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

--- a/drivers/video/fbdev/vfb.c
+++ b/drivers/video/fbdev/vfb.c
@@ -30,7 +30,10 @@
      *  The default can be overridden if the driver is compiled as a module
      */
 
-#define VIDEOMEMSIZE	(1*1024*1024)	/* 1 MB */
+#define MAX_XRES		8192
+#define MAX_YRES		8192
+#define VIDEOMEMSIZE		(1 * 1024 * 1024)	/* 1 MB */
+#define MAX_VIDEOMEMSIZE	(8192 * 8192 * sizeof(u32))
 
 static void *videomemory;
 static u_long videomemorysize = VIDEOMEMSIZE;
@@ -159,6 +162,14 @@ static int vfb_check_var(struct fb_var_s
 	else
 		return -EINVAL;
 
+	if (var->xres_virtual > MAX_XRES ||
+	    var->yres_virtual > MAX_YRES)
+		return -EINVAL;
+
+	if (var->xoffset > MAX_XRES - var->xres ||
+	    var->yoffset > MAX_YRES - var->yres)
+		return -EINVAL;
+
 	if (var->xres_virtual < var->xoffset + var->xres)
 		var->xres_virtual = var->xoffset + var->xres;
 	if (var->yres_virtual < var->yoffset + var->yres)
@@ -434,9 +445,12 @@ static int __init vfb_setup(char *option
 static int vfb_probe(struct platform_device *dev)
 {
 	struct fb_info *info;
-	unsigned int size = PAGE_ALIGN(videomemorysize);
+	unsigned int size;
 	int retval = -ENOMEM;
 
+	videomemorysize = min(videomemorysize, MAX_VIDEOMEMSIZE);
+	size = PAGE_ALIGN(videomemorysize);
+
 	/*
 	 * For real video cards we use ioremap.
 	 */


