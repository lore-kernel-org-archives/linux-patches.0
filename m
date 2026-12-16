Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435160;
	b=QUuXd7CMWY6dMy9XqGARFhL9XC2O+3ZzXCyszs/ZVAg4wKhMZdfkkyT6vUVfSMKvseWQ
	 ym82vM4qE3o1LWIFzLwITvUHQ39kmEI9WCNk/sJbJBe1hvsltb/GRsf2Bb6lnSI7YtE3d
	 Hn+mA+uKu0JxZMHI4s6RIl5ALKxyP8ep+xw9Oc1rDPolEr5OtMuQk8cP8ioR3MTDQd14C
	 9lwjgdq6R4Ert///1PaSb0Z5DhmJweTnKDpdLhYoSgh9aGfiO9qhTK0FUBQCggWoopGZf
	 kh+sLluwUjokgFTKJY4ZbJJsFLcDA6XAjPDt9OwxFpE1GbtQMe+2VZHF5F9pIMFptyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RF7DSkc+2QO6IG7nL+UVsTkbJHYxkgcvn0YCLPauvO4=;
	b=N/17c+OZcxckGqn0Jb3creyHoJTSytilKZUxP22SMjJxjHkV7nR3PqeRnMZkaonTWT0x
	 XuNLlJFt7hPgf5trKjtpNV+ulPvabaLcH2O7n0OnOsLqUbpjJ+e8+5UYRLWMUU2N55ARe
	 e2LnKEkVJwUtO/KKZzx/h/7bHclHHf8NBFLaQksetT2lCb8b3N17DtqrzDnWNYRPuR51+
	 HfEyOB/fvfRrexAKec+4l4WHygZTi/Fe4OlbOUajj5uGtqjNU+Ayn93D4sB1so/6xexI1
	 qhG/Av+QSdYcaDAJRy5LWNjSLiwtXnDCJPBd6OGh6Lj50DNJEjwfa1w4LEV8aOIztcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eKkNG0w7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1A1606A320;
	Wed, 16 Dec 2026 15:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eKkNG0w7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E61F1F01562;
	Wed, 16 Dec 2026 15:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435160;
	bh=RF7DSkc+2QO6IG7nL+UVsTkbJHYxkgcvn0YCLPauvO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eKkNG0w7fzsJzpbsv/KrjA4SnOhvn+WwXiG6wKuFxQL4Z6YtbHpmlL3yX9uNsBXRJ
	 6nZ+j1QqYjZKFoXoayGgWVw3S4ojqkmH0OHFmHSvsJ58Xi1D73h+F7LBJx5vTncyhS
	 BJVCnfn72dQuKH8kQmFckwNAW3bSYXaHCny1QGQw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0601/1124] pinctrl: qcom: spmi-gpio: dont cache new config until we know its applied
Date: Wed, 16 Dec 2026 15:45:42 +0100
Message-ID: <20261216145357.667768838@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -480,12 +480,14 @@ static int pmic_gpio_config_set(struct p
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
@@ -651,8 +653,11 @@ static int pmic_gpio_config_set(struct p
 	val = pad->is_enabled << PMIC_GPIO_REG_MASTER_EN_SHIFT;
 
 	ret = pmic_gpio_write(state, pad, PMIC_GPIO_REG_EN_CTL, val);
+	if (ret < 0)
+		return ret;
 
-	return ret;
+	*old = cpy;
+	return 0;
 }
 
 static void pmic_gpio_config_dbg_show(struct pinctrl_dev *pctldev,


