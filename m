Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386136;
	b=EUjpLLFwVyCvjqxIC8PxCoY4DXTAqR92CJXRgxuOSG3Zec7SxTboUa1r3+ZwK5EfCL2q
	 IA4ezNGc6ljU5cUmtpkDduGIOsO85YSvcgdhmuNv8hEGkHb6KG/LinZbm29+WTRxIwAKl
	 eSBBOOzutYmhIuOOXP2oLyKeBfxnQWtWH9QBIWTgalCKEPWA3CjkSZryuoB05IY1Q0AkL
	 sthFEsA7lzaDIAJWktvsD7vAx25490d70vzletY40McDdbacQjOhT8OXoGgv6ynBHnebV
	 LD4RbF6mvbYR4iYRnvsVVQ3XN7QoOL1sfeLM8uJAvh/fM31ADRgh05+DfPYZ/VLZ+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CAOon1sFy9GXn10zva3GeY1YP3H6kwDrHvYQaUcZWjs=;
	b=F9gkEGltMvJzIp8wX7PDGIHNzWB3RqlVdbxFNSNGEyk/ooVskZPkKKtCJXYjo+Zt9KOq
	 vGgG+es/ccHzzWPIvyW3HZAd4Pq4awflj0aq571OlGggEPlWlQR2NqP5ZXiMPKq3TfRvg
	 ls+piMI2AMl7xcKx+fo1SW23nLpoOL7BKttocD0EYwbvVfehMD9K3rfbvvxnD+QQFHRj+
	 Q4dGtmAADxz22tdHfxAdgAkWRnFGdJQc5uVu7IF/JvczXz0SKD1Km7mKxRwxYoQI/PIY2
	 dbDktEqfaXicQDSuBr6Ti9uoKfvUSA8T+cHUHvAzQ8PEwRbJWtW9z8teLa4g0Q81HWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kR7TkFjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D4C606A322;
	Fri,  4 Dec 2026 12:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kR7TkFjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C491F000CE;
	Fri,  4 Dec 2026 12:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386135;
	bh=CAOon1sFy9GXn10zva3GeY1YP3H6kwDrHvYQaUcZWjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kR7TkFjyqJKErmeAvywe2NTnp6DU0BMP5KQj8N6LDOO9GJqF5y8oC6L1pa1kFs5fr
	 Hp5Yraa0PsWwnFTX5LquzMlDD7QxMFP3aGnyw/F2IXTEPMNgWkptCAzuRlIC90CaaD
	 Cjqxlu230+iJJ0QRNSfzGQ2GmMRC2ccxPiLUcVNk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0841/1167] iio: inv_sensors: fix estimated value larger than interrupt timestamp
Date: Fri,  4 Dec 2026 19:04:28 +0900
Message-ID: <20261204100724.027586341@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>

[ Upstream commit b1c3c51b0916f7d1b2dceffc0e48abe185958825 ]

When interrupt timestamp interval is not valid, we use an estimated value
that can in rare case be bigger than the interrupt timestamp. This is
obviously wrong, so better use interrupt timestamp in this case.

Fixes: 8f4b627656fa ("iio: inv_sensors: better timestamp alignment when using watermark")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../iio/common/inv_sensors/inv_sensors_timestamp.c    | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
index 4795a24171af0..d46646510bbb6 100644
--- a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
+++ b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
@@ -172,11 +172,16 @@ void inv_sensors_timestamp_interrupt(struct inv_sensors_timestamp *ts,
 		valid = inv_validate_period(ts, period);
 	}
 
-	/* if interrupt interval is valid, sync with interrupt timestamp */
+	/*
+	 * If interrupt interval is valid, sync with interrupt timestamp.
+	 * Otherwise, use estimated value while ensuring interrupt timestamp
+	 * remains the maximum possible value.
+	 */
+	period = inv_align_timestamp_it(ts, sample_nb);
 	if (valid)
-		ts->period = inv_align_timestamp_it(ts, sample_nb);
+		ts->period = period;
 	else
-		ts->period = ts->mult * ts->chip_period.val;
+		ts->period = min(ts->mult * ts->chip_period.val, period);
 }
 EXPORT_SYMBOL_NS_GPL(inv_sensors_timestamp_interrupt, IIO_INV_SENSORS_TIMESTAMP);
 
-- 
2.53.0



