Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870190;
	b=Dv3JObehQIkTtlGovdX5HZL+y6zLhFBttbEWNQAhL0Wi82QH3BoZiOgdaPfgYU5ATpd+
	 jQw4Y62+Mk9FlSLgqiBNWDSxSKLpsuC5+yqZTvfcGGpPXUg3ZaBH1cTp+39lzjq4EFgSW
	 877QJxL38BpYVw4BEIQKkJTFneUHga0jc8vwqz2TbQwgFgiLz0TtkS1L+ep8SJOeFYxgd
	 dF08zbXrZcvaQTuv2+NNQGaHRNQTZ1mXE8vDTXLmgxe7/ubCATPUBrwAY7FPR17hbgoye
	 USJvZdO/c7CUHRbiRThwlXN4IYVIF+/hXqwTNIUvaKZU/nCqNyfANO7zkUvqm9yB2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WdfTz8aQCUyraZDwjAfkkLWgeYf6FiZt2XuKZPy77Zw=;
	b=BcnhGJcF0rTyxgCXTtyk6W0ScHKRt57wkC1Yvr/WAJxlTVaLl0u5tD/wSKnz7f8P4V6u
	 Wsi4VDSlpAsmUwNhvJlxbGEjhGjKa9gvSDdCST3N7xlT6+XgMbiAreYNWqiTIR3f7csB9
	 MZYPeMERyTGeMMRHoKSyofY8yuDBM9NCYbFN/TA1mMlFAe+zVdVSmRcCg73bJ9kwRYkOg
	 F7gT8BBCHwkMbhY31p+kC7ozJeTwBO30GKarEmhDAhhaSDNkatkWCit4YxID8Pt3+gS0J
	 xMaxa7tile0uqO1WmGZZyl1KSXGkDe780egqxYn8/CiC3c4SiHN3IPZt9Six51+k7jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2WE1x9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411D2606A31A;
	Mon, 21 Dec 2026 16:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2WE1x9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30F21F000D9;
	Mon, 21 Dec 2026 16:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870190;
	bh=WdfTz8aQCUyraZDwjAfkkLWgeYf6FiZt2XuKZPy77Zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k2WE1x9vFJny+QcQktbGfnqVEtdZAdSdcLpeu7qJeEJ8VUI5wQtT2sfDLFEozoqwu
	 ofsg9lcPANSsx/7CU/su05Z8Z4qVE8S12p0VZzrT74FGuwzTUGiDhWr0EOR2YyS0Ke
	 2/BK3SDLxQDcFpxAI1fqeZ5kkkXEQPhTyuH+zzLI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	bui duc phuc <phucduc.bui@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 320/336] watchdog: orion_wdt: Propagate errors from optional IRQ lookup
Date: Mon, 21 Dec 2026 16:54:21 +0100
Message-ID: <20261221155110.824389529@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit 3bbbeb7fddf54a7d7116b2defe0a63a9b583c84e ]

platform_get_irq_optional() returns a positive IRQ number on success or
a negative error code on failure. For an optional IRQ, -ENXIO indicates
that no IRQ is available, while other errors should be propagated.

Propagate errors such as -EPROBE_DEFER and -EINVAL instead of continuing
probe without the IRQ.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://lore.kernel.org/r/20260810082606.42623-1-phucduc.bui@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: 196df36d1e82 ("watchdog: orion: clear pending timer events when stopping on Armada")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/orion_wdt.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -622,6 +622,10 @@ static int orion_wdt_probe(struct platfo
 
 	/* Request the IRQ only after the watchdog is disabled */
 	irq = platform_get_irq_optional(pdev, 0);
+	if (irq < 0 && irq != -ENXIO) {
+		ret = irq;
+		goto disable_clk;
+	}
 	if (irq > 0) {
 		/*
 		 * Not all supported platforms specify an interrupt for the
@@ -637,6 +641,10 @@ static int orion_wdt_probe(struct platfo
 
 	/* Optional 2nd interrupt for pretimeout */
 	irq = platform_get_irq_optional(pdev, 1);
+	if (irq < 0 && irq != -ENXIO) {
+		ret = irq;
+		goto disable_clk;
+	}
 	if (irq > 0) {
 		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
 		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,


