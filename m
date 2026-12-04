Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384456;
	b=semMykfRUaakeCkOpqMiBeb2Lhiws3AMwyJJj0L0gBGMpaI3OLZZTQM8XIgKSkGSGtnv
	 ItxU89mCU8UIIbMqIAMcPKpfF51JouaQ0iE5xPBgvGcU/15lpBadokstcvMMFD7qjBVhN
	 Ctfv40DKw0cxoeiIJwjbr/VZDxicioJA0nZy2WmYTGj/sLiPF+bmd5NbkHL5a+jt5zI9Q
	 eRIDA8INejRI8lfSAyDE3W05O+pH6zW6K2UE8jFNQh2SLnXK3URN8bbjJQFexF5qp9gA4
	 hRTevmBkzV85u/Cdi9Liv1Vb7Hl8a3JUyGiE4F5ribOlDoRY/8+/Kc9Ljcf+mzqczVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B3bOwAEqo3OG9aVl0zYDhI1NFT7NRou9A7BuyBQ/t7w=;
	b=tc7eCpeoEkuMCRr+jqaf7uyHyXWF128hcdyCCUiGK62MiJiCbj9wN0F4LKp2LBx1yzZM
	 BKIVBsMusabG1mdBpM6F0Dt6yd4oDgzmXJKVp9iLwClcdibXZC1i35bhFcQocvd7M5aPi
	 bpaHoQf/auQNJv6bOvA40w4hJtTQm6CLnS9Rq/thMan4rZk4T+WGxMBEIy9olcjQvgq/s
	 emJ+ouvjPJWTiK/VYcRR2ay1FdpuJiwTBrgl2Z6ReI94zgwYvcQeb3uTV9cAPFuubMuSH
	 BDYcwnAQpFVsuVPmi+f51LpSdfF53CVM34YlMPJ8TovzInBUVbIhCYxEYQf6PlFIPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFECM9ac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D992F606A322;
	Fri,  4 Dec 2026 11:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFECM9ac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5171C1F000C2;
	Fri,  4 Dec 2026 11:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384456;
	bh=B3bOwAEqo3OG9aVl0zYDhI1NFT7NRou9A7BuyBQ/t7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hFECM9acw9BONnoglGLy/Di33PvfC9QHjkW9kfW0ULiKlSFTuO1S8LyvEkuFDgkkl
	 GLv7BngE4Jczp4pwdAUqTCkYWlxKu2Bxkzdhs4spgXSbOeTKemPfKzsvGn0bm/Dreu
	 Z45lgYdwE7g3ZdX1giWF2I8SL5/Gx9+uRX7/HU+I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0159/1167] ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
Date: Fri,  4 Dec 2026 18:53:06 +0900
Message-ID: <20261204100706.224206962@linuxfoundation.org>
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

From: Richard Fitzgerald <rf@opensource.cirrus.com>

[ Upstream commit 4d07af76ca41cc1a03240cd3b5f44dc428856214 ]

Check that avail does not become < 1 in wm_adsp_control_add(). This
prevents overflows during subsequent operations.

The main aim is to trap a negative value in avail, but a zero length
would mean that the control ends up without a name, so 1 is the smallest
valid value.

Fixes: b7ede5af62ab6 ("ASoC: wm_adsp: Take prefix into account in control name length")
Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
Link: https://patch.msgid.link/20261104133322.1085061-1-rf@opensource.cirrus.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/wm_adsp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/codecs/wm_adsp.c b/sound/soc/codecs/wm_adsp.c
index 2da19de4800e2..7768f57c7191d 100644
--- a/sound/soc/codecs/wm_adsp.c
+++ b/sound/soc/codecs/wm_adsp.c
@@ -42,6 +42,9 @@
 #define adsp_dbg(_dsp, fmt, ...) \
 	dev_dbg(_dsp->cs_dsp.dev, "%s: " fmt, _dsp->cs_dsp.name, ##__VA_ARGS__)
 
+#define adsp_warn_once(_dsp, fmt, ...) \
+	dev_warn_once(_dsp->cs_dsp.dev, "%s: " fmt, _dsp->cs_dsp.name, ##__VA_ARGS__)
+
 #define compr_err(_obj, fmt, ...) \
 	adsp_err(_obj->dsp, "%s: " fmt, _obj->name ? _obj->name : "legacy", \
 		 ##__VA_ARGS__)
@@ -638,6 +641,13 @@ static int wm_adsp_control_add(struct cs_dsp_coeff_ctl *cs_ctl)
 		if (dsp->component->name_prefix)
 			avail -= strlen(dsp->component->name_prefix) + 1;
 
+		if (avail < 1) {
+			adsp_warn_once(dsp,
+				       "%.*s: ALSA prefix too long: control not created\n",
+				       cs_ctl->subname_len, cs_ctl->subname);
+			return -EINVAL;
+		}
+
 		/* Truncate the subname from the start if it is too long */
 		if (cs_ctl->subname_len > avail)
 			skip = cs_ctl->subname_len - avail;
-- 
2.53.0



