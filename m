Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438907;
	b=5LYYjjiJSMrfmnWJDKjwPUPGW7W4VPtvFOJ1nCW5J6OU9ql+v/OwJ4ie5tKgMB2ovwbi
	 D0qDeniYi6oVASzZLMI1Jf0Mm0eXFKV4M7TFAAhCQ2juyXP46pNPTT572JhKtxmxi/AwA
	 d8FtOH/hImIii98HykngU3LBMHtxK8NIZnbf+Ujn8NrPMG3hBDs1jOMg9KCvc3ux+VvMy
	 9G45KrMnAJ+GQ6c/pHKrZhmhNSdPsccHKDlONzohkyYRDpz5/TRcXC8fkoJH7h9rf+Ucg
	 JHh0gOPJXgojhOcWrm5+ME8WZgZhx4hlfxl53VlzNYgJmROa8kSeoM4AghTQS+3RRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dKnT+lr0oH5HJI00yjuZ/FY3QSDLU6mVEXZByAq1ezA=;
	b=FJobNptNx9yG4YN1KzqF0f3lVMYA0K9EQtG5PWtc7N80uNEz+tmACQk7bqvpvRPC6GnA
	 pGdHhvdZbh2vs35A9i7iHsDzekzZgU3jxckLNhh4sj29RrsAArjKmdz6oZ7bBaGYegTH1
	 lALS3pev1RntoV64JNYnMj6S+4ILZErQMvQMAMy20aBWu48TVeMAGxm5GdydkUEWgMz/b
	 ky0V7TuFScq0xqQwdtef6Ezz3hAzG/aCxbNJwn+OdYWemvuU4T0wEHx6oeyUu8Yx243Y6
	 Znmyk02zyscDQAkZVvSHMG0rbzKebdhaFvr13u7wBr8hXpsETbsSaE/GMiPHS3nyzpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1G97i66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E535606A31D;
	Wed, 16 Dec 2026 16:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1G97i66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90FB71F01565;
	Wed, 16 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438907;
	bh=dKnT+lr0oH5HJI00yjuZ/FY3QSDLU6mVEXZByAq1ezA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1G97i66fuKvJpGPlZyWkzCu3kjiAY8NQ8tLYeqr1wCvbiIoFhE3SnH41c5Dh6rSN
	 OLT7QuHWZzEP/bskosbkJ08Z+XGrjdnVXAvkqIlki6osN2sq1ub/f/fZajUB5Orn/g
	 D8AVoQgcJSyCNBP3Ro2wMTqzD9VRapRzRcncfF/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 508/986] pinctrl: qcom: spmi-gpio: dont cache new config until we know its applied
Date: Wed, 16 Dec 2026 15:46:07 +0100
Message-ID: <20261216145341.177505383@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -478,12 +478,14 @@ static int pmic_gpio_config_set(struct p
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
@@ -649,8 +651,11 @@ static int pmic_gpio_config_set(struct p
 	val = pad->is_enabled << PMIC_GPIO_REG_MASTER_EN_SHIFT;
 
 	ret = pmic_gpio_write(state, pad, PMIC_GPIO_REG_EN_CTL, val);
+	if (ret < 0)
+		return ret;
 
-	return ret;
+	*old = cpy;
+	return 0;
 }
 
 static void pmic_gpio_config_dbg_show(struct pinctrl_dev *pctldev,


