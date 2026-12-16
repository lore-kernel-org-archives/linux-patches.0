Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445027;
	b=PCvyxSIguB/rsxvslT4UgsENcdP27hPR9L3ayiIdEF3gICT1GMYc2xVshJhCiYuCnk3J
	 wc9fklDi9Jyh3avtS5EJqT0vUo9QSMgmEiR4dRADkmWPUQXYLq4cPI/eKaZy+TbXwJYC/
	 aKiLwCS+dlrYevn16a2Xfsvx7H8jSlis/LxER7htMj1GwSP3y/+jnheRsYEcIKOCOxpOr
	 pXxIKWtOTwdAZR8lUg3l5vIfiVQQ190QtY5DPmWRYjDFyeMvuxiQYwTt/oF8m8PUUwZW3
	 vy9RM4+tqf05V79PmBg7buIf0hknLskPZbCtcvH0VSOwG7P6LRPeTBf+o1AyE/aju0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jpI+MNMRsCaJ8aFd1iAPDk5Qwa4Xl7M0SbTq9wTsqbU=;
	b=ZsUG1DX6hxgonj2pETBVl0iRo7KQ6KtGXqfPDHyii6NqPVEUW2HD3ay971EZFTHasiBe
	 IVBKLgqYpXwpa6VVczgD8v2hfwnKWTlHdmaFq5M982OVNFI53Ai5angB8+UVe/oGrJqTn
	 VY9b8nWczKrvm/enmnkqtnS74ZTZla/77qXNom1O+CKdEYRToJ6oppjeuy3faI4iqRVQn
	 woFkDxkQlhNx5q3hw2H6AHOSx89oizP54XfonmhHsw3TTgqzLZ3nkku8dwDgzULrgVS41
	 MRuOceYlXb8yNmCnZuLfiGyN//cE0WDnVVMdola0LuNplEQqikmmaeeVXPB9k1TUaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WW/tZcHU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E19F606A33D;
	Wed, 16 Dec 2026 18:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WW/tZcHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E453B1F0156A;
	Wed, 16 Dec 2026 18:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445027;
	bh=jpI+MNMRsCaJ8aFd1iAPDk5Qwa4Xl7M0SbTq9wTsqbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WW/tZcHUtl7/UwZBScyBhdlR1N9ua8X2jchwbQZ7Y90ftX7tzBoZWLpUsHFS4xI55
	 1ZkR1Rv7Gk1FcDFIYcmQp+JMcvOFL8svmbs5oHZxcc1LS8ssiE6vsmUs6BNun+6QCN
	 JYix3FY88j6olucBX1GunyMtTSbAazRL0vDsCbu8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.1 316/540] pinctrl: qcom: spmi-gpio: dont cache new config until we know its applied
Date: Wed, 16 Dec 2026 15:49:33 +0100
Message-ID: <20261216145254.986474446@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -475,12 +475,14 @@ static int pmic_gpio_config_set(struct p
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
@@ -646,8 +648,11 @@ static int pmic_gpio_config_set(struct p
 	val = pad->is_enabled << PMIC_GPIO_REG_MASTER_EN_SHIFT;
 
 	ret = pmic_gpio_write(state, pad, PMIC_GPIO_REG_EN_CTL, val);
+	if (ret < 0)
+		return ret;
 
-	return ret;
+	*old = cpy;
+	return 0;
 }
 
 static void pmic_gpio_config_dbg_show(struct pinctrl_dev *pctldev,


