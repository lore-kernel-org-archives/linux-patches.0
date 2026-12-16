Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441505;
	b=G1iZr4jFvKudLgBsW831EU/H7x5TgvQn5jxdm3sLXpkH43zAB5RGBQ0oM4FCuFlt0nCK
	 ypgCZtcTWDMhEUW/8EBnHgy5QA79TCs8NmSWmePsF5P60dNS/y0TgUvcDf6I7ZCHb9k50
	 SQpmnBl6kNOUPFf6g1RYH/5m2sQXUkCnczCW06Dujv16Xv+xi889CBPjP42jZOsltP0fJ
	 GU7AVcTouSyeVTnDc078cioqjcObVZxBjj6Xx4E0Ql6j1xVtTfQQegL+qP8rb84sn/SXt
	 KapRFu93ZwV4opjt2bdmGUpb6BhMbRRkBWxi3oZYj8XfRyf+wu0LCpBcv/bd/S+8GqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kGiz3tbmbloxiL2X167lZG5iferXeIS2cLZZ4oXB13U=;
	b=AqQ88rlEFoosucLOW4EOlmmvU1c+QINg1B+0IqJ5rs0ofMS5wBxkMCc5aSEWjJ8/Tqe0
	 b10JsU9jZHSxEgqRkjcbDdYUTsbOkz3SkKfQ0nq0pv+mD86ndPy8A0rgGUl2T25RPBZMw
	 GkG/rMwnShVfUWTsH3ugxUP/e5i6DbZMi9TYeZrCMsCVPcIzyPObf0AgAXbo4P0KJGp2g
	 CM57wBHdzBUXWqCBdO1NA1/lmMwWX4pW2qp7uAGIVMk9jJKVpKGhd9CeXi/5LXIQS4+BV
	 zp9BeaOoSMCX4wLfi/afdXwA7oxSN+TSR7kIlEuyq5H8Sm+ZMX8P0SiX06NNSYM0mvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZZ6+Qx+u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179AD606A31D;
	Wed, 16 Dec 2026 17:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZZ6+Qx+u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0841F01562;
	Wed, 16 Dec 2026 17:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441504;
	bh=kGiz3tbmbloxiL2X167lZG5iferXeIS2cLZZ4oXB13U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZZ6+Qx+ucRkjik5Wvlm2Bx8LCoMFyGi/5T0QFGR5JFowsYp3IYSfE8qoJRBvT7NfT
	 8oBjj/aDiz8PeItoS1WBJu2wYkuYDOf2dLJtbW2PHer8IvF/kS/q3v6xa0/bFzNYIr
	 TU86HDx5AoNb7IASE+T3RCtO7ccIVn/Ns7A/0+Zo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 448/747] pinctrl: qcom: fix incorrect pull-up reporting
Date: Wed, 16 Dec 2026 15:48:38 +0100
Message-ID: <20261216145318.204452619@linuxfoundation.org>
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
@@ -392,7 +392,7 @@ static int msm_config_group_get(struct p
 	case PIN_CONFIG_BIAS_PULL_UP:
 		if (pctrl->soc->pull_no_keeper)
 			arg = arg == MSM_PULL_UP_NO_KEEPER;
-		else if (arg & BIT(g->i2c_pull_bit))
+		else if (g->i2c_pull_bit && arg == ((BIT(g->i2c_pull_bit) >> bit) | MSM_PULL_UP))
 			arg = MSM_I2C_STRONG_PULL_UP;
 		else
 			arg = arg == MSM_PULL_UP;


