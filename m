Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910753;
	b=zaouXAQ4DTeGd3IJ7NTDFgt72cA2DlYZKdF5qlIXyMs9lBTd+EuaDiU5G82JUYwO6jrw
	 u8632YF7GEOT104fPA3CsSJ885a9kbFRSoxQwZedzlulJ45GohCHDZ5DgsAXVoPRVllS8
	 CdRptsip8sDwuoafgzv66+4YsDNjHMZBNdDP9nGWXpKy/q9KzqsJOvolHV0NSHgTq8EkX
	 sX8CXdc6QDlrgIaowV6OXy6D1F/JT0pPnOGar+0OZ9EgCWgn7dHrJ3ogMOuu6CJkpp40Q
	 RQ4cFfQA3IhPfe3WGpA66SzNQGWux/bKSSFTkYLuSl2nsogOCiJCUrOy8522pJt5oZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8V8A3Ep/PjqXS2/sZQuSBOTX3bCCVeEM/EbzH/RdSWo=;
	b=TgaPfi7khKbTUQLSBdmVhdp+Bkk51NIKnllWX7B5k8Tg0mhFO9I2gHJI5M5HdodudZsn
	 K9QB2ElBOMChSIT0T6W4MLCyE945dcfFTCbfnETBqr2XfujVJh2+80HO558urnNf3xVoK
	 OeOoQMqwml3jIFMSfkstHmEzNvtu8Qn5Iqv1jVbG81tcsq2eFwiY8tAaPvTXb7Hg2o9Tg
	 PeVCCqCIjJ+itUct9VQwXtLaSma/ymAG+8p6OzZATdAkaENiKRTXWvhkf/Ir3ZAd0QeQn
	 Bcza/0T7LAkT4pxJ+T4Hdht0er9C/YITm77BsYQQ6VbEAddV+cP35I2mYM04SWiMBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QQUOE0qe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA31F606A31A;
	Thu, 10 Dec 2026 13:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QQUOE0qe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035761F00936;
	Thu, 10 Dec 2026 13:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910753;
	bh=8V8A3Ep/PjqXS2/sZQuSBOTX3bCCVeEM/EbzH/RdSWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QQUOE0qeGYa27mCb0FyoZBzFbnScOHJAPXTQvibpLjklqHVc6bA/liLndZ9LXHGRL
	 /mDiD5e5ggJnsFDxTGgIu56b4eba3dC0+XKkN2oeQvEm8aF+2ng3dChCaIGF9Yr4P7
	 nMqcMdEojHkotLOACuNccNowb+yFztesw14wKHgE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 225/509] pinctrl: qcom: milos: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:12 +0100
Message-ID: <20261210134029.336294509@linuxfoundation.org>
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

[ Upstream commit 44788a3a359a0948405641dd7051a77457f99ef8 ]

Commit 480dc1952404 ("pinctrl: qcom: mark the `gpio` and `egpio` pins
function as non-strict functions") converted the gpio function in the
milos driver but missed egpio. With strict pinmux, a pin muxed to egpio
cannot then be requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() for egpio as well.

Fixes: 480dc1952404 ("pinctrl: qcom: mark the `gpio` and `egpio` pins function as non-strict functions")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-3-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-milos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-milos.c b/drivers/pinctrl/qcom/pinctrl-milos.c
index f5079a0ce0a3e..5dbd543e6057b 100644
--- a/drivers/pinctrl/qcom/pinctrl-milos.c
+++ b/drivers/pinctrl/qcom/pinctrl-milos.c
@@ -993,7 +993,7 @@ static const struct pinfunction milos_functions[] = {
 	MSM_PIN_FUNCTION(ddr_pxi0),
 	MSM_PIN_FUNCTION(ddr_pxi1),
 	MSM_PIN_FUNCTION(dp0_hot),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
-- 
2.53.0



