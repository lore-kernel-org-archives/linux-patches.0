Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387056;
	b=Z9lT5YHLO+06LRlPYEeFUy69qMcSugdRHnnr0QMmnWd7xGwmBvvUNkhmCagh9km2YCc+
	 AVAHCbuzPxFXusKuZWtWkyWHYl/sV2gYyOZvE5gGUTe0Dajag1Rn6VPl+6CuFbjuIlxd7
	 zzlts3qk6PVt8Va4hnDkNbnUS7+4QkZb1d4Dk7vN/ePrIiXvAhpbehyRr3gtgz6lYHnRz
	 QlS3vYW3e32dG5HktCfo0VJwcgomQfPHu9rJ1//6t0B+iuFL+DiXKidLKv8HxtcAF3HvZ
	 /npbGFVyBFXhP6p1jCzDYPUJyRJR3yBHPci5OFe/c+LRGKZWs9hbU9bahTeWUcba2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Syrx8cvbSRJd6Rk3WVypGG+Ylzt0bJGPJg7A2lBlkKg=;
	b=WUDKNxbL+m2ku6ZjmV5NRZ790vLVOoR7lmnQfP+/qBO45UBiZOGJF10UaFv/4g+IcVYg
	 amBLIpRqWhRu8Btsyhj3yhSUmqCFMAGXYTDJgAh0tlUe4cHFwoIeHu2pR0crxW3z3eUsg
	 kKiW26UiITrPW01wFdwAh1eXdodftWSCGDOfWkRGW4Ty3zVBmNLzcwTQFPW3Ve5WjrNlD
	 hrIG6KYyyiy+AGfZeLN6tFIdPrLLZyH4f0d2VVdAUxud8E2dQh3BRcBkkFph7o55v9pdX
	 VvktElTq/VFcOoDg7BpmtBMNfXtMnpm/y4/GcWLXcVHF6GB+JyJA8XXl/YGpCDYfsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="NUu/em2f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCDD606A322;
	Fri,  4 Dec 2026 12:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NUu/em2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70591F000C2;
	Fri,  4 Dec 2026 12:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387056;
	bh=Syrx8cvbSRJd6Rk3WVypGG+Ylzt0bJGPJg7A2lBlkKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NUu/em2fpawUdDgh49vKFlUmycKpx1RFwEmGabwNgG+SYoZxeDzLVRP7QZ5k+cqGU
	 XqnBRCuaYRVNjnwz7sUQC/OdhE8JN/pwxMgN7C4HaPSPG3guqWCFuHRvsqknLcX+0p
	 J3FjgLKc0dysfeqcxu0CjtXeTSunH8tzguxt+VS0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0116/1059] firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
Date: Fri,  4 Dec 2026 18:54:07 +0900
Message-ID: <20261204100647.223593385@linuxfoundation.org>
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

From: Richard Fitzgerald <rf@opensource.cirrus.com>

[ Upstream commit 39d31f76ad1b12f1b5e6ef4c15f89e6b3c3f603a ]

If cs_dsp_power_up() fails on or after cs_dsp_load() mark the controls
disabled and free the alg regions.

Fixes: f6bc909e7673c ("firmware: cs_dsp: add driver to support firmware loading on Cirrus Logic DSPs")
Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
Link: https://patch.msgid.link/20261104152402.1153795-1-rf@opensource.cirrus.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/cirrus/cs_dsp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/firmware/cirrus/cs_dsp.c b/drivers/firmware/cirrus/cs_dsp.c
index e7988e29a0006..dbf80267c5f89 100644
--- a/drivers/firmware/cirrus/cs_dsp.c
+++ b/drivers/firmware/cirrus/cs_dsp.c
@@ -2635,6 +2635,7 @@ int cs_dsp_power_up(struct cs_dsp *dsp,
 		    const struct firmware *coeff_firmware, char *coeff_filename,
 		    const char *fw_name)
 {
+	struct cs_dsp_coeff_ctl *ctl;
 	int ret;
 
 	mutex_lock(&dsp->pwr_lock);
@@ -2679,6 +2680,11 @@ int cs_dsp_power_up(struct cs_dsp *dsp,
 
 	return 0;
 err_ena:
+	list_for_each_entry(ctl, &dsp->ctl_list, list)
+		ctl->enabled = 0;
+
+	cs_dsp_free_alg_regions(dsp);
+
 	if (dsp->ops->disable_core)
 		dsp->ops->disable_core(dsp);
 err_mem:
-- 
2.53.0



