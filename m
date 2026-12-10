Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911132;
	b=vJoVHGzIIoY0JILdo6Q+czm4JXMlwSZxPdkGo9zVv8O0NKjEjYmndGb5ILu3sxGqDm6x
	 5FsqGB5TEHQ6RaBACq7My4dIQvJL8IJI12NEuR6TiCH3ef1XugmPB9fKAegBNmn4p/fRG
	 0CjHmZ2N7WtrTcaD1XK3xydQGFBbGMfPUSi1dJ+fOX0cWWC/NDvWGPCJ7peXO3Aa0DENY
	 ij9m8MkvGX9qsPtAqk/jJcOSFSdOvpAwOdNdEBA7QaqPsaq72yoyiSnLkqXh4rfgkdhrW
	 4tR1R9GOMPlMKzXCaD241f/XH8UnjVA8TUczd6aZjICsOaoOTPRNq8sIp6MZvysoXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HqJJZp7c26oKWrbONo6mMOfJqM9NvQVDd5DVoPQzpKI=;
	b=fgRXdAMZSo+5+hIDHCbHz+sW/PyZbhakU6KbjcOxV9K40OlGxaCEg+R6O/oxfg7SB3Sa
	 l8mAjiFtTSzl1DODGOw9tbK2qmpA7RcuP114kWciCHvFn5xwHXT4Aki1Poi3eF6DyRbC7
	 HiR3hOIaeay8ryR5ds/QhusC+kakxtgXGI+e/zMFBs+IQXW8oGWrK5LHN10fWX8mJ248S
	 bijGYuoW1zhjRAqbiu1xQp1fBsphRyTcIiqG559E8BnbtfVSRB+6awWWkh7qup+7np08d
	 i+7WDXNAjAUmksnmv7S4F5y/R3V2RtwVhOpN8v1nm9xaZ5J2rYkEEK1R6xKfh4D8HXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wuKEs3iY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046AF606A31A;
	Thu, 10 Dec 2026 13:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wuKEs3iY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B05D1F0092B;
	Thu, 10 Dec 2026 13:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911131;
	bh=HqJJZp7c26oKWrbONo6mMOfJqM9NvQVDd5DVoPQzpKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wuKEs3iYlh//cx6L5vTAIRP1gzSk1vslvMl4w0bP0ONqhmj1mWvB9YbvdhAae9ZHd
	 OUr2Ufbnl4koaVXidwta21y9HaCunMwsVZ3PdfToH0SpQ8CM5PQn448+1d5B7EXsKn
	 Fhe+BWy1IH2/fxz5UF82bRUE3jzl6ruwI7+gnF24=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 357/509] watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation
Date: Thu, 10 Dec 2026 14:38:24 +0100
Message-ID: <20261210134032.808404692@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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



