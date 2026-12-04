Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379802;
	b=0HEtjxzlBEnGwFS3qJ5thQTlWktFvECWzA2UZEPJTaxqA9hK5+7olMo5ht4VzivO3GHT
	 bE4FiDi/8s9uojOjFo1+yFYBMMMNsN6bOq7aRXFgd/+QZuH7OWYKF/e/kk4/EiF1u0M/w
	 YJqH1hkHdjeA6J/jYnFqJhbdL0B+d73/ti9ExImA0elUuwjb2Xq1/8MDnFgAGPOzTroWS
	 C9kNXS95pYS2BRbJYwSisMpdUkXvuc1zoZwfuGAjMWs3Zcw2eQj5EOmjE7WbBl4bxtgjb
	 ZpLfQX4A4PgcRm36xsUMsASfYwY36ItHE5OqspFEQZh9bwp4mTeehf0vAs/Lk9jVldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=umxiElcD7yr37R/wfZwFITwdcZWfkPYjr2QwloEEIj0=;
	b=nvUtzDpILBFE0G2X2AyZSO0GcFcHU65X+AlyYEUQ6JGT6+XZ8Z/aErHflAeTwMuFhKPU
	 EAPnq5PDnuHIcxXZY5rQafbNizPW6BwHih9G8By8E3DHSbGeGtISs52GCYrxBCwqei4iz
	 CHYYJWzy8KUc/cNMSpgGimBLuabmkDZOj8lGf3DwVp9lb5ZP71lCK/YXzpuk9QLga1wPc
	 or+njrL7madvw0Fg3iLZCm+xWA3QSOdcWHtBzag0w2oNZHTqHJooZ9zRBeyXF0ElZVnwl
	 yIV5WyAOtMJbHdr2BJVqCEu4r3nguhF9z5cJGPdIyJnBf2xiMOamRGbRJB0P8Zb2jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1f6PvLtn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA3D606A322;
	Fri,  4 Dec 2026 10:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1f6PvLtn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC3B01F000CE;
	Fri,  4 Dec 2026 10:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379802;
	bh=umxiElcD7yr37R/wfZwFITwdcZWfkPYjr2QwloEEIj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1f6PvLtnjiryKC5bGIaVPTxOPJTQUUdUgI/owS7Y+a9Ee2dgfywdzA7yySehRtfjv
	 aFhFar7tIi6FQFnmrIgNC18Bn72LyHt639pzzzt0Ove0r70LpRcb41nIkIeGhA++MA
	 i0JcsArwzAAEyIJC9/9Xp/GGDX7oma1mCs1pWU8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 066/555] watchdog: rzv2h: Use pm_runtime_put_sync()
Date: Fri,  4 Dec 2026 19:01:49 +0900
Message-ID: <20261204100609.780244980@linuxfoundation.org>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

[ Upstream commit ca800e625d18a9f5b19f94ab837ceb3fccdca22f ]

pm_runtime_put() may trigger the idle check after pm_runtime_disable()
is run as part of devm_pm_runtime_enable()'s cleanup action, leaving
runtime PM active.

Use pm_runtime_put_sync() to ensure the idle check runs synchronously.

Fixes: f6febd0a30b6e ("watchdog: Add Watchdog Timer driver for RZ/V2H(P)")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20261001165201.763882-3-prabhakar.mahadev-lad.rj@bp.renesas.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Replaced pm_runtime_put() with pm_runtime_put_sync() only in rzv2h_wdt_stop(), dropping the RZ/T2H-only hunk and its context lines because that support is absent here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/rzv2h_wdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index 2342e29962d23..1ad1c326084fb 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -140,7 +140,7 @@ static int rzv2h_wdt_stop(struct watchdog_device *wdev)
 	if (ret)
 		return ret;
 
-	pm_runtime_put(wdev->parent);
+	pm_runtime_put_sync(wdev->parent);
 
 	return 0;
 }
-- 
2.53.0



