Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381639;
	b=Xzy+WLbMh4PX7Yw+RVMV9q2v5foTu3gHr4//zuepS07IsDvQ3uJBykORjRg8MV7cEHAN
	 xTZtcFYchVLDZ5uNFpBjlS0/2yplHwV1+ZKQkSBJlPodS0pgCbC3ot3+5bs9nWB07uM3Z
	 UnvKTvt8df3hmfYNRky6gs/F2JczlFxlRDxyH3vlZl0MTN12823BhEHMLvOefeuwEHoPv
	 VjGb7r+MKwzTms7nWCd5czj9OzijGPjXkRKIurPgXUCeQGaRRay+nw56SrBaR8rEtooAL
	 Z59MFyGAnzgeAyPvXBZpDaUH5/HrrMR0/kknp/iwzdG/pL7A/RPZdkXCDv3hg6/UHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VeMuwdn3bwzoyZYtaRkRHYZk9mKIP4cnazCo9yhulLs=;
	b=A2JJwwjj6z6cMl8q7FkoTHuUh09U9OMAnKdMYuA/tTMX1VINKTtUVdtqQXRdXkEua0sp
	 RpddInVZ0LaJyRKcoN5am9oPdgYOcXe0o8wQjiSHmOJODXP3M2ot7SXtkNV6gPNwO3wJ7
	 IfLZlhonSr5ytULnbuxFMmDyaogPOmhtmeJt6/QJISB2y8nbmED+Rdeznh/GKukB2RZoQ
	 Lu5uvCi4Tr8zDdiuq3obaJRg4Y+R6FzbLaFOhFCAig56kfweSc4QoXJj9hhylYmVNerj8
	 oI8T/sIbZc9ZSdw5G5IBKl9aobLpSyxkhi04lluFzNCV2Fx2vWXeW94acoERZ4biu8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ErHD5kCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAAD606A322;
	Fri,  4 Dec 2026 10:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ErHD5kCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34401F00931;
	Fri,  4 Dec 2026 10:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381639;
	bh=VeMuwdn3bwzoyZYtaRkRHYZk9mKIP4cnazCo9yhulLs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ErHD5kCHOHxsAwJEhov1DPEOqto0kHz1fslqzvbJ5f66o+KguVKdtq4qGCo0aPTtq
	 Im2INAm6pf/z0o6G7Zv8ljLquHOpDH1ANfE26gcyOFlmpw2XIikQ/aU0D3JoVhr9eE
	 EkfIf6jc3YXsAmdJFxkoxhIW8jDJUUEiM7eYBlEg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 111/703] iio: inv_sensors: do not compute period estimation when updating odr
Date: Fri,  4 Dec 2026 19:00:10 +0900
Message-ID: <20261204100630.758586183@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>

[ Upstream commit 0d695709ed380f1bc9303a91f57525d33766a07e ]

When odr is updated, the delta between the interrupts will change and it
will lead to a bad period estimation.

Avoid this by preventing the period estimation in this case.

Fixes: 82bd09ce4fd3 ("iio: inv_sensors: improve period measurement by using a longer delay")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/common/inv_sensors/inv_sensors_timestamp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
index 9040da80f0c73..b3a784d3e67d7 100644
--- a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
+++ b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
@@ -147,6 +147,12 @@ void inv_sensors_timestamp_interrupt(struct inv_sensors_timestamp *ts,
 	/* update delta timestamps and estimated period */
 	it = &ts->delta;
 	ts->delta_counter += sample_nb;
+	/* reset in case of odr change */
+	if (ts->new_mult) {
+		it->lo = 0;
+		it->up = 0;
+		ts->delta_counter = 0;
+	}
 	delta = timestamp - it->up;
 	delta_threshold = INV_SENSORS_TIMESTAMP_MIN(INV_SENSORS_MIN_IT_DELTA, ts->chip.jitter);
 	if (delta >= delta_threshold) {
@@ -166,7 +172,7 @@ void inv_sensors_timestamp_interrupt(struct inv_sensors_timestamp *ts,
 	it->lo = it->up;
 	it->up = timestamp;
 	delta = it->up - it->lo;
-	if (it->lo != 0) {
+	if (it->lo != 0 && !ts->new_mult) {
 		/* compute period and check validity */
 		period = div_s64(delta, sample_nb);
 		valid = inv_validate_period(ts, period);
-- 
2.53.0



