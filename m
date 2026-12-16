Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439048;
	b=RrKeUo7CXIfbwGXlT8wn/cB0q1iDFm2bUU5R1g5FbnoP829+9C6RKjBTK+Wrc/V43AH8
	 WGL6BvtZAs4t2Ojg3GSB0NPi9VMNUCuRU+dBqQPNZYtUG10QY7eD/d5IoagGuy6t3/ncp
	 OPTptdQMJJ95Qjaaedquuf0s18OWWTgcIZSjAWrtzlGPQSjjROhZ2RjiYg/sjRwvNOzun
	 tROPXHgN1RfPuJi2udsyX7/ZdEkKK1h8E6Eo+0Flyca+9C15/iaPRBL0vmbxafvqJL92x
	 XqKfliiPfaqJPoG0vTAu0EQ0uBb8K5vtJt5W+hKzCpOmeUojNbp5tFaTLLbzqEjLkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YTN8N8UaNahXyS8ulUMQJQ3JCT9ksrnhTjteN+CQO78=;
	b=MW7PVBEbS47zgufC74fBEzn8djrEjhNDsC5WW8ezsdY+Xa4yMjJaj1yFM8UhP6KRqgZO
	 lSXrV4jOl2O852rqQiF961w8KTtJ+YnIm+O5TS3rS8fgkv0s10yGthCaQBEWgl047m4Vl
	 I6Ny5DBZLolE/0/wJg4Xi451oTZFyNI0rTYJP5fSifujBDkvqwQaZEiyGruzZRA4Gjxs6
	 svmAcRiubw61W6ShrFq7QFrqpbJas+9g1M7wLV5/s9+Q6nZEzh4iRuKVAVRxNdfr/4l78
	 vUh/7Vm8lPIHJbpTtAvAAuOd2tt2HwXIrqiYq0/Nak2IlRO0ClQeLn9qdF0Nyc1cDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQ4+8h+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F17606A31D;
	Wed, 16 Dec 2026 16:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQ4+8h+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995541F01565;
	Wed, 16 Dec 2026 16:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439048;
	bh=YTN8N8UaNahXyS8ulUMQJQ3JCT9ksrnhTjteN+CQO78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RQ4+8h+aLDSV4/0TdbXq2YiFMYWi2ujbLk6uXV1RFgmTlYf5SMRkulAjrmT6ypxcl
	 tRimDK0SsMKay7YDt8zp1z0YuB+3g45Z/ZbkY3FVvJnZC8p5DqzVykckdzLwCPwuKf
	 ztOo72LOlhqEm9TbUcADl6Ae3r9Q5IXWx5DKrUd0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 511/986] pinctrl: qcom: fix incorrect pull-up reporting
Date: Wed, 16 Dec 2026 15:46:10 +0100
Message-ID: <20261216145341.245079965@linuxfoundation.org>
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
@@ -369,7 +369,7 @@ static int msm_config_group_get(struct p
 	case PIN_CONFIG_BIAS_PULL_UP:
 		if (pctrl->soc->pull_no_keeper)
 			arg = arg == MSM_PULL_UP_NO_KEEPER;
-		else if (arg & BIT(g->i2c_pull_bit))
+		else if (g->i2c_pull_bit && arg == ((BIT(g->i2c_pull_bit) >> bit) | MSM_PULL_UP))
 			arg = MSM_I2C_STRONG_PULL_UP;
 		else
 			arg = arg == MSM_PULL_UP;


