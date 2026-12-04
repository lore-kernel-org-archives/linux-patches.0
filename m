Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389434;
	b=deFaVjaTq75PH38WV/+ltLgqHEwQXu8L+12RYhkGW26tqtAcVMuTNtB1gccWOI3T5YSa
	 4Oth5YJ5aAQw4l537BUgScieg8GhU6Y9+e0bOw1yChKvGbaSXu+XTZDJwvrM8I2JrDOCj
	 54O2LhoyFkaGcPxVL0vcMw7+rmFP/wKWtC1RYoPey+eEYCEIzZuv5bK3GmirlhA3XfXB+
	 ryxp6YF0OMs4Ab5fajsNNAMPRMW3RaPmsAGKeaK/nKlBpCnvvlCJMcnk0itR2AJMYD44y
	 jPikd1vmIF1g6Rk1yUpXIeCqk3+u9sp322ow7MlU8B5ASq0VCBBHta8M5YOtMENYNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zvyKj5x5BK1b0B0uu/2fkxQSZPQVAlpcPnf5yNf8zho=;
	b=GMj2ttYna6g9VgoQ42bo4teUhMr1jGdhXGBI+dKuH4npNkLOvjaJ/8sit85HWgd6ZKXH
	 qaarJ01N/zh57WppoOpuHZHUNm7WJYJ6nuqgcEl/NzOV9AfaOR0ReRhJRwwe5lJvj+IxI
	 PjHWKHLABiiGTPJCTDKwlRS/T2Ectsk1y6QZ9Wm85b5TdOSMIkj+CdGrVznrEwrHc1k9y
	 i5JUOWLBOogPo2EG6BMnh1UkwGze3JraabybyfwREtES7eOzP1JMt7NzJEurDCHFdF2BL
	 RCwDjbfBfA/Z0oF+i/7FMaRCoER4l/qWhquur4ep8H/KBYlB+sKxd0mKdMw3CsKTwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PJ5+ggq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C7E606A337;
	Fri,  4 Dec 2026 13:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PJ5+ggq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD131F00A02;
	Fri,  4 Dec 2026 13:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389434;
	bh=zvyKj5x5BK1b0B0uu/2fkxQSZPQVAlpcPnf5yNf8zho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2PJ5+ggq5ZiKzbVofoL1hNRXEYOi8p4WF3QYcEWFtNa2RuYtN9n5X4nrLYVcE+ZUv
	 6Lt5KYdcIfmXsh2vzfLrd6lgIB8r+iowbL2tVMLNf/zgG02SZNgqyMWIpvAaFBR+Kp
	 nWVEF1Trcc6GmEMqcNHYecSjbUp61xgLAkg31brU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 0991/1059] vgacon: Fall back to the dummy console if mapping VGA memory fails
Date: Fri,  4 Dec 2026 19:08:42 +0900
Message-ID: <20261204100709.667858344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -289,6 +289,8 @@ static const char *vgacon_startup(void)
 	}
 
 	vga_vram_base = VGA_MAP_MEM(vga_vram_base, vga_vram_size);
+	if (!vga_vram_base)
+		goto no_vga;
 	vga_vram_end = vga_vram_base + vga_vram_size;
 
 	/*


