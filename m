Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917495;
	b=oAA8L2rkBL6cf2WtvSbrALfXCm+JhyX212QAau7Y+CXl5RPd4+3gIdqgB1Wc/P+a/4O/
	 MdB9gR6KJ6TZzOQC4mjozK1LKnzv8KXyaJckw6gupfXjAe5CeLS5d83IhD/qWE8bQsNHw
	 gNWr5+KZpLVVVV+PJ/TYp7k/MZe5yO0KulhK/rKZMvB7d3STcMN9i2MhuQYpnXdGJfTgM
	 jNiGZJT+XuGLtu/SkXb82+l0x99QFOIMEavfi5rY6ndybN9+3VwUzlnReZQ93upM8slBf
	 4lGeG6199Vp+qVJsPj701bCY0mmG5w4bZYOGh82+RikCUI5qqDMAMSVGDUqtC5D/u1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ULZbiZg7MScNER0BR87NmARMtYarxymB/0GgkEcNmPg=;
	b=4MeISdTaOKNnNMgehtc9z9o8mRIoMVsLFnUAxQE4B1OODRwehfIQEzr/8YNHcq4lPdYo
	 sMlyyit62yj41xvBLqE++obtNYXPV2mI3AsNMEXnpTBRUMRG9z1P1PWLK+AAQArvkYOKN
	 ED837dy8fEdyegoo8irGAq07Cw8tY6Lkzwp/yXrbyDBSN73pww+bE0VDEHRrB/kY6HF7E
	 oQBIvKfxKdUjz1p+zm/RiTD+R21FCOgt44mHC2l22ucpBoc3z2PQRWlIg670jMwteIIPR
	 Y9PcAQCOZiQrp/EeQ7XbCia/2me46u1+qlP3E8S7/EIwy/ZfBZIb6q+bcHILG2CUMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tHG2Bbzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B77606A31D;
	Thu, 10 Dec 2026 15:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tHG2Bbzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6278D1F0092B;
	Thu, 10 Dec 2026 15:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917494;
	bh=ULZbiZg7MScNER0BR87NmARMtYarxymB/0GgkEcNmPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tHG2Bbzd1Gx1TyYfKnvetDGPykXPVrUeOqNpmPArFIaPxKY3JT1bLcYLxLu6j8QAV
	 6JvTCTQJrnpJu2n3aBfSCLbBFphe+h2EmXRU3ksL0blUoFxi6HXp62+g/ylA/JjPGz
	 sUgWRKrAcDnmDz0LyJUu1NcEYqKBIM049YZgDvSg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 250/443] ASoC: soc-core: copy the DAI link names into the card
Date: Thu, 10 Dec 2026 14:37:33 +0100
Message-ID: <20261210134026.767849490@linuxfoundation.org>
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

From: Tyler Baker <tyler.baker@oss.qualcomm.com>

[ Upstream commit 33a130f6ed8c75ed59b12889a417a57fb80d0abf ]

snd_soc_of_get_dai_link_codecs() and snd_soc_of_get_dai_link_cpus()
keep a DAI name owned by the component, which is freed when the
component unbinds, so the card cannot bind again afterwards.

Copy the name onto the card device, as simple-card and audio-graph-card
do since commit aa173b70d372 ("ASoC: generic: keep fallback dai_name
stable across rebind").

Fixes: e894efef9ac7 ("ASoC: core: add support to card rebind")
Fixes: 900dedd7e47c ("ASoC: Introduce snd_soc_of_get_dai_link_cpus")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Link: https://patch.msgid.link/20261106054333.2748248-2-tyler.baker@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Adapted the context lines to call __snd_soc_of_get_dai_link_component_parse() instead of snd_soc_of_get_dlc(), which this tree lacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/soc-core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 33c991e578629..954c9e4ec22d0 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -3420,6 +3420,18 @@ void snd_soc_of_put_dai_link_codecs(struct snd_soc_dai_link *dai_link)
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_put_dai_link_codecs);
 
+/* dai_name belongs to the component, which can unbind before the card. */
+static int snd_soc_of_dup_dai_name(struct device *dev,
+				   struct snd_soc_dai_link_component *dlc)
+{
+	if (!dlc->dai_name)
+		return 0;
+
+	dlc->dai_name = devm_kstrdup_const(dev, dlc->dai_name, GFP_KERNEL);
+
+	return dlc->dai_name ? 0 : -ENOMEM;
+}
+
 /*
  * snd_soc_of_get_dai_link_codecs - Parse a list of CODECs in the devicetree
  * @dev: Card device
@@ -3449,6 +3461,8 @@ int snd_soc_of_get_dai_link_codecs(struct device *dev,
 	/* Parse the list */
 	for_each_link_codecs(dai_link, index, component) {
 		ret = __snd_soc_of_get_dai_link_component_parse(of_node, component, index);
+		if (!ret)
+			ret = snd_soc_of_dup_dai_name(dev, component);
 		if (ret)
 			goto err;
 	}
@@ -3504,6 +3518,8 @@ int snd_soc_of_get_dai_link_cpus(struct device *dev,
 	/* Parse the list */
 	for_each_link_cpus(dai_link, index, component) {
 		ret = __snd_soc_of_get_dai_link_component_parse(of_node, component, index);
+		if (!ret)
+			ret = snd_soc_of_dup_dai_name(dev, component);
 		if (ret)
 			goto err;
 	}
-- 
2.53.0



