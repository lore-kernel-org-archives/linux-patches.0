Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386687;
	b=T1LsOCeMJUwUmAPC2h7XHDg4PwnQrBUqZRh2IbGaNpzijPHXfcZ5/DS1tvbHmll/7C2x
	 tRMfzuUry1J/cnKqXiQhJBa8qoZdo5TEC9SpyRqWbe8MdPvHFMFuNnztTehzAGLuCO/N7
	 V1szXC9dWZlzUmpE4syHujtlIhjAkgiWGjr/9NN2fjhIPDVq2st4nm0HPS16Mm4wS9rve
	 7CKba/FwZc2cfiUctV3LeG9NbyV1EodOdlHYWrozZK1HXOuhNlQ37MP8zRMw0wD6dZaho
	 2FW90uacwrj86VrFXfwNTUGpHHk3K8hRfWqIQ4KSTCjKEjPeR5Z+1eO4euU7tosta3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oe83pB+JVv+a7UPJ6aFRlCi1/RBUhbpwDHYam5G059g=;
	b=CjKI2hm7JeA3JjkZXMEJcqOgBDIo4HzU7XeyiAItRBRI94+bHQKbO4VdOqjwglruQook
	 JTcME1Ibh2ixHgcDtkb3CDT3xv1/HmTQ/m+/myDWqnxGZsjzzaaMn98mvZRcAndWtpfcP
	 4aZi2Mry8As5W21ASsc0S3UI56hzynOZV61Tzxj9lrwUWJJEkMS0gPFJWxICaDMJFGnG0
	 dJE8aV+YJUeJh8QGyTfx/zp2T+zbPhm2FfENsOPT8JfZbS+C9t3Kzv09iUyfsEZ/6EDuY
	 4Fhh03AbZ59fvsDL7fRDmj0Qk9WH756UYmP+Y3w/Wip1KDb3brEwVZSjV+d1Hltbmqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PoGP13EB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F051606A32D;
	Fri,  4 Dec 2026 12:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PoGP13EB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4A51F000CE;
	Fri,  4 Dec 2026 12:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386686;
	bh=Oe83pB+JVv+a7UPJ6aFRlCi1/RBUhbpwDHYam5G059g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PoGP13EBbatcqz2qx+rwZL9feL0f4DgcGX1VgKxNuOQWnHaxqo/OoSTTu3lOGMiPE
	 0I8+wlujNdukfbz9UxG+i4ooOsSUSucihhNWeG+TSge/Ejqet/5URxsODf98+aCO7u
	 uZbV7P4rOQIjTSIa9Z0YbaX+hd39vwnQr7j4Bc4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1028/1167] fbdev: smscufx: allocate the size advertised in smem_len
Date: Fri,  4 Dec 2026 19:07:35 +0900
Message-ID: <20261204100728.979783200@linuxfoundation.org>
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

commit ae14fe6f367a9779e108449b4af41791bd6aaa47 upstream.

ufx_realloc_framebuffer() allocates line_length * yres bytes but records
PAGE_ALIGN(line_length * yres) in info->fix.smem_len.  ufx_ops_set_par()
clears the framebuffer by writing smem_len bytes, so the write runs past
the end of the vmalloc() allocation whenever the mode size is not page
aligned:

  BUG: KASAN: vmalloc-out-of-bounds in ufx_ops_set_par
  Write of size 2 at addr ffffc90005518600
  Call Trace:
   ufx_ops_set_par
   ufx_usb_probe
   usb_probe_interface

This runs from the probe path, before any client can open the device: with
the fallback mode of 800x600 at 16 bpp the framebuffer is 960000 bytes and
PAGE_ALIGN() adds 2560 bytes that were never allocated.

Allocate the page aligned size that is published in smem_len instead, so
the buffer covers every byte the driver and the framebuffer core can reach
through smem_start and smem_len.

Fixes: 3c8a63e22a08 ("Add support for SMSC UFX6000/7000 USB display adapters")
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/smscufx.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/video/fbdev/smscufx.c
+++ b/drivers/video/fbdev/smscufx.c
@@ -1319,9 +1319,10 @@ static int ufx_realloc_framebuffer(struc
 
 	if (PAGE_ALIGN(new_len) > old_len) {
 		/*
-		 * Alloc system memory for virtual framebuffer
+		 * Alloc system memory for virtual framebuffer.  smem_len is
+		 * rounded up to a page, so allocate that much as well.
 		 */
-		new_fb = vmalloc(new_len);
+		new_fb = vmalloc(PAGE_ALIGN(new_len));
 		if (!new_fb)
 			return -ENOMEM;
 


