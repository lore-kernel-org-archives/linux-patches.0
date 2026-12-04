Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382630;
	b=ndN5WuPYsPYVM/RqNwLn7obXB+Haj6H+lyIIWR7ktpgDSHobNzLye3AKuL8cBR4wujkB
	 YVwkPFxhvPDpTWp2/KlDgdagy/3zQW1GpX+h4+giJH01GEl82I0Mg+vFnmPHv3v7MxNCi
	 3gIFfcrIXEnpK8utUSHinHwubToWPR5rLC7S+tTalgCp7RsAOCMyleb0iVU0z3e+uce8W
	 BmJNcxELnEj1ZfC/Ct2qhq9DPjjt6x9JCNZjIaGYO5zz85xT5RTrlnnlT3AiebM4JOKX7
	 FtJaagcjCcGgEKe2scWwzDUYDfnLTdwEyYkNvUADUEOciNhlXVKBEYXTnduzzWe5ypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVfXoe5nHx8UwUcukHeEIL3nmSbMdhQ7RyOKE1yaVDI=;
	b=1uy+dzbcp5Xqh3NWrbxs3apv/92nkctgEXqqz39/bwXv8BEpltEvbBET/TyLm0ZO2tLe
	 eO9dpTMqqFfR+ooFNB4pVbT4JoLXT2uHrJ93Fx6NGMJ2Kt1u35yTweFZL6tL0Rf8oP5p3
	 +nCo89Y1XvzJQuplUXzJSNzDwsZyiujcyPxTyxCD6XUoyPqRIGQfUBGZnVtIlgOucupLT
	 sLwRHPXnsMh/+fyp8GA1sSOOmo+hSAB3o6NYoq5XixzOEXBD7t3bIs0DQagtUfYKxYLc9
	 EBAC/dLR6AWD9IU4GTz5D9z1xyJ4JVmUp/EYJPe7C4mtSu2z5QkvIpdkJqBPV/7nADg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="P7lk/wP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C83606A32C;
	Fri,  4 Dec 2026 11:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P7lk/wP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E80F1F000C2;
	Fri,  4 Dec 2026 11:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382629;
	bh=DVfXoe5nHx8UwUcukHeEIL3nmSbMdhQ7RyOKE1yaVDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P7lk/wP/sG+c9P9f3E6XjSRDLYIkT/Rto7XVlzSGnItDHMN8Zs2A5n8z2WMc9/0nU
	 QQAtoqjuUWvO5miB+IyXz31Nh+x6DO3JJWc/VkVRTioC/xO7fUx+LmDYnQ55AH4WAC
	 gTOIiuVt2AQiFxtVGHnLAUA+FrLWmyDGYCgc96nI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 534/703] vgacon: Fall back to the dummy console if mapping VGA memory fails
Date: Fri,  4 Dec 2026 19:07:13 +0900
Message-ID: <20261204100641.993695498@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit e3512c7628621f7048a9615d21fd7cf63173c518 upstream.

On Alpha, setup_arch() registers vgacon whenever CONFIG_VGA_CONSOLE is
enabled. On Marvel (EV7) systems whose SRM console is serial, no VGA
hose is set, so marvel_ioremap() finds no hose for 0xb8000 and returns
NULL. vgacon_startup() then probes video memory through that NULL
pointer and oopses in console_init():

  Unable to handle kernel paging request at virtual address 0000000000000000
  pc is at vgacon_startup+0x174/0x910

VGA_MAP_MEM() is ioremap() on Alpha and powerpc and can fail. Treat
failure like a failed probe and fall back to the dummy console. If a
VGA card is present, locate_and_init_vga() still switches to vgacon
once PCI is up.

Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/console/vgacon.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/video/console/vgacon.c
+++ b/drivers/video/console/vgacon.c
@@ -324,6 +324,8 @@ static const char *vgacon_startup(void)
 	}
 
 	vga_vram_base = VGA_MAP_MEM(vga_vram_base, vga_vram_size);
+	if (!vga_vram_base)
+		goto no_vga;
 	vga_vram_end = vga_vram_base + vga_vram_size;
 
 	/*


