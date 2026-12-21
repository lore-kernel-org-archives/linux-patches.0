Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869975;
	b=veuKldt1zt8tjmbzn3UE16Bh494hCe3KYQiphrL5Jk1uMrOEC5J+X45xZLkGmCtj1AUs
	 4rk366vwLImSl2cnVoV04631UbJ9WpyOKCBUl65mfdtSFhmtRpG7wbk7SMsuWd3yomekF
	 ZE58e6YEcy2XE8vyXwxc43MWIrzhoj1av3sFNDTZEjNx0XcRXs4gYBbsz/BluunBUGxd7
	 VlTaIdAh28jYSz4iheXySbweEE6rVyeAkGHCMhg1TWiW59PIwfJjbREAV9WAUsElRky+X
	 GSw6HRFbJCh0RpSl82bb/4phbkBYe1uausLH4TpRTiDwAyQggg2hkTD56cemX+xUpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wkIB6KEbMljvVgHimx6a/BzgtblDL0yuRr+NdPDPW1U=;
	b=nKMv0u0SvkwL2xC6l9kqkE857RCXYLTbdAp7QMLEue/AqXLA4THJ8CimEU23/ELyg/XC
	 K5HjV/Kj20VcI3p2eAdzGAYc7MXsSCOMGbcuBfB73rBwQWK0IJONurSF5JeXzN7vprhZc
	 xTg1ie2jJRej2/L5g3cKMV3p+Vy3tASOWkvY77qu8y0Wo9BRIz8MSRN0ikv2cfpLCDQfD
	 xRdeCpYP6n9fLK8OsRfZJ9x0xsprwqViRlmxRKMK98nuxyAqQos9FVsIMdE9oHzLOYDv1
	 x8QPpRLAf0GkUT/JyD+qm3WpSFEN0Nxo66vAqYFu5GQuYg2JRn+BRB8hkVd1yqeeRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e4o54BJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0029B606A31A;
	Mon, 21 Dec 2026 16:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e4o54BJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61EE11F000D9;
	Mon, 21 Dec 2026 16:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869974;
	bh=wkIB6KEbMljvVgHimx6a/BzgtblDL0yuRr+NdPDPW1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e4o54BJZ8zYrg9kHVmOzZPiaLjpwRsj38+JmM3ePXuvYDkdmZvHPM8uNQjLrNHYG0
	 KV70lhtBFgbwBBz+5JEMlYZKMgq2jkzenyo3mKtL3YhbHKPR3U2sZudYf8+4c0xMSX
	 y0L+qDGrTwmeNRMplLQ0IDQ7EM4++0EyjTchzd+A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhendong Liu <yzddmr6@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 224/336] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
Date: Mon, 21 Dec 2026 16:52:45 +0100
Message-ID: <20261221155108.583078141@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 6f92f176edd45..131c5cf2c76db 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm8750.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
@@ -39,6 +39,7 @@
 		.mux_bit = 2,                                         \
 		.pull_bit = 0,                                        \
 		.drv_bit = 6,                                         \
+		.i2c_pull_bit = 13,                                   \
 		.egpio_enable = 12,                                   \
 		.egpio_present = 11,                                  \
 		.oe_bit = 9,                                          \
-- 
2.53.0



