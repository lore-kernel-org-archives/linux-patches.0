Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433906;
	b=fPd3JBoG0Zq2XKljr8AF88O2+ZRcmLlUfYM9qVHCa484LrKxkLZXQFBcE3HGLFhLSAI/
	 j7uBC6+7EQEIppbjEhjuktWn69nkTE8h03gxPvyF6pHNCoUXTTSgFzCQwGBUxcUy0YheP
	 +ML7FuxsNwTGkOT+5Yv2nIamrik7LxYW10fpMeEN6KacMBV6KU3zYz1CHfftHtgU0gIK+
	 7JVe52on/iLdsf7co3Tl/WW6Ax9Ilh2O/+3WyoLaIzMjRf/Sb3ALTG4z5ubqvvedI7QYy
	 afo5ZWl8+1F20FqbNKZ0bZNyLAsVU8mjRSZPXmofkj8i9h/cQPs2RfjWafJ3qDwWuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VWHdULf2kypkm5njTljm9shZBAf9emLzXAbCTXrXuAs=;
	b=fG+NQM497S0IJCwiWwyoKKoJ19NjuBP+BNOFFxc90cvWj+rX+ZmwbpUpEtHPSpDJqgDJ
	 6JlvSqK4fQrPY0YougGhLYbl7qxmxrMTNfUaWEqNJ/ybfWDkIozNClYFwXjsGOuvWreU/
	 d4WqOt+/ZPPLzAF351UypCcA8avAOuVRBbosm4iaxRo8XKsx2g5zh0cBoLEPjpqN5quMX
	 HPlwRiLst/TVxij5JUf530+3uCRk1p9iy1UEBsJLz3c6eZfjUg7YATpFwHnuReisczNfg
	 TvpDMadxtLo6KAS+yxNVvjngOL0TXq+yv+9aadPQDnBK6g/tT/Gqwmcj8TFtfVXv8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eidBFe/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C24606A321;
	Wed, 16 Dec 2026 15:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eidBFe/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C25B1F01562;
	Wed, 16 Dec 2026 15:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433906;
	bh=VWHdULf2kypkm5njTljm9shZBAf9emLzXAbCTXrXuAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eidBFe/5fNxMeuQbdtZxx+y9Ib0NJFIw5K/zBjugJrS+tH4TI1NrRjjmU2mxVv9us
	 u9RjI3bkE5obPnvai4owtYXK8ouwc4uHUaYv6KPmaH1O2lx3D75sJKSuBM4LZ6fSVu
	 Q4z5ZI5WzVltvzgTFLTWJNx54D6//HV4l7YiFyJQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0363/1124] ASoC: tas2781: Avoid possible zero-division
Date: Wed, 16 Dec 2026 15:41:44 +0100
Message-ID: <20261216145351.513309954@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit f66297be665c067d2e96da9ce1c5767b587e17b7 ]

The calibration preprocessing code in TAS2781 codec driver has a
division with the value calculated from the firmware data, and when a
malformed firmware is given, this could lead to a zero-division error.
We already hit and addressed such a case (commit 8dbab764f1e0 "ALSA:
hda/tas2781: Only accept CRC-less V1 data if all entries are valid")
which was fixed in the caller side (HD-audio TAS2781 driver).

For avoiding such a breakage in future, let's add a safety check for
zero division in the callee side, too.

Fixes: 05ac3846ffe5 ("ALSA: hda/tas2781: A workaround solution to lower-vol issue among lower calibrated-impedance micro-speaker on TAS2781")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261119131045.2152868-1-tiwai@suse.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/tas2781-fmwlib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index 209de6d7dc042..9d193d743ccb2 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -2547,7 +2547,7 @@ static int tas2781_cali_preproc(struct tasdevice_priv *priv, int i)
 		 */
 		re_org = r0_deflt[0] << 8 | r0_deflt[1];
 		re_cal = data[k + 1] << 8 | data[k + 2];
-		if (re_org > re_cal) {
+		if (re_cal && re_org > re_cal) {
 			rc = tasdevice_dev_read(priv, i, TAS2781_PG_REG,
 						 &pg_id);
 			if (rc < 0) {
-- 
2.53.0



