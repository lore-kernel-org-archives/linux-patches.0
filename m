Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385043;
	b=orkyyHueRTSLVJrWSI9CsI739TuSiyPgJa88oYBPZKAREz9IB8cm/5BM9OIbB8sVRVh8
	 4ufCkJdoHTTUPfKvPwM/Nu0lcN+FFXW5tBAfY+pbs19jixChM6m6+6rP7w75zRsKH18LE
	 GQkvd/ypeNf2mfxbuuCZ0Oap369/yONhyQfrRv6gkmhl2da0oRlLizKU5Oxsxev5n4kzg
	 bTYDp0fATGBHawkaOhce+OseUf48Wk/iBJPx/t0r6G3aJzDQwcGjuJg1asMgbyxOtq5Is
	 ioi7bTV43SfRL2zVsnmTYFFGV403tWaw3H67jd5SQc1U12KHI5h2mfqj/F8D5cWODqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxpzQfK28eE2G6t/wPBTqaxo9Va6ZanvQ6VmpRCOAbg=;
	b=j7VF5BVr98oyOaGXYZPSf7SSz3N2hk3vMhurErPZgvLrTh2eEzQ4Cc2m6VAHyhzU6o9M
	 QJxrEOXGX/iZ3eg0rEAm3cEEa4ihweVmhNe4iGfCOm/MMMpm9uvDvCaYTKrbgkedeMbjD
	 HQi83hVaJciJvpqnj+pnVoRoX3Bhr0fU3PGUsxI8xyVGN3Oo6Sorfd9uy3T/B0CPZ3eGN
	 F4MXhcqODCIk+Rjul0+1mbOn7ZQ/gSHXEx+GRIUlGSXH8jKr3aGvTXKVUo/0WC1EI6USB
	 WXN1ftZoCjIhaSSwl83ZoMcQEUh1YfSly/PetFZQOn/VC5B4EMsWzrR+7qAc0c117Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvgermqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C33A606A322;
	Fri,  4 Dec 2026 11:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvgermqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78B671F000CE;
	Fri,  4 Dec 2026 11:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385042;
	bh=lxpzQfK28eE2G6t/wPBTqaxo9Va6ZanvQ6VmpRCOAbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DvgermqJ0Pan5J0NaO+rArus5E+ra3LsHTJqYx+PvRY160xfmRYRB5WrDPakh4qsZ
	 S7aWzQorFzubKSTmsIAD8/wFkLo4Yr8RR9iI/vArHBDQ3gLiD8Ng2WzUI1uRe9SFoz
	 MULxDF0nWTaYfntLx6pjX/g0JOBPTTBrsXohElcI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0395/1167] mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure
Date: Fri,  4 Dec 2026 18:57:02 +0900
Message-ID: <20261204100712.315466201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
[ sashal: Changed the devm_request_irq() failure path to goto err_mbox while keeping this branch's braced dev_err block, which upstream's bare goto context didn't match. ]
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



