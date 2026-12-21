Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869249;
	b=0u/o2lgpS8FAL0FBXtD9Jgp/RSlSgm58L3uYLeF10OaenhkaBDann5C8U/QLv6GNLGzY
	 34CcTwXXf1WwD6oRugUuFYU9+kyy2Eucuu13EKG6ARaXJVUqG/0eqFfm5ni7GKzjTW4Y9
	 K/6kpjg4rH/OyRUK6cLrekhmo86jf0FO0nDP+lrLIZx/pLeXOvULNQPyubzoqHHCtkwuA
	 fL6llHRG8rWDD0jD1aqOR2mhINWouPtFLo03PlrGken03lvSqbSfoSa3yHOO1Fcvis8d3
	 Q2cZWXzMEi09ug/FDVjJlqEcqsEoN59q+Lxfls2rh1DBhfAO9MrVeA35cGOaIRIQoog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9z0u7zbrfWU6jB7YnYtKUZSJdeNnyjzm6lAIzXCOies=;
	b=O4h77gBQj3C2dZDiiM+hAEU8AGHYRQNaAlrIRolD7KkyOk1NMCryYvaZWho3aAnPvacu
	 RgkpT5Z+avtjUwsvZDfcCmuZdn4KOqVP4MZ2sKUtSsnoMUDOjHrdVYPswHlty/KFZfCLb
	 DM7yySH1LEDeYmus4OFcnyv8SykUHL86phNexwPtjUmvwNgwrHHoWRko7I4U7ky1SXY1i
	 EwNR6qILfMkLtaqzIAD0Tif3x8BTLd984GcQcCU6M1KA7Wyj/z4W8Fdu+zxBWbaL6NRHF
	 p+9ixTf5CGpZo6/rg9fkYfpThloCd7zGwYIVWp/kN/GkWYb6LzYW8Z3CQiBygydcybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lNMD7/DS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D805D606A31A;
	Mon, 21 Dec 2026 16:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lNMD7/DS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309A61F000D9;
	Mon, 21 Dec 2026 16:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869249;
	bh=9z0u7zbrfWU6jB7YnYtKUZSJdeNnyjzm6lAIzXCOies=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lNMD7/DSoUPLY8dVn2q7SwtK+Ns0UsX54+6HAz6N72aztwoFPZNvBqkSWNfwXpiKg
	 wfPVe5RfKFrh3aLTXiyZTFY+CY2eF4yflzmPLukNRCn8xCW+Dalcv4zSwnhlrr6O29
	 vAlBX2vNOjnvT1iv+4KYO+fmC/6d/Uuu/y52FNP8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 266/359] ASoC: fsl_sai: Enter cache-only mode before disabling clocks
Date: Mon, 21 Dec 2026 16:52:46 +0100
Message-ID: <20261221155112.227173810@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Shengjiu Wang <shengjiu.wang@nxp.com>

[ Upstream commit c187bb58a2ca5e15b9fa53c96d066958477224cf ]

Runtime suspend disables the SAI bus clock before putting the regmap
in cache-only mode. If the interrupt handler runs in that interval,
its volatile status read can reach the hardware with the clock off.

Switch the regmap to cache-only mode before disabling the clocks. The
regmap lock serializes the transition with in-flight register accesses,
and subsequent status reads fail without touching the hardware. The
interrupt handler already checks those read errors.

Fixes: 2277e7e36b4b ("ASoC: fsl_sai: Don't use devm_regmap_init_mmio_clk")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
Link: https://patch.msgid.link/20261210020957.2465166-1-shengjiu.wang@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_sai.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
index d232c8f530615..566719c28ece5 100644
--- a/sound/soc/fsl/fsl_sai.c
+++ b/sound/soc/fsl/fsl_sai.c
@@ -1928,6 +1928,9 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 {
 	struct fsl_sai *sai = dev_get_drvdata(dev);
 
+	/* Block register access before disabling the clocks. */
+	regcache_cache_only(sai->regmap, true);
+
 	if (sai->mclk_streams & BIT(SNDRV_PCM_STREAM_CAPTURE))
 		clk_disable_unprepare(sai->mclk_clk[sai->mclk_id[0]]);
 
@@ -1939,8 +1942,6 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 	if (sai->soc_data->flags & PMQOS_CPU_LATENCY)
 		cpu_latency_qos_remove_request(&sai->pm_qos_req);
 
-	regcache_cache_only(sai->regmap, true);
-
 	return 0;
 }
 
-- 
2.53.0



