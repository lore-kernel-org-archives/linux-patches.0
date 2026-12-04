Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386561;
	b=lkkafvMFfcI8ajiwblLdFcGOvKz6JfbgFl9zU0KQNmk1r8idLsVeoSfeuqLNhytIuE8t
	 w7t/CiHoM3sKX0+0grvgu/WP4p64oPzikSg+8PSK+MdJj5KKMYuRRG20P3B14W17qzgg+
	 Ubp1M5HjjSgM3FQGh/xqC+LUhrsXQyhQBUkDpLWvUcjslFiUAOEeSquXzlqTFx+/92OR7
	 DH16bOkb+4BHFsZj7AxbSCDkLEDGIAuR8LchbVNjM0rjBr4d1PuynS95AGcqhAlSUrMP5
	 XfWEcxhF4mC4rEUYHCgHXME6eG2HO1+kHfwarkXNXutcs4YT2YuOTBWcLhJy/V1K/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nZZ/k815oFDw/k31Fvb1a50FC8H91Es6hEgNDBWZjv4=;
	b=Mwz3pGgxNbb1vq8kCy2YQ6dcqM3SalEpNUpGKlA62qbhAfS7UbpmsScKxat2HLbLdb+Z
	 8ji8YDu4xihR9Hwgtgom5bCa/C36x6Ke1CB04IeTuiVREMmVsSejOsEuzuX33Y4cT547r
	 u6/mR+6VU8+YqTQZ0QgFUnFmY1Elr0BAQXmQ1JoMY8R815DwQUfS+OFxyfYMD0JTwZQR7
	 IgG/dlWHctyOJmTXIVIgGNKooYQF6POYuwC0/U3oUXtNVRx1W3ZgM8C5jmD6Nkv7lYiFx
	 cL5aPEIX1YmYaB+jVBypmI4ppIaenU3FHZwJ4eThyew3wXiT1IHYb90ZgRfpi2aP+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smaxM2WE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F505606A322;
	Fri,  4 Dec 2026 12:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smaxM2WE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8501F000C2;
	Fri,  4 Dec 2026 12:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386560;
	bh=nZZ/k815oFDw/k31Fvb1a50FC8H91Es6hEgNDBWZjv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=smaxM2WEeA6Im8aY1OQ1+SUXoPsgOvY/yx9CSm0erC1ZUAKlLgEjcXRG3e5HxQNFJ
	 XIe1w8F9EXI7P9K0VVjsmQTVnkhmhZDRI8rMT3bIS7VEr6C9uH78s4RPl5btdHnMx8
	 B0iAcUBTpo4Ow6/no2Nl94CFPmfpl68+SSPUDjKE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chen Yuxi <chenyuxi19@huawei.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 1014/1167] ASoC: wm8962: Fix broken headset button caused by wrong guard constant
Date: Fri,  4 Dec 2026 19:07:21 +0900
Message-ID: <20261204100728.618609561@linuxfoundation.org>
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

From: Chen Yuxi <chenyuxi19@huawei.com>

commit fd3b0fc97ea72d027359e7603a1224703cec1864 upstream.

Commit e59075211902 ("ASoC: wm8962: Don't report a microphone if
it's shorted to ground on plug") guards the mic short report by
testing wm8962->mic_status against WM8962_MICDET_STS.  But mic_status
stores the reported jack status, composed of SND_JACK_MICROPHONE and
SND_JACK_BTN_0, which never has WM8962_MICDET_STS set.  The guard is
therefore always true, so every mic short event reports nothing.

Pressing the button on a TRRS headset shorts the mic pin to ground,
which used to be reported as SND_JACK_BTN_0.  After that commit the
button press is silently dropped, breaking the headset button on all
wm8962 boards using the mic detect path.

Test mic_status against SND_JACK_MICROPHONE instead, restoring the
intended behaviour: suppress the report only when no microphone was
previously detected, i.e. a TRS plug in a TRRS socket.

Fixes: e59075211902 ("ASoC: wm8962: Don't report a microphone if it's shorted to ground on plug")
Cc: stable@vger.kernel.org
Signed-off-by: Chen Yuxi <chenyuxi19@huawei.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>
Link: https://patch.msgid.link/20261117070516.3861828-1-chenyuxi19@huawei.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/codecs/wm8962.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -3079,7 +3079,7 @@ static void wm8962_mic_work(struct work_
 		/* Don't report a microphone if it's shorted right after
 		 * plugging in, as this may be a TRS plug in a TRRS socket.
 		 */
-		if (!(wm8962->mic_status & WM8962_MICDET_STS))
+		if (!(wm8962->mic_status & SND_JACK_MICROPHONE))
 			status = 0;
 	}
 


