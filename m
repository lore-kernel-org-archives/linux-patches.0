Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443361;
	b=lNdTSzzmnfC+akdyvLKA92duE4XBOR8r0r3Tr+tQL7sgZQjJ5GSyZMc4Ds5CLsbNkxbU
	 vpHCCPMT+cf8w49Q6YN3eMyjJDfzqgLfSh+YRFv09NLG1dHmVfANfJl40YHMJr8ef0b5u
	 iHoMkC0yj6y8uYBsfaGJRQhBs94CD3icgj1pTl/1VZog+4Xec7H7oZAo89fNkRlrGFnsx
	 1zQK9CnI0Spt4UpK26CJVYiZH9haTZltJhOj8sWjnxIkxyfm2rdIqpmZ8M9DkDDZVkIxq
	 5uU/aEhcrv/Px7MX+phpzlmSU6JXOsHU96H5azsPDnURESUPBKGRUcO6H+a/x4piYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CcPNkYHlSss5PVm6f/Ntfk+cwpPPszg1jFINcMRf5cM=;
	b=bWme32g64sezVr/SHgdLCzsdawXg65Gk9xuX0Hx5AwE1S+8gLQt7OPZ5Z5qydOpcWo9H
	 HJ3K4i9NLPJA1xidmliY0foV/gIkiF7skIldA7ld6UBiqeEiedtPrL/gLs9SAtQ70zMjM
	 F62UV+KsgQw9eugCyFvAdFRQxobFGmLWety8DQglTWTq9jDxLWuHn7QNUS3pIAdsuvWK+
	 +UvHdqicx9eJzt3L/9fwp33r2rw30lq0jXNKNiP1F5wxQ67/0rboyc2G6CJxBZas29XlS
	 7meT8Q++uvecdnRU94wsFS4W21fN71NPIPTNw8aXYoI2Ah3KZziDOYThL2fCpQQsQCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+xxkTO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18254606A31D;
	Wed, 16 Dec 2026 17:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+xxkTO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0A21F01562;
	Wed, 16 Dec 2026 17:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443360;
	bh=CcPNkYHlSss5PVm6f/Ntfk+cwpPPszg1jFINcMRf5cM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z+xxkTO9WLl0jaCwDWHYEhmzF/97X7lAzkayZUzIunzYPyXHExRDk78qOZTF41aJg
	 GWGCspQmaokwHLgo5uOvZLpU84QXw63sxkA8vkhzTIZkj/GvoC579IhzCymV2F9E3S
	 LyknK85dhTW5Gjwn7fmqGPN5aMsXxYrqsFH0huE0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 357/631] pinctrl: qcom: fix incorrect pull-up reporting
Date: Wed, 16 Dec 2026 15:48:53 +0100
Message-ID: <20261216145303.574161950@linuxfoundation.org>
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

commit 590058e6f640a79ea0ad114cd4213a4e4df27d07 upstream.

In msm_config_group_get(), querying the PIN_CONFIG_BIAS_PULL_UP parameter
on non-I2C pins incorrectly reports a strong I2C pull-up bias when the
hardware is configured as PULL_UP or PULL_DOWN. For non-i2c pins,
g->i2c_pull_bit is 0 and the condition is always true because BIT(0) is
1.

Check if the pull bit is non-zero before comparing it against arg and
match exactly what's written in msm_config_group_set().

Cc: stable@vger.kernel.org
Fixes: 099f37a539e6 ("pinctrl: qcom: Add support for i2c specific pull feature")
Closes: https://sashiko.dev/#/bug/linux-42fe82f8-2ab3-4bdf-9d87-6f46c976e49a
Link: https://patch.msgid.link/20261113-qcom-pinctrl-msm-i2c-pull-up-v1-1-0eaf5c154441@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/qcom/pinctrl-msm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -388,7 +388,7 @@ static int msm_config_group_get(struct p
 	case PIN_CONFIG_BIAS_PULL_UP:
 		if (pctrl->soc->pull_no_keeper)
 			arg = arg == MSM_PULL_UP_NO_KEEPER;
-		else if (arg & BIT(g->i2c_pull_bit))
+		else if (g->i2c_pull_bit && arg == ((BIT(g->i2c_pull_bit) >> bit) | MSM_PULL_UP))
 			arg = MSM_I2C_STRONG_PULL_UP;
 		else
 			arg = arg == MSM_PULL_UP;


