Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381210;
	b=2NTeSUYcxUaOMHJqNiPoy8NMJRGldqIBs0k37bs7gmBlE9V8UrTVlcb06gfsaD9zFZHT
	 fzH0yCV9rpnRuPq+FkVA100G3zNMcX/uwHAh45y3DQAuRuVYKjFq/viYf9uiGcweophWG
	 EwTpbCrlN3LbCL27LhKzPG11l5hMsmtvbZk2FyLpYNvdPfo5ug43GeIeNPMgKXWMmanNt
	 4T3m7enz61McFJ76vBzZ/R+9UbzqFDdtopeXrC5SJq6CsRJEIZkvchg4e2UEYMEixBTJc
	 2hYTQ9rWr1WUdtVp5kK4NlHNZTrdy10P6JAmOSG7Lr4jEcrYsvJ/6KqueloFtgedW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJ59Qyj8hCTzcAzEFMQORllY59IX9vcsxfZHI9btvuE=;
	b=dQUISvFwfFF7gieIBOx0BVeaFDhZaPxFY7s1m/8xH5oCzj3L2r1ZCGpPfLCH1Kgo1+9I
	 k3Js4yBtvFZKVbdoYkkUrO5jLjOp793r/w3rsijRmX3wJJ2IafHJWMijVqMqV6oPUT0EZ
	 zCYMspIv4buZYRhSSGTzYvhnOn9EQSQaiwZxF3CXNrraIyIzbIR1glnrMde4KPft6PXTf
	 d1NWKDVKJQtutz7hWBN/L6j6bEVJrLkH8CGYMc0HOJ/pVLTOBxMMD6J+mCmdBxYzYs9X5
	 tnhiNb+K2LM5M3GzHpikCZ1ffzJ0fjPQFaDaOjwtzZ8h83TK+DebhW6S6qhWDdwYYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=waJ3jvSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE0A606A322;
	Fri,  4 Dec 2026 10:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=waJ3jvSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BAB1F000C2;
	Fri,  4 Dec 2026 10:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381210;
	bh=uJ59Qyj8hCTzcAzEFMQORllY59IX9vcsxfZHI9btvuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=waJ3jvSyDGGPr25jA4YxA7pSgpXFBYAnhgHOXYMb6P9PL7jaumR5j2mZlahmVlZIS
	 WN3qvxC9uypPzWkSHf8lB3Cl06AvLQFAixNGlmM5Pw0f1lMgeshyM8LEFNvZqpS/mZ
	 xJqYvPhQBnAeTIvnEqz9p44FiPt2J0IyUaMfeESY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 605/742] vgacon: Fall back to the dummy console if mapping VGA memory fails
Date: Fri,  4 Dec 2026 19:07:49 +0900
Message-ID: <20261204100651.191236150@linuxfoundation.org>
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


