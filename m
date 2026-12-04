Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386742;
	b=TQukBzbg3ST+esqY9u3KIcs6hD7ZfB2N1F0nW3ngGFDJBuscTarTBM7NW6ip40sRPwO3
	 CN+MR4jzqrKXFz40rWI1AVclYf/ndYMTXcsJ5aKDnqfKrJP0MFT7b2EZy2PiyAIuwgXqR
	 EiwUIG8VJr0C0LOYvgw+XSBrCeXT/64gzccbcDhsOdWEK781kRTpv/umtfV+ov8X+UhdH
	 Ku4XTlSHpK3l3qnrNOY17FB3hQlJ5eZr+H4EeTP8D4zXBJWev/y2h/qj09X94VWlI3N5l
	 RwWeiFoJ8YRicCM670mlN49kW6+oTkhYmCFyq18ROphU0RJG7N/UPiH4Zn+0c2n3v6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yj+KWhs8UtRweczSat/5HmgVGTTx+cG+fekOFO6a49s=;
	b=rQhbD5qW8gcQ3whY1tqZiGZL8OwDfJpCh73aQYcoOIyZkikXD9xykwxe793MDIM6lqwY
	 bRP6+YjymjzzahV1BOIJKOyr9KWTpYtF3scq3Ks07pUDvtZOv7B9HfO11Wtb6k/wS+R1N
	 FQyS+5CECKR7bR+jtFWQjFyPGJH42ScVtX85+uKB/zL7K8s2m7Mg8f66kKmGyioVqcG+R
	 cYUKYSPAZd0jbAvPRwCQheI6QBTWKDvT8JuMyFffPCRhe9ZqFTp1OWuMbmBt+TopFrHSI
	 Ysj+2JeOA5vK7KSSNwESWa4Gvj9mMfujgddrJOPaJBfIXL99y6e8uXmZdsInydQuyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m3h+H6Ls;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C646606A322;
	Fri,  4 Dec 2026 12:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m3h+H6Ls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973741F000CE;
	Fri,  4 Dec 2026 12:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386742;
	bh=yj+KWhs8UtRweczSat/5HmgVGTTx+cG+fekOFO6a49s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m3h+H6LsLK8I13hQcbfv0Vvgv5Vtb9opfsTraR/TdqEyWltisFPGBhVmEYeFCvstX
	 SiSRITQDHX+WED1nU056iGovnAqnG+yEVe3d9chZBzcu+PD5fx7rWjM0JA/eIOtkWp
	 3pTu2pAPz7umSLBLRmkaVtgX1RqwwMPbWO34KPsE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1094/1167] vgacon: Fall back to the dummy console if mapping VGA memory fails
Date: Fri,  4 Dec 2026 19:08:41 +0900
Message-ID: <20261204100730.689196280@linuxfoundation.org>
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


