Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910750;
	b=OhcUZqfCGsoSbBr1ed5zB43Al/8YXlXik4FY7gvhWknUXJUy1uca9KWB2PcqPuQhBh7m
	 7E1JHibFVa2pHgLfnhztwXZOEuF6ajU8bwGjytKZU11GVFLC+VKehgQrKEnitvw8PtYqA
	 P/gX30DHp1J6pLuVg64jixaWS+sxFWWCYF1vSkC3FVyTtUDY3+4cqy9VP/qi3nn846u5h
	 AoC9Ak4LWNrzaUNyddGdcpup2ZLj5rV1g3LhzYfkR//Pkfg/dbSUn4hysLbnw+8Y60N/n
	 fMwGGQW5vVl9PcFzepOe300DdeqU9x5Vkp8NPNiMIixnmciXyyVfj0dMG7hyIHJYJDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bR0Fdt1iDASClgyjWk1LpyG4PU/HObOGc883iGFNl68=;
	b=TVf9PVlpC2tG76pSCONupW6aeZEChwsVu6qc5yA4O/9VkfYDBaQAtXE6Y8sNYufsOZ10
	 UGe81Bwifj9GTEa4ORfUXcVC+QH5pYFxZwoDGkHiTyO3ZOvWvCAHhzSEG+iW2Ux4j3n7k
	 egWG9XsQTljYG9o1S/ICGgAgJjiPLHgG2VoeO1LaVbwN1gJm8U6jA0RVm1BqgHKot1Q+x
	 49faFpk1+1PVYTyeiWW/mv1dplNtLmXjmrD//tbYnTbaU05B/cRQDpR2x9HEXuzQzrLEN
	 OBCNgRrSD6YUHNnPnlzbE8ss5iMJBJBKxVpY2PUzDNLxnQ936OtP+GphR2pBjwCaHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zIx7QPSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECD4606A31A;
	Thu, 10 Dec 2026 13:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zIx7QPSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F81C1F00936;
	Thu, 10 Dec 2026 13:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910750;
	bh=bR0Fdt1iDASClgyjWk1LpyG4PU/HObOGc883iGFNl68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zIx7QPSJYT6SMCz41wGPT/3h5e26tNdP5YgiiYgXdGL2s8NvQP/rPFVcTb5u1Y6Be
	 lhx+oB0JX3qCWo9LtzCygFPAujDqr4X9ebCs5QVpG/6u/qRut604/P6Gs8iA7w3URJ
	 zp43GxPrKcp+Lao9JunmbPGDCmTFlnu9ltEemNA4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 224/509] pinctrl: qcom: sm6115: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:11 +0100
Message-ID: <20261210134029.310297123@linuxfoundation.org>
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

[ Upstream commit 2552eac9d68fec18e584858e7b6872721363db93 ]

The egpio function in the sm6115 driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: 0524a508b2cf ("pinctrl: qcom: sm6115: Add egpio support")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-2-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-sm6115.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-sm6115.c b/drivers/pinctrl/qcom/pinctrl-sm6115.c
index 0099c474c4422..7aae2bb15a435 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm6115.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm6115.c
@@ -689,7 +689,7 @@ static const struct pinfunction sm6115_functions[] = {
 	MSM_PIN_FUNCTION(ddr_pxi1),
 	MSM_PIN_FUNCTION(ddr_pxi2),
 	MSM_PIN_FUNCTION(ddr_pxi3),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
-- 
2.53.0



