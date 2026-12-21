Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870092;
	b=PR6imrFfcDe5ggWmRYXt/D2aY1DTUHxul4Rn6zgKqAzYka2EssCs3+EL2OIe1T6OPi2/
	 BkwI7MFqaYsr4/X1rIS/zJILgTttu770Rx+rkw5xVkuQw/VOM9UNQyidQVkwva7L/dAmc
	 BKgie2xM2jmckFm3tyMHBt8VD/ENM59sLjusiICXI1izIbZCPP2Tvg4+F2KPtKgIZhDdG
	 UwRAy5Al/KGQ5MKAnYst2EETDwk3KW1tlM+5XeWkLElQFgmx48Fv3ukpZcF17HRxe+6e0
	 JrnigywL1M0wL5uTKRNqDtxuhEtCDRgvJ4iATjV6ZZH7JOE9OY0/JUxax2hKAY3cgQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t0m7Djf8lsmpP1Q2IXbpFVnfXeroPxdULhZL638gKBI=;
	b=PN/03ryE2L6/fI0RcHTcWFF0lox4Y7Vi3N+vyq0ai+yLCKhZ2FraCuoSXgDLnVsgoLvU
	 EWDhjD9AVRCMa+/NbhP3ZI18zGW1VLUrlCaIL9/y92hicF6uCFBVeoTry1nRXYYrDyCWY
	 gekqylpfW692dOwcachbLPaXfYMiOMBeyaiEZhC+PTbkP19mYliqqnsDXyQ373HrQUTQl
	 GXhkgIAvyDbzxy2HhE9+Y552sshprKXuQfZ+F0LR7m12tPpJ4vI8LUEGDZBmtYCCzIL46
	 5iSV3ySA4GyqX/P9wYL3dU5R+7RMH99uiYpXoJfN5P9sE0JqPwVGGSq2WIezStepyOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QWS4s1UT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D9D606A31A;
	Mon, 21 Dec 2026 16:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QWS4s1UT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283E01F000D9;
	Mon, 21 Dec 2026 16:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870092;
	bh=t0m7Djf8lsmpP1Q2IXbpFVnfXeroPxdULhZL638gKBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QWS4s1UTyfz34zEH96OVFr4jRgRzub+eRZLIxrr1aQGgASOlbec+u58z/YA9nDS4t
	 XuZMeZjcV18wKrXwOaUvqjM6vVKn1Rb8jgRpPJfliu+jnzgpMrxGItFBXcwwdJWpYs
	 ARS9coWTJQch3eGeLZkZan5u8zgvHk2tGwxjsB24=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yang Siyuan <hsyysy@163.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 6.18 298/336] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Mon, 21 Dec 2026 16:53:59 +0100
Message-ID: <20261221155110.299402913@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
 drivers/reset/core.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1044,7 +1044,16 @@ __of_reset_control_get(struct device_nod
 
 		ret = __reset_add_reset_gpio_device(&args);
 		if (ret) {
-			rstc = ERR_PTR(ret);
+			/*
+			 * The GPIO provider may just not be available yet, so
+			 * EPROBE_DEFER must always be propagated. Any other
+			 * failure means that the fallback cannot be used,
+			 * which is not an error for an optional reset.
+			 */
+			if (ret == -EPROBE_DEFER || !optional)
+				rstc = ERR_PTR(ret);
+			else
+				rstc = NULL;
 			goto out_put;
 		}
 	}


