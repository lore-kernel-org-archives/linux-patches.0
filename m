Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912441;
	b=KuFeCXIYOq0PCIcn33z3t2kN/sT6OJBRVx6QB/gLOuYqNQ4Wi0XHM/hIztvhV5UbcwrX
	 mAHqnf29lqV3JjzF7MMiueHJtQoo20hxA2P0Z2GQR8iSW5LdmO0koxp1+DWqu3TDRoEH2
	 YMlXlsB+hPLC7//8AhMQQa5Az8LlJeVGi6RTQkVYvmId/25Jc2EXKhGKyDidTAm+2jiId
	 rRcAWnmbsmJ82LHZiiqEb4axH0k7tbZxlWImAMcktxtTQN9E+XS2j/4jwrbaKqoUyVF47
	 1/bged7r98LfzdFOrEhV4kra4y8CKpComss3/EikudBZ+wvo7ieiS5nrUOC6Eq8yg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sPQ4wqJa0SRGxbSqAAM2XMhFDkSftiu3tORQ1UG0Xrg=;
	b=CKSQTlFXKEIxSG8xdPgVUaXhtYuimJTXHxsOelYOISNkusWq7YDpbPI6GVNn+Vhv1xIY
	 /8lANQCka7eLZdQSlWMGEolvCP8Dha6aHKqbMOwsYfRf/sqzKaqaFF0Z/5UMw1/12ciGM
	 eN6QMpkSBRHfkkqZ5edXwPI3Ics3lS6OaclDdCA0op485v/H+UNt/oQG7rHuCez0qGcME
	 yQo39ldSykReOjNx77tgBV1fOkRc9taqawdmja5pXpnOc1bRwMsvCX3mObTKBwu6QvtYm
	 7H3CIUWc9KKd3FRSAwWVLbQzkZfzPkH0J6eJEeWe+0/CpPyMsJG7Q2nciFBbeyBN14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c7jgd+qt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148D3606A31D;
	Thu, 10 Dec 2026 14:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c7jgd+qt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689FC1F00936;
	Thu, 10 Dec 2026 14:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912440;
	bh=sPQ4wqJa0SRGxbSqAAM2XMhFDkSftiu3tORQ1UG0Xrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7jgd+qt10dM7D9+r0EGaGGGH1VrMai4JOHTn4UczmyCwk5Eyg6yGT2/i8Zxz6ydw
	 ajTs9CYB7SdTULZEEC6LW4ssrvpJ1s6wFNfm8XU3kf+5bJLd7Uk5QNgWhTbuKwSCC6
	 SLEDQKOF6iyT9ngX71Zr9n3pRNyFrAUo7TUPOEv8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 308/588] watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation
Date: Thu, 10 Dec 2026 14:36:20 +0100
Message-ID: <20261210134039.946426045@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit c1d35f712ec3984389b44e518576c845452bd818 ]

For RZ/T2H SoCs, MILLI * timeout_cycles * cks_div equals 33,554,432,000,
which overflows 32-bit unsigned long on 32-bit builds.

Perform the multiplication in 64-bit arithmetic and divide using
div64_ul().

Fixes: 2b2069763527 ("watchdog: rzv2h: Add support for RZ/T2H")
Closes: https://sashiko.dev/#/bug/linux-441577c6-bf0c-46ed-bc43-676afdcc85bf
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203173039.1142495-7-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/rzv2h_wdt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index 537c62c18a935..321d7b6901b48 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -8,6 +8,7 @@
 #include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -311,8 +312,9 @@ static int rzv2h_wdt_probe(struct platform_device *pdev)
 	if (!rate)
 		return dev_err_probe(dev, -EINVAL, "Invalid clock rate\n");
 
-	priv->wdev.max_hw_heartbeat_ms = (MILLI * priv->of_data->timeout_cycles *
-					  priv->of_data->cks_div) / rate;
+	priv->wdev.max_hw_heartbeat_ms =
+		div64_ul((u64)MILLI * priv->of_data->timeout_cycles *
+			 priv->of_data->cks_div, rate);
 	dev_dbg(dev, "max hw timeout of %dms\n", priv->wdev.max_hw_heartbeat_ms);
 
 	ret = devm_pm_runtime_enable(dev);
-- 
2.53.0



