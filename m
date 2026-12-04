Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386696;
	b=Hj/SGD9XwlNqmDNSxkdIBrbRIOMfYuiXFcGudZpLl8LUcIlBr1CfnQ2KSkp3Lc6kwmQE
	 xkGcQEOZAHXhq5oHkO8kPAObPMv6fNoJwnpCHs8MXTK7cudEWQfyqy2/V0bSZR9mlcD7I
	 g+BEyFA2QtOYVpWwy1IGYVRcAb1DUSLEH+aBf61LUhAgcyGPryQaICoNOtJDVl/37I4L9
	 niwpMHAvTQ0UyHI71KqdI/Wl/yEMyJ0EByBSYOqxMBcWE+NxyLpul+7auPwmwC+XjxrCL
	 Ackc/CM4012dDHD+M+4m4g8wcQBEvleFNPu6nBhQSup/lQr/oiAlT0m9ObSX2QcJ+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3jcE6LooDEqFGrBRviYq+DkPwXwSYjGUJGLvsTykIpU=;
	b=lzgw35+nfhejfR99oYuz8dEN1lee4S4/fwqaIPTCnlNkYhiZS4m1MKgQR4jbGLhmm9iy
	 WMi/xm2u3Nw3h0e0SK5F2U0bC0udzjXXAnDCcWE/iWaB2hq80P6QRHQFrWY36FlcVeYUG
	 Wlf+azCM4TdLBM+fMHAWLj0/Fob0T9mlmw8YUwulPKMXETUSDBOW5TAA4LPBw1v6b65lz
	 IKwe94rZA+/jdc5l825cixzA3Fmltp9tTVcUqWJlw8kYGYR5dyGeNSDa9RDfeLuIKfRxt
	 DxlN5Rq6gQ9ehxfjH0BiEsYOviBX0O/FGVsfPKmVbGri5fYKBEwuR/ESKDtJc9p/Igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Tzec+zI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12870606A32D;
	Fri,  4 Dec 2026 12:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Tzec+zI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2BE1F000C2;
	Fri,  4 Dec 2026 12:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386695;
	bh=3jcE6LooDEqFGrBRviYq+DkPwXwSYjGUJGLvsTykIpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Tzec+zIx/z2BeECQ1LOIFdj0Epj0piYNZi8TkcaWBINXMudLolRJQSJv0VAmT6M0
	 OTbxxhGGHkl96lPliwyCf62tVFBI9rHD4pLcdyd/braENvQEdHhoCR4TbfhX3zeYuA
	 VMeOBhwIZw745K4qgiJjDiyafQZh2oBKR18pH/iQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tim Douglas <me@timdoug.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1032/1167] fbdev: valkyriefb: keep the framebuffer mapping size fixed
Date: Fri,  4 Dec 2026 19:07:39 +0900
Message-ID: <20261204100729.081147904@linuxfoundation.org>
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

From: Tim Douglas <me@timdoug.com>

commit fa9bebccf45571bd710b0591359b28d5354e7e7a upstream.

When /dev/fb0 is mapped before a depth change, as with Xorg's fbdev
driver, the mapping may be too short for the new mode. At 640x480,
a full frame at 16 bpp is 600 KiB, so drawing it through the
original 300 KiB mapping from 8 bpp can fault.

Set smem_len to the usable video RAM by subtracting the 4 KiB offset
already applied to smem_start, then keep that size across mode
changes.

On a Performa 6200CD using a kernel with local platform support,
a write past the mapping caused a fault during an Xorg test at
16 bpp. With the corrected mapping size in the test kernel, twm
and xterm were displayed successfully in Xorg at 640x480 and 16 bpp.

In a test on a Quadra 630 in MAME with Linux v7.4-rc3, /dev/fb0 was
mapped at 8 bpp and the depth was changed to 16 bpp with the original
mapping still in place. A SIGSEGV was reported during the 16 bpp draw
before the fix, and all 480 lines were drawn afterward.

AI assistance was used to investigate the mapping size and draft
the fix.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Tim Douglas <me@timdoug.com>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/valkyriefb.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/video/fbdev/valkyriefb.c
+++ b/drivers/video/fbdev/valkyriefb.c
@@ -510,7 +510,7 @@ static void valkyrie_init_fix(struct fb_
 	fix->mmio_len = sizeof(struct valkyrie_regs);
 	fix->type = FB_TYPE_PACKED_PIXELS;
 	fix->smem_start = p->frame_buffer_phys + 0x1000;
-	fix->smem_len = p->total_vram;
+	fix->smem_len = p->total_vram - 0x1000;
 
 	fix->type_aux = 0;
 	fix->ywrapstep = 0;
@@ -523,7 +523,6 @@ static void valkyrie_init_fix(struct fb_
 static void valkyrie_par_to_fix(struct fb_par_valkyrie *par,
 	struct fb_fix_screeninfo *fix)
 {
-	fix->smem_len = valkyrie_vram_reqd(par->vmode, par->cmode);
 	fix->visual = (par->cmode == CMODE_8) ?
 		FB_VISUAL_PSEUDOCOLOR : FB_VISUAL_DIRECTCOLOR;
 	fix->line_length = par->vxres << par->cmode;


