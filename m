Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910762;
	b=YgUCq3r/AjDS3FWgzDabBggJNbYWJ7t6cDeBaPP9G3PpbiXUqCONvIqWF7s9/KEWK/xp
	 01JHlh2lbLgIV1KHEq6oeVFqZ6YLBi08XUH6s9tsiMSynB4JOcYEW3f5utWxR/aySoYLe
	 jEdB46vYhn1hHRf0ptTxvzokZ5K3oFgZ4iZXCgiDXhIO66thYTsX19fCXPRR0ZJHgogip
	 0e09KuMqPMsVlR/BCmEG3tJ8FHN1MKyV3YKeFdt2dCeULU++1a6/0RO0LBzw3zbKbJRP0
	 /ujbe8KsvrOqzuF0oO40sifxt/Uk7n0VnqpwG9k/yJG9NBLEZOj+eWT/LbxJ5TK9/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t1fuCjGbtx94dTfKTuGc66kxbPDKIkY5mcugNUxSadU=;
	b=W7QU4SQDPL9VLexgFAmiCgHd/Oi2KZwiLJP2UtTLCKWFiO2cL/v5TlFRlLJ+cAg/mIi+
	 0RIo2p8kQFNhV6xMfqJUAGQ74mwNLLor4DAA4oXVuob7biE8JU3eeDWQdiwdBR9E2RIYU
	 Ux3wmwBhbewY682etr40cV9MduyWpzCU9xi+wbFrVk5xH6CWXFA4DVs2uttOjKv/Rifxo
	 IC8aGoUE5zgOcP3a1rWDyw//t4of3o5GXCXA0Yu8sAYexf1cLnow0/D7OghEXrjatlI5n
	 Ci70LEcriR6jl9ShGx373R2ewFp2dCB1dfVYgoLiPjNiU4D3AXqnXvaUOk3925VHfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aam82sxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27346606A31A;
	Thu, 10 Dec 2026 13:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aam82sxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9461F00936;
	Thu, 10 Dec 2026 13:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910761;
	bh=t1fuCjGbtx94dTfKTuGc66kxbPDKIkY5mcugNUxSadU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aam82sxTTzv/hS/YwAYsxMOwPc5++VcnR/Y27qZXKGOIjFzzBitIvNEN4l6Ir1AdG
	 hmut6VIb3nh+6Ol0Cz+UP7CSld8aLPa5DvALAPfm2/7OqSg6tG8xyw02izBtibY6AU
	 1UCkXtQZSZvYsabT6luNt7ZRwX/pn/H3cq1KNA4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 227/509] pinctrl: qcom: hawi: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:14 +0100
Message-ID: <20261210134029.391069154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit f666ce3884316635cc2f7e371a62ec5167613626 ]

The egpio function in the hawi driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-5-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-hawi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 3486a6d63d10e..6856ace6db1b2 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -1211,7 +1211,7 @@ static const struct pinfunction hawi_functions[] = {
 	MSM_PIN_FUNCTION(ddr_bist),
 	MSM_PIN_FUNCTION(ddr_pxi),
 	MSM_PIN_FUNCTION(dp_hot),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
 	MSM_PIN_FUNCTION(host_rst),
-- 
2.53.0



