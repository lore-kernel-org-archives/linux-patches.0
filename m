Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382366;
	b=BwOAfGtzRZZ90CmEWyfIEPDFHrElVysNZqS5TgIpBjJTYPnklgvGl4/nh+eSPzbh6mjf
	 ENTw60RgvioxrM/Fiv8SOH4j9opGTxZwZmBCfUXCMZgOmPAFG7CzdWwQNJIvb5gigdKCW
	 AM4CEcDBG9Pl1oOPPqwrjAnaEhpS8YBKVONlmIA+l4ENdXCYtU0W+L+95DOZgp3raj1gc
	 qu92BPgbtag9CgD6nFyBT9Aq6XWdZLtFHw3o528sZTxElWzPYoiGlRPFNx4vqdoF73esS
	 VcDE4FNydncN88xBAgizAN3mr5gly9tOjkF6dROjS4sdg5E5i/rDLFQRn/wtvsrR9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0pKtMXA5/lGZF1kis4y2VMtmFCPjTfKJK4X8AxYCRT0=;
	b=Kx864UndJkGR7Q4+U1/7VAXVmVKDaze95BXhTltuhGSo6oysbRYD1ACfuR/MQFqFvLwA
	 R+73cJbqucpLAfHDmZvYUNEuQB6c+SD0cBPtlNue4l4Qmtr3F/HnsVMfhSHLLLr53BxhP
	 qVwXm56yPevLTDpM47p7fH49M9fJo+DljjpV4XwSlYtr3EfV7UAaiN3Q4x2Fh6/0JhFZe
	 LG3xyFAnYwsQ6NQpqZW2z47KZKtPskOft2Tb/xyUav4ekMNY09SiDYC7FgsMP5CjL69u2
	 qAwHtXzpD3hQG4cOV7RUU9ykzN5IqfN2ia9UE3JoKn7J8BPokKuQYWqaWi031QUSeDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ozHgUTAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59CE606A322;
	Fri,  4 Dec 2026 11:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ozHgUTAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5959A1F000C2;
	Fri,  4 Dec 2026 11:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382365;
	bh=0pKtMXA5/lGZF1kis4y2VMtmFCPjTfKJK4X8AxYCRT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ozHgUTApGPmU7tHSuNuYCTZkRbqIU9TZSD16D3HDAWUx0vKecLsaHwg0K459jVqA0
	 8JGN+temR67dnZjoCQfkB7iUcXMvwsUJJOVK36E8jMcW2ul4Dq6KWRJdtRqBKVtl53
	 qp58bc+hwqOfxPS/7l/PIfU5t6CfTlpMBlnXNWm0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 423/703] fbdev: smscufx: dont free registered framebuffer on probe error
Date: Fri,  4 Dec 2026 19:05:22 +0900
Message-ID: <20261204100639.076245580@linuxfoundation.org>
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


