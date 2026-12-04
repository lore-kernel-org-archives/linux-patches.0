Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384025;
	b=YxxrNaMvCHMPYZ/PDPSQMmLVoliXJ4yrnnNLRyrtKCucj/lUnJ/lLaivxL4BnTJaGDYm
	 IpIMvhnAZDnREynvFsHUnb6lS9DhWFSE1sqcA+JPlthDO5Ff8h4sMQ+xJeJhTGyCGNnj1
	 jk2S0Ob7HBUhlsGya1L13oO/iv71VA1eG9rnzZCo06/4uu1jxlCKcnPodCD04sUj+Qupc
	 P5oibMM/MFn7DsNfaC961uyM/0PKJLGKpGSVnljVr9uj8CEMMf1uDFG1jJPtogy9aYbDI
	 t6lpTLLD52ivlLtgQ6KNTAl9i3ehnM/uGCcnwYrF1DnH6Opig8ex312ApKuKYjzcYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=poI663a2cnqsTJCGke7RaM4LqS8J+UVeqqcs6D5uYHE=;
	b=C3dtbh3VFFxjZPNk0XrIVOr1fyMqYxbyg5O7glAzPart3VCIHALcOSecmldhWsrrlwcB
	 GD94WfMPtYnFbGbyulbDjOyEFRIziuRIVCCp20SCaTzKb3S/VOF7bDGHlWfcm1QQs2zqB
	 LFh1roGZ+vLlM8FjLSZKSx2bt7sh390l7o93PU0BAOLjVzi82Oz5fS3KAAa3/V9v2M2E/
	 X17YSMvIIO8j6PHV/uyyEhyUo1ZvE2ryCIBLtfzu8/ErVbgStWF9SvYMvJIebICncKDW5
	 gGePvrhipRdmditOJgM9Fpl525ta60GsFF4yZV3IFoEBBqkZyAx9fvNSRnML5FPNkgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JIrRa6Rd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963F2606A322;
	Fri,  4 Dec 2026 11:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JIrRa6Rd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124881F00897;
	Fri,  4 Dec 2026 11:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384025;
	bh=poI663a2cnqsTJCGke7RaM4LqS8J+UVeqqcs6D5uYHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JIrRa6Rdr8VIyEu+3ukdYhoWG7xMfYWoP9f8gwjqOD1Dn6v5VkaQOfiKahl59G2vS
	 4jOxcGojOUqnjNs54XrGiq0XpV3PdYv7Zp/d4BmuhZLTYw0ul2QIDqeVkJk8cf8GYd
	 enGR2y/rMA8t+EbgJJ+XAseOUWjT7qgK4y6IX0As=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 457/555] vgacon: Fall back to the dummy console if mapping VGA memory fails
Date: Fri,  4 Dec 2026 19:08:20 +0900
Message-ID: <20261204100626.828061545@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


