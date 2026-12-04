Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385777;
	b=AIQmRiABFBWR7NBTb0bvGFPT83qJntnlro4G/vbm1ez3cKvceDUXmL3aerVeQPWcu0kD
	 PkcKhYfgTjxZwj07Ywr8zcZSnFwgvb8kYM+VGi7CtM+/Wzy9RPe66/t0LhsOIudyrXXYJ
	 Dd6+KXjUZYcez1I/K9f+GMld8Oj5w9+jKCfWcPnKswYf6iW6mQ4A07Rq7K6fJP6s2q8T7
	 j+/O24/mKtH0ZqFAz5z5KiZKbEPgVArXzj451CXvZ6rArzgmSSP2cjgraf+FlB5TIZaDr
	 nfO8tLmaLetJhakL7EcES3/mJY7Xy0rm7pLOx+ofXvpPATxRwXHbpXwbJgrcOynxQUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5flcalIV8lC+Jh0XCDNm8yxrEYWeGy+dcHKaKp6MQrs=;
	b=1Wpswy3Hn3KPrVZLtUb32XpAtF1mhCmwMzqDJ1xGkmX4CYZNSB1YwKxRzx0R9p7wfpc/
	 HaxEcWR9DgerlNuepb/PC59+HelX2mRAmqhm7oaGNCuO0N9rtZ0xoUJ27k/fUAF3p/Zl/
	 lh+Myrilp2nSeko67UrvbBLh77TtYi5rzDpsJNYoU/yfDBqSMN+r8jrxagpF5F26JaKf+
	 bRR2ehiqzCe71bKYPD1jxwZ5Qhj8QIZfGlQp/dMndsjeFy1+BidWbB4zV1V6SxZ+nYSvO
	 HAKA5L6XXmBRSwLLKlNUQwp4fIpzfqSSITTuCyMPsjGwtCE4hbiHEOiV9S3D3EFS+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AnhJ/6yG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EBD606A338;
	Fri,  4 Dec 2026 12:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AnhJ/6yG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6E11F00A0A;
	Fri,  4 Dec 2026 12:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385777;
	bh=5flcalIV8lC+Jh0XCDNm8yxrEYWeGy+dcHKaKp6MQrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AnhJ/6yGexUmAU50sYTEGgv+0z0a2FFQPb1KrC7bJTSbYS+v5Fx4jCAq6wwNEYahs
	 8L3mZZZwTXuNJzRmQAKvDTuRK4X5rI5gIzkYwoXWpP7RE2yNb0T+S/sRdXovibRjVB
	 I6IUb+sjZJu2C+CSgQ0YfBMh0PIoJFBuEkCpSB1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Sarmanow <as@discnull.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.6 0691/1167] iio: light: vcnl4035: Fix reversed ALS mode bit
Date: Fri,  4 Dec 2026 19:01:58 +0900
Message-ID: <20261204100720.065141774@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexander Sarmanow <as@discnull.de>

commit 6bcabc30b89f31e2925647d1ffa5a0e4b7919829 upstream.

According to the datasheet (table 2) the ALS_SD bit behaves the opposite
way the current ALS mode defines are set, writing 0 powers the sensor
and writing 1 shuts it down.

The current driver thinks the ALS is up while it's actually shut down
and it's down when the systems powers it up.

Fixes: 55707294c4eb ("iio: light: Add support for vishay vcnl4035")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Sarmanow <as@discnull.de>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/light/vcnl4035.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/iio/light/vcnl4035.c
+++ b/drivers/iio/light/vcnl4035.c
@@ -46,8 +46,8 @@
 #define VCNL4035_DEV_ID_MASK		GENMASK(7, 0)
 
 /* Default values */
-#define VCNL4035_MODE_ALS_ENABLE	BIT(0)
-#define VCNL4035_MODE_ALS_DISABLE	0x00
+#define VCNL4035_MODE_ALS_ENABLE	0x00
+#define VCNL4035_MODE_ALS_DISABLE	BIT(0)
 #define VCNL4035_MODE_ALS_INT_ENABLE	BIT(1)
 #define VCNL4035_MODE_ALS_INT_DISABLE	0
 #define VCNL4035_DEV_ID_VAL		0x80


