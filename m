Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384680;
	b=NPDMBhKVVbXG9y9DsHtHCLvZUk7GxyYK5qJpxW0Z8PY/vDqmem+Z/7RuChiu5QJ2gAF1
	 bpPav6k24MgcRyHzPbkZT3bjgysVbqzfFgYfm623zpGWRo2C8bl/eWFWmyEXLrz3/Evyj
	 333E0Y2CD0LPya+NIa97ivEgsrktpocTMjrK/v0aTgEaJWJI7U8d6aIiDPLiFME+ICo2x
	 QbEIOlx8TOgUEBM1HtJUkCXt8p5WKp6Mcyt7GvmfYCtefvg18GifDDCm9X/X6awEEmGVU
	 Z0HsVDQJ2bLS0bcK/Ae56LjOJJZAdaIpig3bmrbbOXTLg7ZpQ9fXJnCFQKN1yWHWegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T64NaihKjHMkj858U/4LAazCxvsR8zUtQj8hyj4Au/g=;
	b=lPO627QmXX2ffRHTw0sPe0D++DbzLM4NY2gRAy5X1il6bBgkKJu9qnOl1bAozDlSXLqb
	 qDlNdE4xR+WQJpe8VEafpKYm8Ckht+uQ9x3xCzUak1K/XO2C9+4Y7zMXCb5yQ/SwzrU2t
	 feCvfC+alC3W2M2Ilzg82gvPZFmaNdhfW+acNjgPbsiNHfgY9REK/t47M4C2eSjtwDe63
	 my47jNVqT8GKYLBPQUgd5SU5Uh0FsbWg0P1+5zyETxlaSCspRJHJ34qINuUBWdTC/iQNj
	 J+eqN1pliQaDem+8GemzBMBOhE9I7+pHE8NAWy9jjZLqnSu4i8xGpBBoBPVcYX3FoPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zVPjkyv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002A8606A322;
	Fri,  4 Dec 2026 11:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zVPjkyv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22EC81F000CE;
	Fri,  4 Dec 2026 11:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384679;
	bh=T64NaihKjHMkj858U/4LAazCxvsR8zUtQj8hyj4Au/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zVPjkyv8tNOLKw3b+0AxmobWV+EnUXAxDxZn/1sPQyi98UqBPc8K2alYExozItTgF
	 IwGB72wl67kwBOsKD63ncZcxesrsJfHw3ZgYuKjdKbaDPOyJHR5rH416V67dr6GLc5
	 K8xEZfi9OMFnaD32YeAyWWV+05CZmypvIX9Gf8UY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0248/1167] drm/bridge: sii902x: validate I2S data lane values
Date: Fri,  4 Dec 2026 18:54:35 +0900
Message-ID: <20261204100708.526619830@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit 444b7116e7ef1fdb5f7db3bc1f74b20098d062d4 ]

The sil,i2s-data-lanes property reader bounds the number of entries, but
does not bound each entry's value. Those values index the four-entry
i2s_lane_id table when the audio FIFO sequence is built.

Reject unsupported lane values before indexing that table. Report the
property name and invalid value with dev_err_probe() so the diagnostic
identifies the faulty configuration.

The issue was found by our static-analysis tool.

Fixes: ff5781634c41 ("drm/bridge: sii902x: Implement HDMI audio support")
Assisted-by: gpt 5
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20260920034833.18874-1-hppiscas@163.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/sii902x.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 4560ae9cbce15..d72ceeaeae287 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -859,9 +859,15 @@ static int sii902x_audio_codec_init(struct sii902x *sii902x,
 	}
 	codec_data.max_i2s_channels = 2 * num_lanes;
 
-	for (i = 0; i < num_lanes; i++)
+	for (i = 0; i < num_lanes; i++) {
+		if (lanes[i] >= ARRAY_SIZE(i2s_lane_id))
+			return dev_err_probe(dev, -EINVAL,
+					     "invalid sil,i2s-data-lanes value %u\n",
+					     lanes[i]);
+
 		sii902x->audio.i2s_fifo_sequence[i] |= audio_fifo_id[i] |
 			i2s_lane_id[lanes[i]] |	SII902X_TPI_I2S_FIFO_ENABLE;
+	}
 
 	sii902x->audio.mclk = devm_clk_get_optional(dev, "mclk");
 	if (IS_ERR(sii902x->audio.mclk)) {
-- 
2.53.0



