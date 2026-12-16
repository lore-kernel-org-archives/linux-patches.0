Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443358;
	b=N/3XSqAGrmvdIXFNE3t3MVuUSLuDaLRk1Uzv10xDZou60AlhGmGo+TlSr/raiVhwEcHI
	 +0rWGvaIZL9d0JoX5BhU/Y2gCtxHqGAW6W+rTMDK0HpWy8lWkvJDQ+2nkNr2iiEyUm78m
	 RRuTLppoX7cC10t6rZfPfuwa2tNVd/JIA5DkKrjj/WLxuHE1iQLZMUc1tkw+rPDrB6fra
	 8eN/uFRJNriw4EyE8iPaoLhXnMTfxq9yOGKSG1Yf8SpRg1gIIULP8kAkxOkJ9bOhSFQCu
	 q47w10YVwVo2RoZ8rK/0sic6/H5fUL65WRaasCko8YMkR7qqdDDn0KeUZzHl+Emy4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okLAAzAOf/PDb2kRIxkPIKhMgX4TmRxIZOYcdX5sRTw=;
	b=GNqAf5pA8fsluly2f53npRRCOoIAEeseAv6RXj353Xuxf1NabylBM21nLFwdX4pBj/F8
	 LR/eTsy6Q5SA2xViaALzvEqFAMqSKAcerSRJ79gHTn6uGoTmwgzl1G/MW9qopTzX/OXr/
	 5W6yH+F+yYu0Z5qiwikt+stsNpk/W3Q/cmH/RNWeC8pk1cZnZR1M5mEGLJjBqXMV5b1YM
	 zwMZNKNh1HOW8XFxhBOg8dk7vcomjs3fw4MZKnrPjYBWk5lIxHph+LJqN3XrlChzYi8m8
	 Hyq3Rm5IfycLn0lsWZAnYXem5Fq10mAAqlnluju9Q1D2DcglSDE1hu4oC1XZtLW9Pfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="REx2a/yM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A15606A322;
	Wed, 16 Dec 2026 17:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=REx2a/yM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44901F00936;
	Wed, 16 Dec 2026 17:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443358;
	bh=okLAAzAOf/PDb2kRIxkPIKhMgX4TmRxIZOYcdX5sRTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=REx2a/yMttrjKb9uPu6Ka3Zf+pg2X72wZwXNFUTKqgMxJNCtSN0hNJ6rpMy7ciTOp
	 saCL+ZQ4hMlhz4s6uE0s0TcYwY5Ycp09HMsN7tPTIm6dVDGSjRzDw6ljWRUy0XN1ew
	 QUb/Uk9vBrh6DoB2tuIGY2DyPyOnxDwaJU0VRJBA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 356/631] pinctrl: qcom: spmi-gpio: dont cache new config until we know its applied
Date: Wed, 16 Dec 2026 15:48:52 +0100
Message-ID: <20261216145303.549446594@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


