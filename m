Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387410;
	b=sfILDQmpmQuc5etp8g/oSAYxZv19oC/Q5vIecxp+KWosq+4S4R+U/xif4W80Q+IstsVo
	 rVv3h2Ey6I4oNCNneHLhp3tRmv589GN3IXVYIqNQLiUn2KII04UE8VtcT7b9aG416UF4/
	 8AiqV2Q5WTe7xENFGRClJNtTlQU8p/XrhpxrWiNe73XBcs9QlituFM3wRcZuM3BfBGbRd
	 IbXXotlNkp+u7Zi2f2TVUT9kPEjZLus7+q5MMZLQ8CllvduuDp5yz2My8eaVJMOTJ6UK/
	 +FdRj732bOsmCNCA3VyVDX9TJ1Z7apkyx54ycZBKwyRWPQHPEDAlNnsM2rTCtMWcfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=saYjuWlCOrj9xWvsdadTDvWhf9EeTf5e7sCGEqx3XC8=;
	b=N0Zi1B5ezMP4sJYa1Kc780ouEMgOLt4ZMJ9bGGX1hU1+UR7DDRkrFu1ql9EP+Bf80rAs
	 3CzB0BGrTCDnQpHhKhWMK2YpLC4qUCVZTt0fXavonacn0SEra8Jv6p+56d62ShrcLipU1
	 TJdj1QSdGnZaS1xWMtWMnFmWFoxy/310ePGi3m7F+Sz9adu2mC/tLJBU1waRw3Meh8G9b
	 CxOVMC9cLvK9+L/JMkFQizhiQROOrCJjUN/j97QX+Y4zaEdnl0lkj4YdT6fJpcQSs4JNR
	 ovbEtPlWoKec3ID0DNzHW/n6ZO3R08FVDuOLyanFVLSlkVNaX+NC/REfXdd6bFMJmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="T2i2se/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43843606A337;
	Fri,  4 Dec 2026 12:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T2i2se/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B5E1F00931;
	Fri,  4 Dec 2026 12:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387410;
	bh=saYjuWlCOrj9xWvsdadTDvWhf9EeTf5e7sCGEqx3XC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T2i2se/3db76QDLHipkoJ9Jctt92BOe6xs8CuNJHxCFyVczV/cPLkugIWlAAjbf3e
	 nVrYx3sp2HtKAjNuccbQQ0QhHh+Ex028onAFxcnKSTPuZpGcE5uIB167jVA5RoBuPX
	 ty9asoL1K8eAp9tmDd6mkMdnDIm2YeppfseHwrUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0191/1059] drm/bridge: sii902x: validate I2S data lane values
Date: Fri,  4 Dec 2026 18:55:22 +0900
Message-ID: <20261204100649.225764413@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 6359d6f53a1b6..f5a346db1a69d 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -819,9 +819,15 @@ static int sii902x_audio_codec_init(struct sii902x *sii902x,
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



