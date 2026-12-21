Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869590;
	b=eTub7B/OD6FHjJryqpOkLTIiFg5OjyrPpeh9Kg++y2k0/Cg2PdxW9fEeZgro/TsN7Bs/
	 Oqs7oUzE0Eby2ndc1XzGOr8twQO4IenQVM2DnmPXWda13CycM6VXwbm5Se4lRDHkMGo/P
	 6UrcR2+Un/8TUdWKWImwZN9kjrvy8dbjpX1hb1n+aOFk/d+9NZ7mPPCZy9Y+PouswRKvL
	 BOG6o1tu5yXKaodcpeqzUdcQZbksGbdtsArO7W4I72lgtExAiYDNYEAdGVCuW6K9V/0wx
	 /o51vG0WC3ITRkK18tTqIMNuxTJ8W5H4ollMA8M87IhHOxqYMwXAEumS0c76mILQ1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pjzkArUM2jr2I/t5CvbbESn2UxQZkAmb1YAGhWeXu3Q=;
	b=S/AFppxPcwhAudSBypgi2pJsgzCw2UjbQwoLaEWq4bNr5qV/zD5VKxJ9f5xizMSJMJ3r
	 WB2Q70IyxLBwGr3EwDWOjNIhGt75A3hpHO67mDe28OF39zMlTmBCs8AOdgVxEjsPyB/Nh
	 S2Ksv3ZZWKlPzlaPimVoSwwDsib3Vs5rjkxFq+hmd+QISmnavTh/DLtwrM5w7brhiQef0
	 +iWGEj+5+FOYXFqNVHlmZ9nNbFK88uvOJs0gNfF78JxaFEc6n28stV1euJ90tIoY/oXYg
	 tXL14fdGznBxI6+UTsBoc2scWGDVgbINAP7S4kDSmkP2uKmUJhsZCQ3DEK+Jla0dHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MEdf3LGJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3F8606A31A;
	Mon, 21 Dec 2026 16:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MEdf3LGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391CF1F000D9;
	Mon, 21 Dec 2026 16:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869590;
	bh=pjzkArUM2jr2I/t5CvbbESn2UxQZkAmb1YAGhWeXu3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MEdf3LGJSPnmi8THAr+rmFMAu5aGIvgm23YrIegtALAUKB0ACGbUEWQ66GHjltbzY
	 4hwNbvnVuP4QRQdddNy0rsYryUENO8hqAhVQVAE+GmBwEYh97SxjwuDjw8xTs34N3z
	 AnsbeVMsKb0j+5zLWqaue2lKFLRFExJZsIHmmeVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 097/336] pmdomain: mediatek: Dont power off default-off domains in probe cleanup
Date: Mon, 21 Dec 2026 16:50:38 +0100
Message-ID: <20261221155105.588264348@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nils Büchner <nils@buechner.me>

[ Upstream commit 18aa3ee4772f621c77d049c7650092dd51e219dd ]

scpsys_remove_one_domain() runs the power-off sequence for every domain
that reads back as on. Domains with MTK_SCPD_KEEP_DEFAULT_OFF are
registered with genpd as off and are never powered on by the driver
before the provider is added, so their clocks are not enabled. When the
bootloader left such a domain on and scpsys_probe() fails (typically
-EPROBE_DEFER) after it was added, the cleanup disables those clocks
anyway, triggering "already disabled"/"already unprepared" warnings from
the clock core.

Seen on MT8183 Juniper once the audio domain is KEEP_DEFAULT_OFF: six
clk_core_disable/unprepare WARNs with backtraces on every boot.

Skip the power-off sequence for these domains; only drop the clock
references.

Runtime-tested on an Acer Chromebook Spin 311 (MT8183, juniper) with a
7.0-based kernel (the hardware is not set up to boot mainline);
build-tested on mainline with W=1. On the device with the audio
domain marked MTK_SCPD_KEEP_DEFAULT_OFF: the six clk core warnings on
the deferred first probe are gone and audio still works.

The change and this changelog were drafted with an AI coding assistant
during a debugging session on the hardware; they were reviewed and
tested by the submitter.

Fixes: c1f3163d8ff3 ("soc: mediatek: pm-domains: Add default power off flag")
Cc: stable@vger.kernel.org
Signed-off-by: Nils Büchner <nils@buechner.me>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Kept the direct scpsys_power_off() call instead of upstream’s multiple power-off paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 5b3752043d8a5..f19df6dd54a7b 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -718,9 +718,21 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
 		dev_err(pd->scpsys->dev,
 			"failed to remove domain '%s' : %d - state may be inconsistent\n",
 			pd->genpd.name, ret);
+
+	/*
+	 * Domains with MTK_SCPD_KEEP_DEFAULT_OFF are registered as off and were
+	 * never powered on by this driver (nothing can use them before the
+	 * provider is added), so their clocks were never enabled. If the
+	 * bootloader left one on, running the power-off sequence here would
+	 * disable clocks that are not enabled.
+	 */
+	if (MTK_SCPD_CAPS(pd, MTK_SCPD_KEEP_DEFAULT_OFF))
+		goto put_clocks;
+
 	if (scpsys_domain_is_on(pd))
 		scpsys_power_off(&pd->genpd);
 
+put_clocks:
 	clk_bulk_put(pd->num_clks, pd->clks);
 	clk_bulk_put(pd->num_subsys_clks, pd->subsys_clks);
 }
-- 
2.53.0



