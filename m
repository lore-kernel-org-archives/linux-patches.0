Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382363;
	b=nin3ULR2Nhldod7UIJYnAFvkFrK/C+F+O/S8HyRhy06nxA1VEWRzPNwK6XWz0ODXnvUe
	 cqGkV2WpQWDEpf1ezMRJ2iy26DkLr1r4ms6IzDHpUrFs2W8exoGuuZJjE/HYSQkTKwgeR
	 pN2GnmZivPW7RJnhaS7FfIV+KcWd/qlCcFNsU5N+/X7Mh0p162Fp/2IMkXIskphVX+2pK
	 QdpzZJh0el2YZyaRz4/bszOee633UZyjk11hyYEveykH5Xqx/7o1o71QORABtd/fEdNk5
	 p4KU0QPqYG0cPpsJnaPpY9er/GirGXXZ9xeDRUWZ1czf/4a32u/lq82MDIaM1PPvI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tX/hjHOfsh1qoE9ar9AI/WwglPoaFG7TmI6TJaRj1Qk=;
	b=wML4AJMgDedUGPG93OYlTH7ajfCGK9STSQ+b+osjZTbMPjZsVKuHK2RK1GKleaGVXybF
	 ji4nAgTClJMN9Um9CCnxfXK7/CO/Yec1tuwNSB4p26+OngVszaKg9taN65tOsIfwCcodd
	 dsYZWDNt6644OHVOKO+kj7c8j779HEcLxP2u3zf+CnvNUSRc24qDnMEmA60zA5nKcLpSS
	 +Lp1VMY0z3q+UwF+y1KNPenVdhgYwisPs9tmNeknsWpbhSYzzKJW7CBnik0xacqBioWqW
	 RXhpQdnNSdIoIJXI2w1mtXvZBA1eryj4c/TUAjXzibhJzsv/vcPv1SZsuFbSSDyH9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M31Ofjrx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934A7606A32C;
	Fri,  4 Dec 2026 11:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M31Ofjrx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0BE1F000CE;
	Fri,  4 Dec 2026 11:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382363;
	bh=tX/hjHOfsh1qoE9ar9AI/WwglPoaFG7TmI6TJaRj1Qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M31Ofjrxz882c1jM0XvBdXxmR6XVmgIsvG990/NGaVNYLXAmirob1/kD417PWuJ79
	 J/aVZhSiVEpMogLUDKi21rmH524LBIJKWmztY7UFvYbSyMWCDxEU892f7Gm2xgk3br
	 RERn32tKAFV4r0jb4s1792yj0UUKYn2qmhszmoV8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 422/703] fbdev: smscufx: allocate the size advertised in smem_len
Date: Fri,  4 Dec 2026 19:05:21 +0900
Message-ID: <20261204100639.051046961@linuxfoundation.org>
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
@@ -1280,9 +1280,10 @@ static int ufx_realloc_framebuffer(struc
 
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
 


