Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435206;
	b=DeWSb+hAmBaHHa2k4DCO3InsK3BoNOMiR2UAkPGL/sfPQWceKMsxyUq8g8upCrQbh486
	 jore2+0MHUXb5kYhK6BSMRpOS6BxR8D+P6aogNuzAuuLb3gdsm5VO0pO8+jM+A3iR+PqN
	 wBlpdhCSOFNF7nK1SxSI83+C/Llo+HMQzr1CSiXvL+dx4kj+ovajD0ccI8lRuj/qPawID
	 a6duFdET1gUm5uL4boZbcaFnJ8ThwWHaI4BPA/PZ4ut18dtIgZyNppS81q9aYILaszoRM
	 BUC0kcflvTni7IdSorC0vLYU5q3KtLXmqY6jUx5O/MEWxar7cZhuUyZadghrbyULHug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a92Jyec8d4qG7cpJnVbhFgR53UW5nX1eJEEpTVUTepc=;
	b=0W45h+zHPCWdi0E5Usyj7zWlpeygZtIqQkaAF9ZLjPl5nhfEfOQQZBiOj6oDsmsGI6Bg
	 3G8oarqkE7SpecdPJGpC8Rcjfl7tmolPjaQHG06Y90LKoszfnAMz9+NyD8FcqWebu9nVE
	 o9ikGiaRXEIHBY/qdF/AgzMA+xOzH1MWqXdpLDGW1ux5zmK3fk2N1oRuKnY/UKq+CK65T
	 2rK5WOapzc5m+MmSpjpTKpDDt3geOyWXy/PxCLXmnC+WuwcvCqxQtmbxfWPhqWImLXLML
	 R7lp9mp4Z7NuaKTLm7hMIApf2A2mIwWgvKBz6O+Rv8uyZdVasdUTvzL89ml1hvCVgnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="COruw/ll";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C685E606A31D;
	Wed, 16 Dec 2026 15:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=COruw/ll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224CB1F01562;
	Wed, 16 Dec 2026 15:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435206;
	bh=a92Jyec8d4qG7cpJnVbhFgR53UW5nX1eJEEpTVUTepc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=COruw/llCeYuLFIZ2TcHZBUuEjzbw4c1Z//q0HgIjaXdJkrnWhiSFqbSydk1O46Lr
	 ZWjm7fWO3tfUpkZa1x49Bt9TWhnAruh8bVr6WCPoRRsyvXX9B1T5WR98ho3BVGH135
	 mIDzOZPO7ZMHHoQ1Cdi2sqXRZVQBURCNKD7LFQnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dean Sellers <dean@sellers.id.au>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0579/1124] gpio: pca953x: restore output registers before direction on resume
Date: Wed, 16 Dec 2026 15:45:20 +0100
Message-ID: <20261216145357.070774501@linuxfoundation.org>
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

From: Dean Sellers <dean@sellers.id.au>

commit 354e4d6f907ad7a60377bf817c700a674f063044 upstream.

pca953x_regcache_sync() restores the direction registers before the
output registers. If the chip lost power across suspend, it comes back
with every line an input and its output registers at their power-on
value, which is all-high on most of these parts. Restoring direction
first turns the configured lines back into outputs while the output
registers still hold that value. Every line programmed low is then
driven high for the duration of the direction write and the output write
that follows. Where those lines drive a load, there is potential for a
spurious output.

Restore output first, while the lines are still inputs, and direction
second. This matches device_pca95xx_init(), which already writes
output before direction when bringing the chip up at probe.

Fixes: b76574300504 ("gpio: pca953x: Restore registers after suspend/resume cycle")
Cc: stable@vger.kernel.org
Signed-off-by: Dean Sellers <dean@sellers.id.au>
Link: https://patch.msgid.link/20261118070321.2557621-1-dean@sellers.id.au
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-pca953x.c |   15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1337,20 +1337,23 @@ static int pca953x_regcache_sync(struct
 	u8 regaddr;
 
 	/*
-	 * The ordering between direction and output is important,
-	 * sync these registers first and only then sync the rest.
+	 * The ordering between output and direction is important: restore
+	 * the output levels while the lines are still inputs, and only then
+	 * turn them into outputs. Restoring direction first would drive
+	 * every output at the power-on output value until the output
+	 * registers are written. Sync these first, then the rest.
 	 */
-	regaddr = chip->recalc_addr(chip, chip->regs->direction, 0);
+	regaddr = chip->recalc_addr(chip, chip->regs->output, 0);
 	ret = regcache_sync_region(chip->regmap, regaddr, regaddr + NBANK(chip) - 1);
 	if (ret) {
-		dev_err(dev, "Failed to sync GPIO dir registers: %d\n", ret);
+		dev_err(dev, "Failed to sync GPIO out registers: %d\n", ret);
 		return ret;
 	}
 
-	regaddr = chip->recalc_addr(chip, chip->regs->output, 0);
+	regaddr = chip->recalc_addr(chip, chip->regs->direction, 0);
 	ret = regcache_sync_region(chip->regmap, regaddr, regaddr + NBANK(chip) - 1);
 	if (ret) {
-		dev_err(dev, "Failed to sync GPIO out registers: %d\n", ret);
+		dev_err(dev, "Failed to sync GPIO dir registers: %d\n", ret);
 		return ret;
 	}
 


