Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869667;
	b=aD7jS1Kd6dTdazTsctuKGy+5qyKTBc9/ArsHHlK13M7Z0BRbRVTOWQQOmM6vIHavP7Er
	 f282up0ndoJNqoa20gXCDSymnKhEknPkyMTL1PE01Iyd/q0MVhqoLlPd3xP2RUzueRU8m
	 IcKcR0pzFfmXb1JbR/MSQoHjmLIy6fdXHXTs0cr8WMAlTeLTvxtVHjoVvwQrhduxmNTSb
	 heP8UKRTXrpPaWLWdT4Y8PUn0sLD75H7LJJFqmBu7olU9Wkx77Pc81zsetaBEhtttgZg0
	 Z/YmDplRQrp98QMomDKK5F4pXA2SX+cLbwyKIw0E4pCO2M25W2CbgaNCKJgtKkTuULg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wv/9KtkB/upDM5HxXOW3VP9HsfP1QkL9lIWWExXJjHU=;
	b=5dZuBSx7m9fh3MWcZvhfnrcCkR4xei95y2UqzI1HR9NnqhvWh31Qrh+fTQTdSUzHl03d
	 owisO0zkjy1NClXmaD0aCM2NiwzEXSiGxolRbMq4ZRXCwMbmbLRvzIIqT6jYtVamiVaHx
	 Y4mngbwPvZxmjDuHoH1jeG51H7VojAnI62HSLh4w+t1D4f8p586PcwjVmVKp8M/28e0dF
	 RGmmZxP/QdMjBCI0fTjFGkSNjTDK3og1JYTrtdnLlPKauSoUn/vlh6MOOyoO3Xy88Z6j3
	 fRJmCFwKAwEGDMFkVWOIfulJRACB3xt/yeQrSuN4XohjAXo+ivQ8kV5IzoRFrkKvhtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IHDlEzBo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE663606A31A;
	Mon, 21 Dec 2026 16:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IHDlEzBo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E79C1F000D9;
	Mon, 21 Dec 2026 16:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869667;
	bh=wv/9KtkB/upDM5HxXOW3VP9HsfP1QkL9lIWWExXJjHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHDlEzBo1bmdb3rUaPmfmLFzqBzJZEjPBrgIpQIhLscYBoW+mtJn1yNHiV2g5Els/
	 OcjK13tl6brNqmT00HKHC7EHkcWti9GJk3gck3X7fUVZDf02ZDPuguaRI4O4gnHXal
	 mBSpfQQxFBKRbu3uWiCgQDZ8wzl+uHA9cwxVp11I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	gannovera <gannovera@gmail.com>,
	Bob Song <songxiebing@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 083/336] ASoC: amd: yc: Add DMI quirk for MSI Bravo 15 C7VE
Date: Mon, 21 Dec 2026 16:50:24 +0100
Message-ID: <20261221155105.260263448@linuxfoundation.org>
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

From: Bob Song <songxiebing@kylinos.cn>

[ Upstream commit 0e60d96616640ffcf51b81a87c71e30d92385a93 ]

The laptop requires a quirk ID to enable its internal microphone. Add
it to the DMI quirk table.

Reported-by: gannovera <gannovera@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=218402
Signed-off-by: Bob Song <songxiebing@kylinos.cn>
Link: https://patch.msgid.link/20260430014920.141276-1-songxiebing@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 14b805cd46a74..686c03cbd3fd7 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -493,6 +493,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 B7ED"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VE"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0



