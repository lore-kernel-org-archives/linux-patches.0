Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868666;
	b=PkqWoGXbToXCsOkI39vSosrEdgNHBqRL8WyUujUNeZ9xm2PJgT0rJgUy/zLsSuBGg0yJ
	 3BXeSd/TjDq1jGVKwcvbo6X5211hsMun7DaZOHhQV3ax+onT6JmG2Zwooi/+jranvlhDE
	 uDwydGYpoLtTYoIdCcurv3p005r53Vnwn7Sh21NG0A5fiPIR4O+ARkIKCYbqsNxu8HqaS
	 VZvQa/R/nhskCWl8xQiHUgK1RByCW/Xf2Ltjw5X6FEzWusRefOnHOh6FV113MfS0VXE3O
	 dPCSkjXNUR3yMXKus7oROPXrB8uyRCbTuNf6KqUt/qF0mF0oyqcVGQ2GHmMQFrrfSnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WBwF9vWeFJbVL7y0N7mXy4Z47yduzYgT/2Bd2C0Ikuc=;
	b=NdhO9/bqR7Xuiwv7Lf2XgnkL8wvhuptjnhLDGmFK8BVAD1+Jou8B0icKEwyK865OE20R
	 PjcMKRFMcUtYJIUN5HtJsXQpJ4iIRED/C07yc58jToJH81E0Rumyd4ztYH0t0d7oBRloK
	 YCPkEjHfA3NjnJaLSE7UGu6R0m/TfM+8YxZR8h5dkUsZWVrG1knKYTukf7A7VuuLxLGPk
	 uEpDupJx5+2dhPeYCqubhgkyN+L/AJWH7/CDWo0svROKJzORoczcuN4w3edQeh69FFvgd
	 T9AKgcdy47+sNvMLNFVefHGHaIdVu4IV80JpbJnQ/OjxVbaG+093oASVutZ+5r3IwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tA+dKx1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5184B606A31A;
	Mon, 21 Dec 2026 15:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tA+dKx1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B232E1F000D9;
	Mon, 21 Dec 2026 15:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868666;
	bh=WBwF9vWeFJbVL7y0N7mXy4Z47yduzYgT/2Bd2C0Ikuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tA+dKx1XXMWRfG01ISHmaEYi0cHVcWPTpxOhRpP8aeAitKuHJWNJUyPfR+HVKHhYi
	 KNSbgaeo7BIneJTkx+Y0masEoEG9d4YKydUKXdHBnKIINry4f3N9UW80Hs4Y2B3WXq
	 sRDbsAEATT3f0PYcvmsHNS7eTdA7ojrvKa7Ertto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 089/359] pmdomain: mediatek: Dont power off default-off domains in probe cleanup
Date: Mon, 21 Dec 2026 16:49:49 +0100
Message-ID: <20261221155108.119142885@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Placed the MTK_SCPD_KEEP_DEFAULT_OFF guard before the existing powered_on check in scpsys_remove_one_domain(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index c8d4778426b04..33f37b72c58ea 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -1087,6 +1087,16 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd, bool powered_on)
 			"failed to remove domain '%s' : %d - state may be inconsistent\n",
 			pd->genpd.name, ret);
 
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
 	if (powered_on) {
 		if (scpsys->soc_data->type == SCPSYS_MTCMOS_TYPE_HW_VOTER)
 			scpsys_hwv_power_off_internal(pd);
@@ -1094,6 +1104,7 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd, bool powered_on)
 			scpsys_power_off_internal(pd);
 	}
 
+put_clocks:
 	clk_bulk_put(pd->num_clks, pd->clks);
 	clk_bulk_put(pd->num_subsys_clks, pd->subsys_clks);
 }
-- 
2.53.0



