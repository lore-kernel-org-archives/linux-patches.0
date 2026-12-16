Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441502;
	b=Fb5HXQrk4da3nR5Uf6Fp+uoBnQTkdLlnxGAWHX22wiRpgyfEBghfo9RZ/wcv/nM0ap1Y
	 /h+8nunN0hJig/tI14VL+F5bmJtWlaOwItU647Gho0t6JdbUAZsC3IJucDlEDDYuhg/Ae
	 ZufEnc3FulC6R7b79AVGTSG27p1tv/5J8G+bRFd6c30nEAaU1xMx/wxBk5wcY/B+mRxq0
	 OKnWEhunZYgCofICNK7ymD9pvNNiZkDt8biodvAkoiv0+EmJ1paGHN8LaY6vK6E3ULlNt
	 cN6/wwj0xYlm07+JH1g2a6tT6vFacpGnatMmlqnDFGn8H5iBRgzTKsTXDFHIrC2mqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X3VT2JtmBRwLVPwAdUZMl91YKGV3CJFRXr/vznAhdTA=;
	b=19hbiVzpifRqxkIf7kn3I4nh6OWn2uHU/9ZaIu7oS5buyBnns0PF0Q/pNhpqB/vjSHVE
	 +de0ZBlGJHxXE5fH+HvBwT8qpLsVRJDTKymPh4SKNZzkPwj5OzahCgvdqm8EJapkLpYgC
	 9/rpV2BSQp1277gFBXTaNZmKKX/vNIHZOM/w4ynvHB5DXGDmkZrkiHPm+Oi0mIfMvQSwo
	 qqm7ILA/+8QEKmxy83jY31i3ZuguH2be1XFnm56EQVIUZZtT/3djM3jAx67pf/pl9W547
	 d3xEdXKOq7x1NoM+yveS4tY8VcbECzi9uOMPQXlawoDx1R07kh1iDBvEBuWzchOSBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="kZWAn8/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D43606A31D;
	Wed, 16 Dec 2026 17:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kZWAn8/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3CF1F00936;
	Wed, 16 Dec 2026 17:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441502;
	bh=X3VT2JtmBRwLVPwAdUZMl91YKGV3CJFRXr/vznAhdTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kZWAn8/+xs5DUfSXcmM65SG8OjlnZH2BpHz2wgm0p3i5LTZ2lxoinshpEvw19t1gi
	 2RVYgDLPnNmkqPKfb6R22U9cs0qljPjb6TOP/psjN3JAgqdAXEcqvtce0SbJwHJLqS
	 PttRtE7Ypokt5DWEH3fdZouMKtICzsDKtaL4+Qxk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 447/747] pinctrl: qcom: spmi-gpio: dont cache new config until we know its applied
Date: Wed, 16 Dec 2026 15:48:37 +0100
Message-ID: <20261216145318.176436549@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit 21d7ff7d6531b3420727539f04470ddae499592b upstream.

pmic_gpio_config_set() modifies the in-memory settings cache before
performing any register writes. If any of the calls to pmic_gpio_write()
fails, the modifications are never reverted and the real state diverges
from what linux stores in memory.

Work on a local copy of the relevant pad and only modify the cache after
all writes succeeded.

Cc: stable@vger.kernel.org
Fixes: eadff3024472 ("pinctrl: Qualcomm SPMI PMIC GPIO pin controller driver")
Closes: https://sashiko.dev/#/bug/linux-49f0403d-732b-497d-980c-109c36c92597
Link: https://patch.msgid.link/20261110-qcom-spmi-gpio-cache-sync-v1-1-190440d0ef3e@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
@@ -477,12 +477,14 @@ static int pmic_gpio_config_set(struct p
 				unsigned long *configs, unsigned nconfs)
 {
 	struct pmic_gpio_state *state = pinctrl_dev_get_drvdata(pctldev);
-	struct pmic_gpio_pad *pad;
+	struct pmic_gpio_pad *old, *pad, cpy;
 	unsigned param, arg;
 	unsigned int val;
 	int i, ret;
 
-	pad = pctldev->desc->pins[pin].drv_data;
+	old = pctldev->desc->pins[pin].drv_data;
+	cpy = *old;
+	pad = &cpy;
 
 	pad->is_enabled = true;
 	for (i = 0; i < nconfs; i++) {
@@ -648,8 +650,11 @@ static int pmic_gpio_config_set(struct p
 	val = pad->is_enabled << PMIC_GPIO_REG_MASTER_EN_SHIFT;
 
 	ret = pmic_gpio_write(state, pad, PMIC_GPIO_REG_EN_CTL, val);
+	if (ret < 0)
+		return ret;
 
-	return ret;
+	*old = cpy;
+	return 0;
 }
 
 static void pmic_gpio_config_dbg_show(struct pinctrl_dev *pctldev,


