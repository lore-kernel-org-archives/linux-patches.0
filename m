Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868749;
	b=zepyZNImDvnWRiH+u9DWLWV1OKfpwxLt5ljJrgOfEJhlmQoFzBbQQ5NXXnN6UXQ4Id4B
	 hY3nYfZuTZ1HxSSlNmCcrBsnkykEFbxi35VdWnTfOQ1uFV7kZ4O+BZ+LTWwq3r/ez5BoL
	 K3gKG5Sh4lBdK3CYVJrEhJMz8RWbw2PhS0bnr7kF0neBghGsojIp0v0keguhoAHo18WRl
	 XY5aRihQfs7+3osjoxv2c3Rh/tgwBJkqbyD0vCyIX/ENV2hQegxyy+CoXo4zGMN14Rm0q
	 uftjVfFUFLMe45yVttEBa3gWcU6cz4nhP2j8j66qGuxZX8zL4eg+hjrCo/GQ6yU67/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fWDt5vibOVhOdd+Qvv2MlIk+t4fE3d8bv4gu5oc46XM=;
	b=kPoK/QyKKA2zFKghI7N0+Y1KmW+b/jodS7DivnNXlT+lI2Jg+2LyY+SKn6bJ3I5AWGyq
	 wmoPcG3X4swwMfIDA+gxr5IBCMnlggM5le5OgiTNeTls72NqRqrSM5GmStHfDfFAYsH7w
	 B+R+bzVt2usYyAeu+UfBugHfvfezYduWG4mK0YC8l/Q9fmifh1gQGHapezBWYDglfrCtP
	 vANy1Za9/y36GBgwMuvRbb8qvHS1AxLVPE/ZaXWg5dXtH72HWv4DfbblcMXhxyjxpLzom
	 TJqrgAIqOQMe7IfQmJAA9JEDkvd/iGBNCh6H3pKPoeR3kSgIS2IvacvBN/rnUKkAcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aTS2s7YQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03774606A31A;
	Mon, 21 Dec 2026 15:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aTS2s7YQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CD71F000D9;
	Mon, 21 Dec 2026 15:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868748;
	bh=fWDt5vibOVhOdd+Qvv2MlIk+t4fE3d8bv4gu5oc46XM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aTS2s7YQZq1M/PiE4+p7Vc6Dz+yIU81EZDbdYA98wb8e7VVTbwmYad4nkmuFybJZR
	 gPTrL3uneJAT5ApIgqrAyK9dqGFDcs4sMeN59bes8YTgLWNUkK0hDXDiQ/w7T+LAUX
	 vlkZiV9hQ4Pubtwc7aMDXycQy+FcVg3OybX/fOCE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 119/359] i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
Date: Mon, 21 Dec 2026 16:50:19 +0100
Message-ID: <20261221155108.834143055@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sanman Pradhan <psanman@juniper.net>

commit 95b79af127deacc0ab70a0993375bdce71e030fd upstream.

pca954x_cleanup() disabled the regulator supply before removing the
child mux adapters via i2c_mux_del_adapters().  Removing a child adapter
runs the teardown of the devices behind that channel, and such teardown
may issue I2C transfers through the mux.  For example, the lm75 driver
registers a devm action that restores the chip's original configuration
with regmap_write() on removal.  Those transfers require the mux to
still be powered.

Remove the child adapters first, then tear down the IRQ domain, and
disable the regulator supply last so the device stays powered while its
children are removed.

Fixes: 6c30ac917a46 ("i2c: muxes: pca954x: Add regulator support")
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Cc: <stable@vger.kernel.org> # v6.6+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260903234410.1896930-2-sanman.pradhan@hpe.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/muxes/i2c-mux-pca954x.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -466,7 +466,7 @@ static void pca954x_cleanup(struct i2c_m
 	struct pca954x *data = i2c_mux_priv(muxc);
 	int c, irq;
 
-	regulator_disable(data->supply);
+	i2c_mux_del_adapters(muxc);
 
 	if (data->irq) {
 		for (c = 0; c < data->chip->nchans; c++) {
@@ -475,7 +475,8 @@ static void pca954x_cleanup(struct i2c_m
 		}
 		irq_domain_remove(data->irq);
 	}
-	i2c_mux_del_adapters(muxc);
+
+	regulator_disable(data->supply);
 }
 
 static int pca954x_init(struct i2c_client *client, struct pca954x *data)


