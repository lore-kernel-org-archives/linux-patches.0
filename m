Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387856;
	b=AdxkYd4+R69hsT9VMZGK5psIGO/FL9FbZbPNHW/Oq5A6Pe9KecVqPxzvK2Ho5msciDEq
	 KVV0v5fqs2kegGTMi3AToUBUKDL/OQcgdQ0GH/UOp+vBzYnJ87gQmgDdFbp8OWZjVs0AD
	 6lmYf4OHfxYOcUvpYQAeZzI6dqAYaea5/fRn1qnI2jOkW7L8haUWJqtGHMXtAK4j9Tuvu
	 m0/q5HYinolhclJknPHL83ygY85k53CdOkhz5tMgiSxYe/p4FyAXfe2ZSJ5jwiLBJBany
	 yLrcXLT3og927NsMt4HmGgqyxWkD2bzS71doCAQigFZT91AHrLL2so9NY6Ao2+EGptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JCX5vse5xiwzSUOqJyjJCFcLz7pt5ccgyNnfVtNNi20=;
	b=F63I8/L5ma0h3ljh9srRS1bXM5aUtoTspEMxvZYMuIzj3LOocBossrkGTYy0GUm52rHK
	 t9ZSn9F2u4LbweqqnIECsE6TmCpzGKV6lZCTwT3YWvD67mFVPG978qe91XzVLx2u6EVM9
	 EoduKuBi8S4LLQ6MEC8t7Q+rsbVRYcMaLB9U2Xidqz/Em0w/omVX/VfJIsp0Se2gQCQKc
	 bNwkqXgnJehE15/0QUyoPf4u42JAkWasvdKqc379BmBfqm9B3b77NpzmsUNjk/wBDLIoz
	 1g6X7geuYrICMEb5kI+oFI0W1G7U8nvxu5yNESLXo2xitwLQ2L36RzZnZHqjd3J4dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mHvHRpat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76633606A32C;
	Fri,  4 Dec 2026 12:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mHvHRpat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E022C1F00897;
	Fri,  4 Dec 2026 12:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387856;
	bh=JCX5vse5xiwzSUOqJyjJCFcLz7pt5ccgyNnfVtNNi20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mHvHRpatnePb7RnP3c3+NxhXGJUVM+LzljbmZ4MRozqXVTZZh64SufL1mmxbdqPEA
	 igFY51+/YrBBmEEN/AUddlu0AsA32rkFsNiEtyNf86ERmGUUjTHtxCe1n1WDKU4S/b
	 Vvv/hpagVMN/UE08g/6vwaTecskfmHUeaNTRBtic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0386/1059] clk: qcom: mmcc-msm8960: Configure PLL15 only on APQ8064
Date: Fri,  4 Dec 2026 18:58:37 +0900
Message-ID: <20261204100654.301860316@linuxfoundation.org>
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

From: Abel Vesa <abel.vesa@oss.qualcomm.com>

[ Upstream commit 342db3b6cf7bad2a53ccd5e2d844faf260953d9d ]

PLL15 is specific to APQ8064, but the shared probe function configures
it unconditionally, including on MSM8960. Its configuration registers
at offsets 0x33c through 0x348 exceed the MSM8960 regmap maximum of
0x334, so regmap rejects these accesses. The PLL configuration helper
ignores the errors and probe continues.

Only configure PLL15 when the selected descriptor is for APQ8064,
matching the existing variant check for the GFX3D clock adjustments.

Fixes: e216ce60a9e0 ("clk: qcom: Add support for APQ8064 multimedia clocks")
Assisted-by: LLM
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20260916-clk-qcom-mmcc-msm8960-fix-pll15-config-v1-1-11fae0be111d@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
[ sashal: Replaced the upstream desc == &mmcc_apq8064_desc check with the existing is_8064 variable, because this probe has no desc local. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/clk/qcom/mmcc-msm8960.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/mmcc-msm8960.c b/drivers/clk/qcom/mmcc-msm8960.c
index 6bf908a51f530..96b5033ed393b 100644
--- a/drivers/clk/qcom/mmcc-msm8960.c
+++ b/drivers/clk/qcom/mmcc-msm8960.c
@@ -3126,7 +3126,8 @@ static int mmcc_msm8960_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return PTR_ERR(regmap);
 
-	clk_pll_configure_sr(&pll15, regmap, &pll15_config, false);
+	if (is_8064)
+		clk_pll_configure_sr(&pll15, regmap, &pll15_config, false);
 
 	return qcom_cc_really_probe(pdev, match->data, regmap);
 }
-- 
2.53.0



