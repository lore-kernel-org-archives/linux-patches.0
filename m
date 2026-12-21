Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869106;
	b=sj3rZW3QfupXHfuj7MItZyESUPNlfKey14qgLxrq/Xq33NWW8k06wrvFtZlQIHVw8rcd
	 1c3XnalA7k3/UEmoxMg42c1B/utQzdRzmBG3brw/A+EAg7SfKLsyV/+eCeIhj1muptqAa
	 HvSRcScMLyjPCz86MTz1LC/2tiPcV6eToxwqXZJsStE2T8DEOkQXyBMffiXtblOy4Jdag
	 MZGyOAO/thn8sGKhcHtXj/FknHDJE5MRZJPWOLtAElbfLQE9MyZVIxE1VANG0JFXQdkP1
	 TyN2mkm7Mu+nomDzNQh/vam3ElANX/k/u4VJiqG268SEv1hGhFqIMrJ1p0iSUjQCeNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z/P1G86AsLtqRH/aPFGuIdTDoS/Mut6yIHiZ37htRu0=;
	b=0J3VAWiqJ35Qu5TFtE2fuGUK1kgjAY6ZW4VPPR+vmAElxGFc8dXRxKnTr8IIa1bSNi1Y
	 sJRBwrMoEoG8dBZwe8EjnLbvgG1w18qUAmQmjzVLN8v5OFFY/xeEknEVkx4irRIGylUGP
	 3yyiwyfKZtkWz0QmP03RAD5dF5cfx7GTZsmwL7ujPtxgSqQV5lwdNl9ruIc4IK1To86ry
	 oWqofYevx2b6ARRROawqoMO3VCXoLELfF0Vc/Gt5J+V58eCe70TnRfz65s1fX+dWg2hs+
	 yBwJTmvR8Dz2lojjUFdCHKG7Y59PmrqMLxyE83Avw8GWqnjHIZZGbzrwGhnCHmRiQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DnrvYf6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3D7606A683;
	Mon, 21 Dec 2026 16:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DnrvYf6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8031F000E4;
	Mon, 21 Dec 2026 16:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869106;
	bh=Z/P1G86AsLtqRH/aPFGuIdTDoS/Mut6yIHiZ37htRu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DnrvYf6L7ChB9dmsPit8BwYcfLwsl55J64iXMUW5mIFsHJkFp5JcH6J+2b/Y6DAxv
	 O/C08dJw7Hznj6amT00DrpIcbnen6pXjuKOiT4b8MO1F7d+ra5FrE946OOnBco4bCk
	 56b+WcGEQFovFudRuF7pUTh8mUp7w6mhdd5O8Olk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhendong Liu <yzddmr6@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 262/359] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
Date: Mon, 21 Dec 2026 16:52:42 +0100
Message-ID: <20261221155112.134170915@linuxfoundation.org>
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

From: Zhendong Liu <yzddmr6@gmail.com>

[ Upstream commit 88518457ca9a2d306ecc71135b1789833b02e0aa ]

The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
but the driver does not describe it, so "bias-pull-up = <2200>" silently
falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
the QUP1 SE3 pins (gpio44/45).

The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
engines, gpio44/45 included.

With the bit described, a plain "bias-pull-up" also clears bit 13
instead of leaving it as the boot firmware set it, as on the SoCs above.

Tested on a Xiaomi Pad 8 Pro with "bias-pull-up = <2200>" on gpio0/1
(QUP2 SE0): pinconf-groups reads back "input bias pull up (2200 ohms)",
so the bit is implemented and holds its value, and the devices on that
bus and on two other buses set up the same way work. The electrical
effect of the bit was not measured.

The missing field was found with the help of an AI coding assistant.

Fixes: afe9803e3b82 ("pinctrl: qcom: Add sm8750 pinctrl driver")
Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-sm8750.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-sm8750.c b/drivers/pinctrl/qcom/pinctrl-sm8750.c
index f27e55c088d51..129a32a408d89 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm8750.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
@@ -38,6 +38,7 @@
 		.mux_bit = 2,                                         \
 		.pull_bit = 0,                                        \
 		.drv_bit = 6,                                         \
+		.i2c_pull_bit = 13,                                   \
 		.egpio_enable = 12,                                   \
 		.egpio_present = 11,                                  \
 		.oe_bit = 9,                                          \
-- 
2.53.0



