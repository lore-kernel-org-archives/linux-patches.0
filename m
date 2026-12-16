Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443338;
	b=D+FLaAWifctm0Emf1SCeb0M/tbUK+JpmE5PQuZAiWL2s6MJksF7F2p9yPRpeYVKopoTz
	 DnQCzJiJaxG+bnaXR3J6TYauMh68etgLJNA9UAYRU+I3/rUuPXuihjjGcOTHJrPX32OG4
	 N0+ByaLD/TTRgw9tBXXqiZ1AarJ253oY9u7iocwSBLOfJsTS+czz+XNwWbqViIMM78AOC
	 mtCeS5CKQtOb6WS9g05eJLod1DRvGKQcqg6tJIWBzxjhLoXWLwyJeOV+lsznk9ycvL/IT
	 hxEvbAy0LAy1hgciDu7RwdBnlmOUKQArhSTtt4Y8SEVsLYJeJtg6Rya+ThL8gSpymxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ElkMvBhdKOGe9T8wJSbIo1wMD0MSOzTG7PrQWAyjTE0=;
	b=iIGiBuKjfcMteg9OUeZ2mzZIXA2hYd/81O/v3r2b4qC/kiFr0Ds5Gl+IYHj5Pf9CtzLH
	 7ZO7203mHEjM1ahKlC9n2TMeNoXYSHjHVSFHI1jDzvca5KFI/Cd5KODDZxnPzCmQqWAr9
	 eSIJDfnimLBn3A7g+Fe8e5Ce5POyzRtumuX7tUkYl/qOEfpKqg4jS87IyT/7dQ3E4aFKR
	 NXQ1ZifaKZ0FdB/5aKjNx9QNd5HKo5AJCqZInJaXE+mhtauW63Epc+PybfgV5DoBGqSx7
	 ENkTanNTIcXCyzszKDglN+4JEx4nSIVv974PvCvY/SCxcBci4za0MlWoXdsyfkLJuag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDxPqFje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A701606A31D;
	Wed, 16 Dec 2026 17:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDxPqFje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDEC21F00936;
	Wed, 16 Dec 2026 17:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443338;
	bh=ElkMvBhdKOGe9T8wJSbIo1wMD0MSOzTG7PrQWAyjTE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NDxPqFjeHnEy5ns2wmuyhpVrE64ym8IwkHJREAU77lSM9qTPgIpq5rRCRz3PDwhVH
	 ytXINySAlhTNB8S74kPgzve8KsIuEbnl7QAuLWnkMe6JUJtPs9G/8S0tZCfdeoP78h
	 FMY1b+r6OTzPv+wIVkaYrXnj66aW/ZX4xQyEs0W8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dean Sellers <dean@sellers.id.au>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 349/631] gpio: pca953x: restore output registers before direction on resume
Date: Wed, 16 Dec 2026 15:48:45 +0100
Message-ID: <20261216145303.375616370@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1224,20 +1224,23 @@ static int pca953x_regcache_sync(struct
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
 


