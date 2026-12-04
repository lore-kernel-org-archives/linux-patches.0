Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383323;
	b=f+Va/A1uF/krfnzMMlf69EGmBwtyK0mtHj9D43bnQOWkk9iA/rnenDd9C5osMXwzGQ0z
	 un8WS8eMDYeXrQTQA53l8ZVLoDUjjK/r04mPR+ImBYZAejiDFf7Wp70BjenROo7exqOMC
	 mtfdqHCcaymiv/0P4UsoMl9wHqH5EbDE56cQDRpy9e0e+cixPLBx5Bpt4um73wjV1p2Rr
	 s3X/DDPZkieUXBQ0nuPfVvtOUlVzWycsQ098exF8xs5SKTAyfURy/+bCp+12kW3zmzvWf
	 eDHY7lEBEmvbtJAh9PDp9DxmGXolK7NX2+R9iPIU9lhBKFezTgE2+MG6c4wUQX/vTLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uLKVptIc2U1nk7w8qgm1/ajZv5uoMGkZhZtuALbVR8A=;
	b=koimRdY/yZ8ir/DaRLwEyCRiDcjZ3FDYEqoOMcBVpKOa7dC2vcjhy588W9XQ3HXRJ86C
	 2qtaNeHijOeqt9Iix4eckQctD/aGou9mE0tVOA4t+DKHVeIsDjFzoufoUGZp4Wllji4hC
	 v6eCQifMMGBf58LpKiyTF21GFbv/A7g+AX4RaEkhvyWeCtwVXD4YyfmLKJrfbfsqpW53I
	 j6Mbv1XahmhXKv/M8NSt4RD4lv1ZnoAdMbJxZJikp3s3HqRjS+k+e67i4RXDF6c6hmpQy
	 AVLCnWV1KnYClopuVcvCP6GSScZmEvGRq/6OjySqud5rZai9pv1GWohTblW9GVEswPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zgv25jw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48689606A322;
	Fri,  4 Dec 2026 11:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zgv25jw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4DAB1F000CE;
	Fri,  4 Dec 2026 11:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383323;
	bh=uLKVptIc2U1nk7w8qgm1/ajZv5uoMGkZhZtuALbVR8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zgv25jw0iYB1WklZk0rwLBTrLS2+fSzxerAt/5FvfQ1XTk8BxbB69AtjT5NlHYxyK
	 o2YwIKxK9/Its2X6WLwtR8TVPQm6NiEi0yshnT0rN8dqBdF2YHGw6IOPUFzdSZScLr
	 8GXlqbHCK2NvagyghC0YdBUiCsUFE2DeaKv7T2rw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karan Sanghavi <karansanghvi98@gmail.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 135/555] iio: invensense: Prevent possible integer overflow while multiplication
Date: Fri,  4 Dec 2026 19:02:58 +0900
Message-ID: <20261204100612.889304329@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Karan Sanghavi <karansanghvi98@gmail.com>

[ Upstream commit 6dfc256151e842fa894a2b579f9a4551c6961e2c ]

Typecast a variable to int64_t for 64-bit arithmetic multiplication.

Signed-off-by: Karan Sanghavi <karansanghvi98@gmail.com>
Link: https://scan7.scan.coverity.com/#/project-view/51946/11354?selectedIssue=1586045
Link: https://patch.msgid.link/20241103-coverity1586045integeroverflow-v1-1-43ea37a3f3cd@gmail.com
Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Stable-dep-of: 3785dffc7c68 ("iio: inv_sensors: prevent timestamps going back in time in transitions")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/common/inv_sensors/inv_sensors_timestamp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
index 37d0bdaa8d824..327f456b53c5c 100644
--- a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
+++ b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
@@ -109,8 +109,8 @@ static bool inv_update_chip_period(struct inv_sensors_timestamp *ts,
 
 static void inv_align_timestamp_it(struct inv_sensors_timestamp *ts)
 {
-	const int64_t period_min = ts->min_period * ts->mult;
-	const int64_t period_max = ts->max_period * ts->mult;
+	const int64_t period_min = (int64_t)ts->min_period * ts->mult;
+	const int64_t period_max = (int64_t)ts->max_period * ts->mult;
 	int64_t add_max, sub_max;
 	int64_t delta, jitter;
 	int64_t adjust;
-- 
2.53.0



