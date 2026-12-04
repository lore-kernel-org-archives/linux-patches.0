Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383236;
	b=XNp/o5w/pnvV7baNAiGI9SEuMikJoJXw7poAn/9yoGiVduerczHWBflVnmVWrmukTIs7
	 ZfOlFkBQBdvjzUuHJx+JVCv5Vb6MdXNLWZ5pl01TixxARMSvFv3DNZCMI0MKKOJO7r3vL
	 LNeKgZ/JGkBJKdpRuTFRtqs02GmymlQZbeJeIbKvHjB685Aw2qRJ7wWUaS7ileu9o5JyD
	 XK7NIfVQbmVFpu9mX6sdQjvOF6i36vaKPtIORvuNiYhfE9TPbXD7zKwvtxtQBS6AS28R3
	 GLQWiiVWCLKcAfknPxkLKdgzbFqZ/u73XplqlT+6tj3TsVo0BIr9zboj2RidGUHGTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7cdDs1WoBXxwDFNDQhlPT0Mthmqt6wpJ8q6ZNiAgCHk=;
	b=omyYz7ns2ocHoBG8ulm0HSbNVTCqjR5AxcDlSw63H4KHMrYZkOTjrZ6IhRZXGjRohs5O
	 N8qA8Q/UyjDbHIgqmYjMnIWCppdXp2tOJPPLCYtTJ6baF8h92BDGsB5k/fWRay7WZm1Xa
	 xR9UmLHYSiGtA9YzLYvwyo16LEdMeSxktqZJARkxxowHGmcNefxlyX5nfMOgOFa/0i1XG
	 c/i1Ihn/FkBKLclsgOJGxQOAJU5HEF8N2iv94vRUJsSl2//dT74ILjgBv8Y9B/ahxWdZR
	 jpvQSlu5xH5HrBIfpa1iFlFPLXa2Cnv1lg2GTk5mrPEUH1zi/2XwVmc1FhJ3PwRRhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMvka+a0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23604606A322;
	Fri,  4 Dec 2026 11:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMvka+a0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D371F000C2;
	Fri,  4 Dec 2026 11:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383236;
	bh=7cdDs1WoBXxwDFNDQhlPT0Mthmqt6wpJ8q6ZNiAgCHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yMvka+a0BcrXTpDjE7AaNCha+T+4YoylB7Ceezs6nnW+4nHYNVhh2Y0g7+e4WNiE2
	 JaYmI/ajZdKQ3NhY8nbJRX2mNJg+Etc2OBdVV5f7HbWl1B3ebpCoMgtapL33rMUYhm
	 zw7Y/hzKq+CDjGjtL75P2Cav/hnyTtwNWezG9UQY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 141/555] iio: inv_sensors: fix estimated value larger than interrupt timestamp
Date: Fri,  4 Dec 2026 19:03:04 +0900
Message-ID: <20261204100613.096676142@linuxfoundation.org>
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



