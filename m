Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869322;
	b=HqYzdAwuEPcAZ4oF9pXDRAi9ps0pEY9YCWkq/gOcqA5BVlxdjdtRxqVDrqgDFxbtMnFX
	 57AB3M2n/jCN0bowA0p7EZUhh1W6INNPWHb6ShBxd6uvtf8EuIRqoqyldt00z7mPB9V7N
	 TNI4Nuc9oqTrO55V3ea8OJ7qf91e5pvuclm65t3pObWkY6x6mTe2GGt5iuEqGL8vpNMwe
	 R6Efu1nVk7UYkobF0RilG5En+VFM7v4EjqtjwjdcIh4MxR+tCqqVBHZECGFjZDhciSR1x
	 jD5H0aKuKLjNrz7hy9bhYRl6fcT16Ushpe6dsQNQtLvbOyebXD8m+UrWyVRQDWickag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6uuXnHHIhA2pd26I682Je5Rae9DMxi5QQSWjTsG+vbs=;
	b=TLbeqyETBws7P4AOBooeXsdT3uVBBnJNkJOQkUCL60WmmFPDCEmP5zere4AGzSThW3RR
	 tjGhlZKH+1/Rw4n3TC2R1nq3rEl1ID6kLC1xLBESsHjjr7euVNxdRwZvPOSAr7BlkVeFI
	 tFeJS93YBII6NHBO5tuhryv/WBgJ3fUbs4CQZsvHbD00BlebtYBGf+9AU0rwPUSdpbL5U
	 CwtUqbsbHAc5T9p8/gAZAhOyVM/ul3NWEkgvOCZ3oA5CL9oPdiIRjL+OQXfOpoonzOEvY
	 IoaE2taQp7aGuQli8U73WL3HOgxz5916M/QHozKLHfyCpIp3Xlz+66JYUYkBI4y5SXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I1CoSQHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C3D606A31A;
	Mon, 21 Dec 2026 16:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I1CoSQHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0D11F000D9;
	Mon, 21 Dec 2026 16:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869322;
	bh=6uuXnHHIhA2pd26I682Je5Rae9DMxi5QQSWjTsG+vbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I1CoSQHW1yAxeeTK7mmOGNRxlJDRTFYRHWSlV7n0yq49gY7qUxsmxMlLgEHf6Tehf
	 It27r1HT/RPCcuoTFBY/6948ijwWvYosE64JU4BpMXvY57FTjtrV1VDvFD1Z8phWxP
	 5BojMxMFHiG8cmb3darbVKLVwvrviaVmpVXK8zCo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yang Siyuan <hsyysy@163.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 7.3 349/359] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Mon, 21 Dec 2026 16:54:09 +0100
Message-ID: <20261221155114.124694385@linuxfoundation.org>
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

From: Yang Siyuan <hsyysy@163.com>

commit 586a87701101ba11477c8b5cdc1528413318ab77 upstream.

__fwnode_reset_control_get() honours RESET_CONTROL_FLAGS_BIT_OPTIONAL by
returning NULL when the requested reset is not described in the device
tree.  The reset-gpio fallback breaks this: when
__reset_add_reset_gpio_device() fails with -ENOENT, the error is returned
even for an optional reset.

This is reachable on Allwinner SoCs, whose pinctrl uses three-cell GPIO
specifiers.  The reset-gpio fallback only supports two cells, so it
returns -ENOENT and a consumer asking for an optional reset fails to
probe instead of falling back to its own GPIO handling.  mmc-pwrseq-simple
on the Anbernic RG35XX family hits this: its wifi_pwrseq node has
reset-gpios but no resets, so the SDIO WiFi adapter never probes.

Return NULL only for -ENOENT when the reset was requested as optional.
A reset that is described but cannot be used is still an error, so
-EPROBE_DEFER and all other failures are propagated.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
---
 drivers/reset/core.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1216,7 +1216,17 @@ __fwnode_reset_control_get(struct fwnode
 		ret = __reset_add_reset_gpio_device(fwnode, &args);
 		if (ret) {
 			fwnode_handle_put(args.fwnode);
-			return ERR_PTR(ret);
+
+			/*
+			 * The GPIO provider may just not be available yet, so
+			 * EPROBE_DEFER must always be propagated. Any other
+			 * failure means that the fallback cannot be used,
+			 * which is not an error for an optional reset.
+			 */
+			if (ret == -EPROBE_DEFER || !optional)
+				return ERR_PTR(ret);
+
+			return NULL;
 		}
 	}
 


