Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432983;
	b=LR4a64SoiQoNk+z0EM61QzCblyanXT3w0o9dF1nfPd/doqCrszgqYQQauPZYDA7T2knB
	 t0i55P2xB6xp1cbo4V9IHWzXrlI6UbiUZ67J3zJRBhLU1yZBK/r+xMmelOGZbKfdTurUC
	 buK7QXA7E3EUYdgTi6lfoon2ZOSmez46EBReJTC9wSTBNc3VomL44la/d7DHuICC2cdhU
	 DBYLGO6dCQiZGrHGBKv33rvgb3BY+AJ1tBM93/DT32OAgO8r6jtgUhngXXiq9WyiaUgPq
	 yal+cl3qDvQyT8BBDQ1U0v2m1vokM/ItyvE/cd1qDuHGXFDdKNo+FcJ+/5vjHNOn3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ewPyndZUOI2uryacsRqXIsnoKs1FzCBBpIbIvHZssWs=;
	b=kazqXXgo88HHvuq0jr+gu80OCueONtn3qmgasTdBnpuszgNtBH/ZdloS9joJaUgZXsHk
	 Nq/BaLcEx4tqgZKwsI2jDvN5SXtN3Wmn216XI/RLQdI5ZvI4fdMXWwolpSLxpZXXBBxY6
	 tZKSpD16wZWVa+eE0i650po49JtnPq2KTzl0vTn5YHAOvis0uyweEvQSj7fZipGSqh4Uy
	 K04NM04hUGBWGBgXf8WB+wKMr65QL7+NHTpiW+TDelusdwUOqqNJBKI4tFMOzS8gCoZBo
	 Nv6iHXJhI5fBc5r/BIngdtERpTDEMHS4XLD31OKyfaHUmGJS9g67l/tBrlhKukfvTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JXGX3B0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5D9606A31D;
	Wed, 16 Dec 2026 14:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JXGX3B0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F251F00936;
	Wed, 16 Dec 2026 14:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432983;
	bh=ewPyndZUOI2uryacsRqXIsnoKs1FzCBBpIbIvHZssWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JXGX3B0ZEt7QUgok3uTBPahZawsBQduvDBQd33W92VnWlY0/MVNglp/diDL0AEITL
	 XUiL1Od2mw1aE+qhHjx0BnxjZHqENidKfO9ZMnMNOSdEcNVRHLf0JA1WxHMCv01o1W
	 UW53oBkctaw740h1yoKuG4g6yVawxsdggLgYCqbU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jon Hunter <jonathanh@nvidia.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0044/1124] usb: xhci: tegra: Fix missing semi-colon
Date: Wed, 16 Dec 2026 15:36:25 +0100
Message-ID: <20261216145343.787249747@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Jon Hunter <jonathanh@nvidia.com>

[ Upstream commit 972454cf4ecb645ab411c15d3e9809cd72877065 ]

Commit 6d45e9556d4a ("usb: xhci: standardize multi bit-field macros")
updated the Tegra XHCI driver replacing the HC_LENGTH() macro with the
FIELD_GET() macro, but in doing so dropped the trailing semi-colon. This
still compiled because the comma operator joined the assignment with the
following polling expression. Replace the comma with a semicolon to make
them separate statements.

Fixes: 6d45e9556d4a ("usb: xhci: standardize multi bit-field macros")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-8-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci-tegra.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-tegra.c b/drivers/usb/host/xhci-tegra.c
index 6f235d1e117e8..f1cc719088a78 100644
--- a/drivers/usb/host/xhci-tegra.c
+++ b/drivers/usb/host/xhci-tegra.c
@@ -994,7 +994,7 @@ static int tegra_xusb_wait_for_falcon(struct tegra_xusb *tegra)
 	u32 value;
 
 	cap_regs = tegra->regs;
-	op_regs = tegra->regs + FIELD_GET(HC_LENGTH, readl(&cap_regs->hc_capbase)),
+	op_regs = tegra->regs + FIELD_GET(HC_LENGTH, readl(&cap_regs->hc_capbase));
 
 	ret = readl_poll_timeout(&op_regs->status, value, !(value & STS_CNR), 1000, 200000);
 
-- 
2.53.0



