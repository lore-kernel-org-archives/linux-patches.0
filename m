Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388861;
	b=QhswDopfQMU8Ob3euE0/AbtF86vz6FwXlsE/qJThmBLp7959yETX+BwbPal0V76g/F1l
	 77QzoiIGfxRJinMpfOh+7u4puseGuH8BZcsj8PT0Jqg30tONpJFKelEK7tWmTsWXTdYZo
	 96U1Aov3decmyjzEVXwXzr5HeKVvPZ/DQZsrEdDM7l53vbWJusAmnfpedn1XN0C78cK2S
	 8M/EHa+29BUHjpjfamCQGM1C5e+sH1PblmxzUMUwOLORe63vDYelCNkAi75V8CmMmqr0R
	 i7gT6PHbs3v2/kLfEQHaViPNuN1E4rw8cGiaSZQi+DoiRpud0Lc3OAXNkgKOJqUXZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g0Tezx6YOme7BXSj5l3VnCdc/yYUsSvollF1D9OMTRU=;
	b=IiUuDehxifbzI3ZlmnqzDJDRZ1av6ydsqaPKftkxDsFzgnPpfCmWqvo1+w7+luAbxKT0
	 EDD8YBx6OXb/01/xBgb5a71Ov6joAVY2YdrEhdid6By/csUvoSc3AOkfbjrG+q8UdUovi
	 Ljgk2OEjw9ZVpSaI4nu9driI1NfYvqJt4esxVoryLQxvGoB7DcmogHeycZw/bbZgLawUj
	 /YArsNbL4jzOncTOy3ovyF59NpFiPkluWQldKhUpiu/S3JITOcayzjLAnacqT409C080A
	 olRGzD1mmaNNNVXoseCE3Uhwbdvb+IndEQTCYvYaLYQwG8WfJfOtMQejaBzKX+HG8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBx0Ap0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72519606A32C;
	Fri,  4 Dec 2026 12:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBx0Ap0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAADB1F000C2;
	Fri,  4 Dec 2026 12:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388861;
	bh=g0Tezx6YOme7BXSj5l3VnCdc/yYUsSvollF1D9OMTRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mBx0Ap0eS74SjoTmOVifK9ly0GspoKDSrfCrhbSsDzbBMzvUu9qMDnWNVmT1eHEKF
	 CHvIUeRAf0jsN1TzW7ZCtLDxROEWe38FIPn/4XKRrp4iO5++k2oMh4mrbG1HkcLCSj
	 OFsEBXsfEThAUdmeYiIDqo6HVn+pX4RNCbDy05UI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0779/1059] reset: scmi: Set the device for the reset controller
Date: Fri,  4 Dec 2026 19:05:10 +0900
Message-ID: <20261204100704.197739320@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>

[ Upstream commit e3e068a457cebe2e475535685c325d5ca305f44a ]

SCMI reset driver does not set rcdev.dev when registering its reset
controller.

If rcdev.of_node is not available, the reset core tries to obtain
the firmware node from rcdev.dev. However, rcdev.dev is also NULL,
causing a NULL pointer dereference.

Set rcdev.dev to the SCMI device.

Signed-off-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Fixes: c8ae9c2da1cc ("reset: Add support for resets provided by SCMI")
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/reset/reset-scmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/reset-scmi.c b/drivers/reset/reset-scmi.c
index 4335811e0cfaa..0fdf593b09e24 100644
--- a/drivers/reset/reset-scmi.c
+++ b/drivers/reset/reset-scmi.c
@@ -107,6 +107,7 @@ static int scmi_reset_probe(struct scmi_device *sdev)
 
 	data->rcdev.ops = &scmi_reset_ops;
 	data->rcdev.owner = THIS_MODULE;
+	data->rcdev.dev = dev;
 	data->rcdev.of_node = np;
 	data->rcdev.nr_resets = reset_ops->num_domains_get(ph);
 	data->ph = ph;
-- 
2.53.0



