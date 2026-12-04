Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389070;
	b=KkR0ltvVoudrSDqV/zfhcsIfd64DOyo1ozrgK+gRB/LtT2iwKEJzxfWoEGIDVPYplqW2
	 C34lITwM13ixFq6r2jUrAnzmXoh44b0M2GFnN9MN7UJY67LBFEdWFmSqlDjzO3tG3MptQ
	 eiSgM13WOthOndIwIr0fv4ooGFBUY1m24o25Vb5DhOJ8Swn+A7dmkOwxV9vsNOI3LgCn9
	 EymHsQshPbCMYl+Vn4e7sU0OWe3xcDOSh2AkvW9+N5fQYejoVwlUhFPnOtCugp2e/L4v0
	 xy1KcluuDnhjOZiI0L9ffsxSRHd/tAHEoY8pzUvH+AinkmywlN+RTRRqPeeXD7zpqLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9ll0ifPiCXJCFyOXE+OZ6zuNpAyoQbuTAJvgARaHkA=;
	b=u/kdy2/roYMmlytwUHLqc3WvoydyTvjXag8ekzo5exmbfavSRtFCM8l1M7LqN+TlZ7n/
	 FsjI/6aOhymIMVbeaoKgOADCboLk1ld/2jXYLZ/OIjOSO8IIBosMKbk79W54ExTENIIBl
	 nnl39jkriKcKHiVhmI0s8gH1WkbVewd+xhyJ2chQGewsBYfgwXGv7zDodX8sleZkM2x2u
	 sYFHhldKBr4jPwhtFgcZ6WLW0GyZVn1F8Uz0w3wzv0qtq1N0F72yvEXzzNaXmATWlgYk+
	 eSXtrdSROsZMy94gRu0/0NcBa5TuGuwCn3P2IQBx0Gyz/wDKHGCkbdPAqDg7yE++H9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZtXJaqpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDB8606A32C;
	Fri,  4 Dec 2026 12:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZtXJaqpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733BE1F00A17;
	Fri,  4 Dec 2026 12:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389069;
	bh=L9ll0ifPiCXJCFyOXE+OZ6zuNpAyoQbuTAJvgARaHkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZtXJaqpNIv3CQolxLGkR4DgIFvpyNdlK1Gu6htG5u6z9v2J483Q9BDg9wXEaqs3ja
	 drCQfGcgsHorsBtZsDD6op7fKN67bYQHvA+HcPBU8O20X6T7D07gX5c+NFuetc6QbM
	 AH4yBHnWXU4zI3GRME4DXFlJsKcw/b+N+lt/pCnQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0856/1059] ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
Date: Fri,  4 Dec 2026 19:06:27 +0900
Message-ID: <20261204100706.200190933@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

[ Upstream commit fbeac9352de6584bd5eb7c23d2f224339772c992 ]

hw_params() can be called again without hw_free() in between, and
hw_free() is also called after a failed hw_params().

fsl_asrc_request_pair() always takes a new pair, so a second hw_params()
leaves the stream in two asrc->pair[] entries. Only one is released, and
after close the other points to freed memory, which is dereferenced by
fsl_asrc_isr() and fsl_asrc_m2m_suspend(). After a failed hw_params(),
fsl_asrc_release_pair() releases a stale index that may belong to
another running stream.

Keep the owned pair and only update its channels when it is requested
again, and ignore a pair the stream does not own on release.

Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform drivers")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://patch.msgid.link/20261116093751.138455-3-stefan.ghetu@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index 4a1229c29b2e2..c906c6c2e4d69 100644
--- a/sound/soc/fsl/fsl_asrc.c
+++ b/sound/soc/fsl/fsl_asrc.c
@@ -210,6 +210,8 @@ static void fsl_asrc_sel_proc(int inrate, int outrate,
  * It assigns pair by the order of A->C->B because allocation of pair B,
  * within range [ANCA, ANCA+ANCB-1], depends on the channels of pair A
  * while pair A and pair C are comparatively independent.
+ *
+ * If @pair already owns a pair, it is kept and only its channels are updated.
  */
 static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 {
@@ -221,6 +223,19 @@ static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 
 	spin_lock_irqsave(&asrc->lock, lock_flags);
 
+	if (asrc->pair[pair->index] == pair) {
+		if (asrc->channel_avail + pair->channels < channels) {
+			dev_err(dev, "can't afford required channels: %d\n", channels);
+			return -EINVAL;
+		}
+
+		asrc->channel_avail += pair->channels;
+		asrc->channel_avail -= channels;
+		pair->channels = channels;
+
+		return 0;
+	}
+
 	for (i = ASRC_PAIR_A; i < ASRC_PAIR_MAX_NUM; i++) {
 		if (asrc->pair[i] != NULL)
 			continue;
@@ -254,6 +269,7 @@ static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
  * @pair: pair to release
  *
  * It clears the resource from asrc and releases the occupied channels.
+ * Nothing is done if @pair does not own a pair.
  */
 static void fsl_asrc_release_pair(struct fsl_asrc_pair *pair)
 {
@@ -261,6 +277,12 @@ static void fsl_asrc_release_pair(struct fsl_asrc_pair *pair)
 	enum asrc_pair_index index = pair->index;
 	unsigned long lock_flags;
 
+	/* Only the owner clears its entry, so it cannot change after this check */
+	scoped_guard(spinlock_irqsave, &asrc->lock) {
+		if (asrc->pair[index] != pair)
+			return;
+	}
+
 	/* Make sure the pair is disabled */
 	regmap_update_bits(asrc->regmap, REG_ASRCTR,
 			   ASRCTR_ASRCEi_MASK(index), 0);
-- 
2.53.0



