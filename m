Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381667;
	b=eg8A2eO9WVyzLUjSS3/0o/FLMQ1SKbE4VcqSRJygZnBKpLOPIGEsGdFYfRfcnwwg30fG
	 stnHaHZtOOwtF2vFvN8MBn8wLOTLaoJ28pY/znDLE3ilZOzaiBymRvq4nkmTVKS7YlkvN
	 ZFZegA4j3jX2BWq3ZyaJp3xhWgGCktAWbQkQRDOxTaCEnmVhOUDfgAGj6VWuuo1cwLsic
	 NQtPsvrOaZ5JlKN7MfWHLS1Fj9UMw24a0rRy/Qjm2LZ9R60+vEdGz3q8p9tCTeRB8WFHP
	 ZhMWo7VSSSjaeNii4T1qUbuFStnwMIxAITc1h4a+NbHTIsVUAQ5sPu8BDo8It+aXL1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TzEX734PtkTLQqSeKdfulZ9RKXWpoikf8XUGV8Cgv3U=;
	b=kBYTofMFqaNUM+IaZ8dLv5cJ+4WNsF2GayLnSACFfsJGYOsPS6UpY0+gQfRkkYFEZ5TK
	 npJ2v0Anwjy86Vhoq/ufb22HRcN1LVrnFKY0eEUtlUC5EjJddWUPHxc85IRKSo+5YbRSS
	 VyAaf6ebm8aeHp1qSi8zLKBUiFscuIUGw6UY0NrfglN3cSPG07QtvJ/x56zKaVCAxFuys
	 ra7scZfNj6lub7zVMam847jhY/CdsRaWfW1uJNGo33t8vKjgjIJ0mYpF9Gu8VrUPccU2Q
	 SpK5QCPVI5ggGtY4eVli1LsEq1Px1MvtMirYqM3UaC3KFNwPdgVE1gRAHK6f7RYqWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s0fPOdNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1BC606A330;
	Fri,  4 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s0fPOdNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D2F1F000CE;
	Fri,  4 Dec 2026 10:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381667;
	bh=TzEX734PtkTLQqSeKdfulZ9RKXWpoikf8XUGV8Cgv3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s0fPOdNpS7JNfMUsZeyfPL2+CQ9MHw8/P1cZALqnTnr9rOmIC0j7o24sQm1zcOR8c
	 BXrs7tczOzhaKogvmfH37TGb0ROuUbQ6mybaJHMqcUwyh3pONb839B5fp6nBlJji7w
	 eikh0EP3sXtEQ5FOyJvNc/EgJmpUKKrg/SpDRXcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 122/703] firmware: arm_scmi: Free mailbox state on mapping failure
Date: Fri,  4 Dec 2026 19:00:21 +0900
Message-ID: <20261204100631.046836383@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

[ Upstream commit 38b6268eae651de1ca31c48b912a55ae3e706b94 ]

mailbox_chan_setup() allocates its private state from the SCMI base
device before mapping the shared-memory area. If mapping fails while
setting up an optional RX channel, the core ignores the RX failure and
keeps the base device bound, retaining that devres allocation.

Release the private mailbox state before returning the mapping error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fda9bcb5-8255-4157-bbf7-d720bbd86605
Fixes: 1ebc28e9357c ("firmware: arm_scmi: Introduce setup_shmem_iomap")
Link: https://patch.msgid.link/20261028153203.3305067-1-sudeep.holla@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/transports/mailbox.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm_scmi/transports/mailbox.c b/drivers/firmware/arm_scmi/transports/mailbox.c
index 308736c3ead9c..237e04c1a0f43 100644
--- a/drivers/firmware/arm_scmi/transports/mailbox.c
+++ b/drivers/firmware/arm_scmi/transports/mailbox.c
@@ -201,8 +201,11 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	smbox->shmem = core->shmem->setup_iomap(cinfo, dev, tx, NULL,
 						&smbox->io_ops);
-	if (IS_ERR(smbox->shmem))
-		return PTR_ERR(smbox->shmem);
+	if (IS_ERR(smbox->shmem)) {
+		ret = PTR_ERR(smbox->shmem);
+		devm_kfree(dev, smbox);
+		return ret;
+	}
 
 	cl = &smbox->cl;
 	cl->dev = cdev;
-- 
2.53.0



