Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917586;
	b=HAnQNA9oxXYG2fC6+etXJ8xzMvgV8Uol/nYiaEIiTQExuNAU4NdqA9kglIyXAzB02Cjg
	 GZUQUN/HCUdAgGT2Ab3L4Hw0SVV5LJOlNI87knvXR8ygGGfNlw5I7l8QikLrvUyiUWC4z
	 VyoY0Ka30yviYWYFcyaMxCq81i9WOaFfSBvcG+yuMZmLjMXtidWzIXLBs3b9jV/Un4ZBb
	 dlL+AXMf+Jwscc/5WNSO6Q/HBlkjhUZ75YxUjW6Th7onMJttvDagq125n1cSGD1LtHKn3
	 xtk+3LAKsT5IrzFnweONDUGnKG7l0m8yTgb/z4TUsx2aNfKZ7W9MhyseccMaP8QnY8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/gP8VMTmN55xclDJzhk8wOdQ2HsvHN4PLwHIQZTTbW0=;
	b=GIp1S18knAzQrjome2XUedT8p0y0EEmGUxQprKD4oKYRBCu3bJ5cjcY68aJJEw+lX6kd
	 UEiuwI91S266+ddTIj5qsFsI66jyGjM3huJRLCkd8qYAunfl+u+JrixchbC/jW4snDr9b
	 qkkhgY5XJobwy8sNL5acPe1pzBXIwq+l4lhLDPI5HD+WFKTxEtpA0RrTgJiztGg+YDNAO
	 5ZLHHenbvH3MkBaI+5eLyb5KpUY/VTIFbwFqAmnBvmItThV+X1JxvUfzoEpMRQIip/xfc
	 9qroonGl1xMK3vX1+lMkcV7Im+tU8vjYQk9CE0r/HzU1OlDJpqqJyVhWl7g/vg8lRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bMGaJb/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1864606A31A;
	Thu, 10 Dec 2026 15:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bMGaJb/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3E41F00936;
	Thu, 10 Dec 2026 15:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917586;
	bh=/gP8VMTmN55xclDJzhk8wOdQ2HsvHN4PLwHIQZTTbW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bMGaJb/SdR0A7rhcw/oNEW8JwGXwvmFGee4KM8do0fNVJHhqyPR8aei46JOPl05xk
	 m6I9fMjetJbArW3zSKREdkD55P3kCcu73fwYzNPgLmt5PC2b2IGoKU4PLDkPywMs3I
	 QJHcR41dfsIuqxLmzVcUenSaEogrvq24todPGraI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 283/443] iio: inv_sensors: prevent timestamps going back in time in transitions
Date: Thu, 10 Dec 2026 14:38:06 +0100
Message-ID: <20261210134027.635910050@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>

[ Upstream commit 3785dffc7c68751a8429ae6dd75804c14a5a7c7a ]

Ensure when computing first timestamp and when applying odr change,
that the next timestamp will not be lower than the previous one.

This way there is no risk to have a timestamp going back in time, meaning
being lower than the previous one. It already can never happen without
a transition because we are generating timestamps by adding the period
to the last timestamp.

Fixes: 0ecc363ccea7 ("iio: make invensense timestamp module generic")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
[ sashal: Adapted to older type names and namespace syntax, and kept the existing return after setting init, since the newer delta-counter refactor isn't present. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../common/inv_sensors/inv_sensors_timestamp.c    | 15 +++++++++++----
 include/linux/iio/common/inv_sensors_timestamp.h  |  3 ++-
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
index 8e994a2eec1ef..5e3f1adf4e33c 100644
--- a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
+++ b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
@@ -129,10 +129,14 @@ void inv_sensors_timestamp_interrupt(struct inv_sensors_timestamp *ts,
 	}
 
 	/* no previous data, compute theoritical value from interrupt */
-	if (ts->timestamp == 0) {
+	if (!ts->init) {
 		/* elapsed time: sensor period * sensor samples number */
 		interval = (int64_t)ts->period * (int64_t)sample_nb;
-		ts->timestamp = it->up - interval;
+		delta = it->up - interval;
+		/* prevent next timestamp to be lower than the last one */
+		if ((delta + ts->period) > ts->timestamp)
+			ts->timestamp = delta;
+		ts->init = true;
 		return;
 	}
 
@@ -158,7 +162,7 @@ void inv_sensors_timestamp_apply_odr(struct inv_sensors_timestamp *ts,
 				     uint32_t fifo_period, size_t fifo_nb,
 				     unsigned int fifo_no)
 {
-	int64_t interval;
+	int64_t interval, timestamp;
 	uint32_t fifo_mult;
 
 	if (ts->new_mult == 0)
@@ -181,7 +185,10 @@ void inv_sensors_timestamp_apply_odr(struct inv_sensors_timestamp *ts,
 		fifo_period = fifo_mult * ts->chip_period.val;
 		/* computes time interval between interrupt and this sample */
 		interval = (int64_t)(fifo_nb - fifo_no) * (int64_t)fifo_period;
-		ts->timestamp = ts->it.up - interval;
+		timestamp = ts->it.up - interval;
+		/* prevent next timestamp to be lower than current one */
+		if ((timestamp + ts->period) > ts->timestamp)
+			ts->timestamp = timestamp;
 	}
 }
 EXPORT_SYMBOL_NS_GPL(inv_sensors_timestamp_apply_odr, IIO_INV_SENSORS_TIMESTAMP);
diff --git a/include/linux/iio/common/inv_sensors_timestamp.h b/include/linux/iio/common/inv_sensors_timestamp.h
index 8d506f1e9df29..c6a33d1cd5ca0 100644
--- a/include/linux/iio/common/inv_sensors_timestamp.h
+++ b/include/linux/iio/common/inv_sensors_timestamp.h
@@ -62,6 +62,7 @@ struct inv_sensors_timestamp {
 	uint32_t new_mult;
 	uint32_t period;
 	struct inv_sensors_timestamp_acc chip_period;
+	bool init;
 };
 
 void inv_sensors_timestamp_init(struct inv_sensors_timestamp *ts,
@@ -88,7 +89,7 @@ static inline void inv_sensors_timestamp_reset(struct inv_sensors_timestamp *ts)
 	const struct inv_sensors_timestamp_interval interval_init = {0LL, 0LL};
 
 	ts->it = interval_init;
-	ts->timestamp = 0;
+	ts->init = false;
 }
 
 #endif
-- 
2.53.0



