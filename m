Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386689;
	b=Z63o7e5oIkpXbfPBOId2KCo2jH83Spb/AlHMlrDfrGgGwyLNY9R5LJy/5qxMQdfnVMG9
	 3BY716MmVs1zJ1nVkmetJnPVuiNDoAGdERe5cXWumib6dU8L3HzxIOvtGb6wK6KBCQ2d1
	 +QjECSGJaMCEaGys7DvrkZTCxPaJtuMDfqqz2x0sGjIjOQsAK9IDotT1dIJTRdqCUY7V2
	 jPVl0Qy91fjxmEyoq1+614zBYms9eL4umBXNKPSxeu5RqO/WQfHk8SbrUU0TeiAgygeco
	 aSGzYNwxRDVyPQboEzEsJ3sixFc876+cTNfXWki7KdDnmAIKJxlXdHSPxZQcXabLsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eCvv5E+H6fKpAbMosLvwSKHyAQnVwinp74fAO/tyJh4=;
	b=BcvYsvVhuFxXpq9r8UUs2RxagnIzrCqGXAnIxhQPhcqrd8FRLLTW4OYeI83rSP0phzbZ
	 bqcI0lodE35yipZbk2d8bDLCzm1hQ9xKH8PyPD193hTZQ1iELKya9cl3v34jnKdmAZh48
	 p5SjjeLmpe1mRzXCarPxTbYW5Hfhsq6fSgJ0YTsuZos1/GpANSpO12xGt+BKlVjwIIZnG
	 prjdmivHLeUbHV1J0pxPTDgc1cCBe3lKgbG899b69ASLIvvnOwx3JzYwvp82MH+WRUrzl
	 660JO87lrc0OUG15B5lYD0LgldGZJg84GLWotkmcmPmFW5LbfnfmhTnB8UVJ1YNzqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6qRCiQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5D4606A32C;
	Fri,  4 Dec 2026 12:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6qRCiQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3BF1F0092C;
	Fri,  4 Dec 2026 12:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386689;
	bh=eCvv5E+H6fKpAbMosLvwSKHyAQnVwinp74fAO/tyJh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D6qRCiQ3ftBH0SEE7dh8r8fhj8hrrmYowFHHTT1aQWfCFkdQpLsnjhqVOsQkrnrWS
	 Mkb2VMH44YdwtdJLg2DAapM7PQLAzzBMIbTC9fN5wr7xEpRLQjZmrnS8zvIJ2jFn1g
	 nKEycGMaXvGgBdv6NqB+nPtB6chY6VGYzQEp+PDs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1029/1167] fbdev: smscufx: dont free registered framebuffer on probe error
Date: Fri,  4 Dec 2026 19:07:36 +0900
Message-ID: <20261204100729.003014353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1740,8 +1740,16 @@ static int ufx_usb_probe(struct usb_inte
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


