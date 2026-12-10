Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912181;
	b=v6tPtF9h8ZUx94v9q0YTFvvxKSJtdWbcIMKg40Ptay4PeaWjMY93ZK4F2AjRh70RjKHg
	 cjNUu9SxQMe2sO/nZL4Ie32utSInrs9hdTIXpG7EWL+kJUBFB8Iv4UVsJ8/wmX4lOmg1i
	 tDEQk0LO0qdzKyF9qGaMaZUBPjFRM3KVSWKrHC60kkZf7io+gyZC2ZgDpQ5/7TZ/MQH1J
	 z70GPHPQJS1Q8X/m4kiCEUbiB67/8EVC/9ocTKfIVaCx6Ynj82ISrMqz6NFdj1EXiF6YY
	 /t4trHjI0kAr8bPXJzAa2w6tntBB8mXZLQsgUdwbYSkjpumtmjW33LpuQ2TtVIzOCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5VbXykyDamz9QO9FncbNGCQnh8phGp+w4wy0886YW3c=;
	b=dtUlzAXP5pcaXaRjZ7x6YNuUXlAneuO+HhRCPhcJvZdL/LSQNF7QjANqeOPKqffx+GCs
	 Z8xsJV9Ufhu+KMd+MKS2W1g5LYq78s8dViJgOaHSsf6Fj1mpFqzGJ+lNmvcCOFqUTvNtD
	 KIlbmwlanEKn4aI+j4bIsiBpvuAxImcdZVR70Xlvt4657lJKtAR80u2xsTlkfmthYxU4t
	 BlZnyoOB1WEH1S529mKXSmnKXGDvxl1Gpdl3HbCYEnC+4p9QhbIOxQ0VLMke/X8ypdyxw
	 2HGCtGz5KWh/W4Wq/r4DrpxaUmCQ5oApG4nEJsYnLltKZvaWCUpDkOWIfBC3mPVNcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Z9XpXPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A72606A31D;
	Thu, 10 Dec 2026 14:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Z9XpXPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C821F0092B;
	Thu, 10 Dec 2026 14:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912181;
	bh=5VbXykyDamz9QO9FncbNGCQnh8phGp+w4wy0886YW3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Z9XpXPkc0GT895NxixlbjN4rMn06IZq/TxjnSmDf1w8Wfy5GfrVonTLSCPTR+XjE
	 mZIYZCgBo6Vvyvr1RzJtz8nhbXAx3UJ5rQrh9jbNUiCjUfjala5mMReL4ZLgKdPISO
	 LQyrTv/PmwX+BLx4+Nha9+95+ZrVXB7SAjKsyihg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan.carpenter@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 186/588] pinctrl: scmi: ignore PIN_CONFIG_PERSIST_STATE
Date: Thu, 10 Dec 2026 14:34:18 +0100
Message-ID: <20261210134036.903734450@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Dan Carpenter <dan.carpenter@linaro.org>

[ Upstream commit f20e81322f3a071db248f050c32713b503ae1fa4 ]

The PIN_CONFIG_PERSIST_STATE setting ensures that the pin state persists
across a sleep or controller reset.  The SCMI spec does not have an
equivalent command to this so just ignore it.

Signed-off-by: Dan Carpenter <dan.carpenter@linaro.org>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Stable-dep-of: cc2f90768e97 ("pinctrl: scmi: send the drive strength in microamperes")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index 65ca4279bc23c..a98ebf9ed10bd 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -366,7 +366,7 @@ static int pinctrl_scmi_pinconf_set(struct pinctrl_dev *pctldev,
 				    unsigned long *configs,
 				    unsigned int num_configs)
 {
-	int i, ret;
+	int i, cnt, ret;
 	struct scmi_pinctrl *pmx = pinctrl_dev_get_drvdata(pctldev);
 	enum scmi_pinctrl_conf_type config_type[SCMI_NUM_CONFIGS];
 	u32 config_value[SCMI_NUM_CONFIGS];
@@ -382,17 +382,21 @@ static int pinctrl_scmi_pinconf_set(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
+	cnt = 0;
 	for (i = 0; i < num_configs; i++) {
 		param = pinconf_to_config_param(configs[i]);
-		ret = pinctrl_scmi_map_pinconf_type_set(param, &p_config_type[i]);
+		if (param == PIN_CONFIG_PERSIST_STATE)
+			continue;
+		ret = pinctrl_scmi_map_pinconf_type_set(param, &p_config_type[cnt]);
 		if (ret) {
 			dev_err(pmx->dev, "Error map pinconf_type %d\n", ret);
 			goto free_config;
 		}
-		p_config_value[i] = pinconf_to_config_argument(configs[i]);
+		p_config_value[cnt] = pinconf_to_config_argument(configs[i]);
+		cnt++;
 	}
 
-	ret = pinctrl_ops->settings_conf(pmx->ph, pin, PIN_TYPE, num_configs,
+	ret = pinctrl_ops->settings_conf(pmx->ph, pin, PIN_TYPE, cnt,
 					 p_config_type,  p_config_value);
 	if (ret)
 		dev_err(pmx->dev, "Error parsing config %d\n", ret);
-- 
2.53.0



