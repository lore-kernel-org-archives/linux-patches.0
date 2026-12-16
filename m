Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441569;
	b=ZhWosDFYLwxfiMEPWIT0bsvKtBl2Zc2Ylc3VTmVQK1R8GW3emlzcbN213rKt0WK/bVaM
	 XNYEwWoWM1xp37cVYS0bcK1NnG2SPjNF3I8OmnT/DT1rJuw/zCcLiIwutavV1wKC0QWNQ
	 KEJB68xugOI9jqqppcbZYJXVbhIS9snsEChnWhSddDr244Bdfc480wR0wL7TlCoHLHzQb
	 q8h6y0SR5PW2NPD3LiCUxONN65K44jpKV652zOBuevtJbypThUN4ix7QOB2/0Rq5W+f+M
	 z5hzVLa6HcmG91w44NFvvcpt5/aRwrqIgAk4Eej9s37kSxek+hSLvsynhcWp94xox9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w8YNJt5R0G0VY8qIrd6M+WqqhpbVn1EWT2GdJXEOGi0=;
	b=D2QsYC5yVcqvPlY4xTKSWNdGonwdsS8uHYiL0XB7YqD+Nm7qBsLu08Ii2hp4ZsvC61wq
	 N5isiNXa9mw29zJyFh4/5MZGelZO9QsqAYZ4RbizH1SMQEXMZlmVCTrB8qh2BPcyJYHrE
	 rDyqWBpk9d8i9TGlhgiOLRhnCRtf0mcT9aooroBCvj/CeaCe9roP8LI24m8SKevfJtVK2
	 7fzLMXeDB7my0bdl4JjBPCEFgggzP/2degHQ7Qf5RIEJVJmJp3xMhvLrq0+utwKDo+Dpq
	 FBMsbroLBVQkIbgAS6hzaCxJ6rJ8KUA2G9X0YFT6U6qYeiNRFYoaHWtfJDrHPPMVVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AIJiQXbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510B7606A321;
	Wed, 16 Dec 2026 17:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AIJiQXbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66A51F00936;
	Wed, 16 Dec 2026 17:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441569;
	bh=w8YNJt5R0G0VY8qIrd6M+WqqhpbVn1EWT2GdJXEOGi0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIJiQXbuZHNznXJusCp4is3+upIEsZUWY+z3Kruw+HRaRGMO1h9pOvbJbIADEQvEz
	 QGk7GxWyMOOCRYjyOh+D73r6UOAOIDp+dCbPjTd/QOv9m3i7RPufNh/0EYIlYCTH7L
	 Vf8hNWFXfm+8+DzuENbUtqh8ppyn3nga9ntVNN+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dean Sellers <dean@sellers.id.au>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 434/747] gpio: pca953x: restore output registers before direction on resume
Date: Wed, 16 Dec 2026 15:48:24 +0100
Message-ID: <20261216145317.792037200@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -1223,20 +1223,23 @@ static int pca953x_regcache_sync(struct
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
 


