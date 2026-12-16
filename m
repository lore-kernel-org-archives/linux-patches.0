Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435173;
	b=V4IpVekTA3W5plAiBcIUbv8CuuyRCMZbQiZyIMfHQ4o3iShdimo1xEA+AqYXkju2L7Vd
	 V3gpzpOWl4vtPzGT6meeNO65MEE+6h2cWA4XypRRsfCSxOVxLVevh9ILYtS7mfJE/KZFf
	 x3tXhBWj4b+bJi2cHuzhqRSiUm9KvzNbBUV5QKJlBofyH94rG4i3iIWF3TtiOryJnkDqM
	 uaIE8eQCNIznpe6mSf8KWXNEiYkTWy+QetSYuahy3/QEqlM27mIxtryQVAmy+dd3sB5nv
	 AtVgLBx7tkTkAABnqXG0uZoZPN68rYfQtlF5tOhcP+iPsGkHWOG/470acFceid0Ztyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wZqMyHoC3Q2fbShQVOy4ocfIX4nGh9UccIYTTrhSQwU=;
	b=0f0PWdPKsLvwohwJLEmZ3CBnwzDykHVqn1+cEUovY0n96CuB0hbxTR/XGhRPTVRwJu6j
	 7NpdBqmK+76NnuF2zxifVPmHZXbRiFva4UutzipxhiKA927v19bBJsOMf9/QsWp+eRy03
	 HTIFPdmK3vIWL2sQPfDjCwW38CRCC5nzEhCd9s3/R/ZMgvzE2B12Vzjk9GUbci9uezByF
	 ynhYUNCjUlSBWlRiWYwrIoPJ64j6t8MtMCyLLnYoxT4iYP/bfpHrQCCqLKgCjLH5mSxbN
	 164djnaWbASgLIrV+qP1/8ZStgc+YQXqkqFb/Cv/sDbaEy+4uEaYqhJIiJuON7l8ccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oIwLklGF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60309606A31D;
	Wed, 16 Dec 2026 15:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oIwLklGF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BAF11F01562;
	Wed, 16 Dec 2026 15:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435172;
	bh=wZqMyHoC3Q2fbShQVOy4ocfIX4nGh9UccIYTTrhSQwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIwLklGFLOf2mS/u7Pz+8Gof8AVLdFkS/BhnBqFVTIsQt+tzzKX9GuB+0usUxmc5x
	 fZWxB0BufzfPVBFu+uK7Ny4i1xmRYZGdgyABjov0sey/hlyjdvL4QWZ4fILsgRhB1v
	 Rz5ePpx8tLG65opDGej6Krs8O6zl9jzsdVmtphxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0604/1124] pinctrl: qcom: fix incorrect pull-up reporting
Date: Wed, 16 Dec 2026 15:45:45 +0100
Message-ID: <20261216145357.741066054@linuxfoundation.org>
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
@@ -384,7 +384,7 @@ static int msm_config_group_get(struct p
 	case PIN_CONFIG_BIAS_PULL_UP:
 		if (pctrl->soc->pull_no_keeper)
 			arg = arg == MSM_PULL_UP_NO_KEEPER;
-		else if (arg & BIT(g->i2c_pull_bit))
+		else if (g->i2c_pull_bit && arg == ((BIT(g->i2c_pull_bit) >> bit) | MSM_PULL_UP))
 			arg = MSM_I2C_STRONG_PULL_UP;
 		else
 			arg = arg == MSM_PULL_UP;


