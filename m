Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387821;
	b=gTTgeELUXGKHch1o8kF+opghZ5JrYwXQ0hXg0s6u0Yi9n+zMl6AV9HJmJgVk87+OJfyD
	 Q83QGnfKPEl/S5TxWrKmROUS1jkbYz2WTpHgj7LBIs0Sz5gxfAfPlyMnbEyEBq1sYhvtb
	 uUxvU0MGoTpz6XRLrUukaORuZuzGASDv3Qb4HS6/FC/AkblhZG8JnEV6UG2QjIo1LgmIC
	 I5bMawUdx2LzofK0i1rnv2Rv0CWR4xyVrEqWw3K5+2DzOWCG15RtqK5CgRP8FgsmnOobr
	 2aq5TG+ghOdN2JE5IwGqig35ML97aeEuJIAiMcrM5z6CZ+pfUkRtEjHwFVJP+0OJ4zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PAVbAsyX5tVIshVzOA29rRuJgrhMIHklBxXOvEG3IB4=;
	b=OUA1hu2AQUWPHA4s54MNNqGIkfHcDM5gTkZ4Z+9QY5TdVW/yJYxOuHSG/D8lFgymPtXp
	 9IbBl3Ec6+oXa/fnTk0xYZMkQ9S7W1XsqrhZtR7hA9PeXGaiIdV78fBaAx5TqPDO/+0WI
	 skmzz+uz8BTPRnVeH8ZHVzdL8Zr5rmOKeYb8O+pI/zXHbEf3Zq82c9b3Pt9CaXBnfi2Yg
	 eaYFEUv6K6zL9QXbuTnJrDtbFQG0L4fZQ9CUfFrzd10j2075tz8DT6VWCi4NHaw0n1p/d
	 DVVidOUNt+APrnPgs14WCoFD3Q7xMqg5iN40zJAt6NCrWu40nGWrqiMNrPNiS6/FaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vfZoXHT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5EF606A322;
	Fri,  4 Dec 2026 12:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vfZoXHT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5E91F000C2;
	Fri,  4 Dec 2026 12:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387821;
	bh=PAVbAsyX5tVIshVzOA29rRuJgrhMIHklBxXOvEG3IB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vfZoXHT29xPWBUGt3P+UJuMv1HLdafHZPFfpMrwPO+6R3kFHq2NSbjdMptn5K5ADV
	 jt4zrJXqwK0K37np2vzPuE3kChSqQ6IuHm/SvI1FqMBChgBKvcrEFi85C9ob2Ix4m2
	 RW+7CJB3SsJOb9Oh0Wb85/BZiXcwQASwJ3sA6/n0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0372/1059] mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure
Date: Fri,  4 Dec 2026 18:58:23 +0900
Message-ID: <20261204100653.921524359@linuxfoundation.org>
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

From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>

[ Upstream commit da988ac6afe152f802140ccaa0ad5e8f675b8814 ]

qcom_ipcc_probe() registers the mailbox controller via
devm_mbox_controller_register(), which automatically calls
mbox_controller_unregister() through devres when the device is removed
or probe fails. If devm_request_irq() subsequently fails, the
err_req_irq: label also manually calls mbox_controller_unregister(),
resulting in a double call that corrupts the global mailbox controller
list and causes a kernel panic.

Remove the redundant manual call and rely on devres for cleanup.

Fixes: e9d50e4b4d04 ("mailbox: qcom-ipcc: Dynamic alloc for channel arrangement")
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
[ sashal: Kept the existing braced dev_err() block in the IRQ failure path and only retargeted its goto to err_mbox, since the context differed from upstream's bare goto. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mailbox/qcom-ipcc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/mailbox/qcom-ipcc.c b/drivers/mailbox/qcom-ipcc.c
index 7426fc5e02e4b..a9bc524719201 100644
--- a/drivers/mailbox/qcom-ipcc.c
+++ b/drivers/mailbox/qcom-ipcc.c
@@ -321,16 +321,13 @@ static int qcom_ipcc_probe(struct platform_device *pdev)
 			       IRQF_NO_THREAD, name, ipcc);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Failed to register the irq: %d\n", ret);
-		goto err_req_irq;
+		goto err_mbox;
 	}
 
 	platform_set_drvdata(pdev, ipcc);
 
 	return 0;
 
-err_req_irq:
-	if (ipcc->num_chans)
-		mbox_controller_unregister(&ipcc->mbox);
 err_mbox:
 	irq_domain_remove(ipcc->irq_domain);
 
-- 
2.53.0



