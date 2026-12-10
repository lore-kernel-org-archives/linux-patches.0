Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914867;
	b=hjcQj/J1H4VN+a7IcEkPSPVNOPDbdEHnQ4itarYkS5ieHP5+i508vo7Vd+k3hggk5wg9
	 QRLig7qlpt9Xkfe8FksBZ+dEs5pJlPqGxdIvGOrUBs1R0iMOJmC/XWpkPt9XmGY0Q6wcd
	 ClL9ifVfouDfni67B/y4YSHu7PwdePAseOLQuRKxEadVvaXI+QKfOBvUkV1tyL7Q50QuG
	 0IuxCQheIR/cqe9XlLwSBQJCeX7b0NvT72pPkypVHETx6MZzvqV9VwxuC+PxALffCxKjX
	 APXjpUF6bh6nxowZfDrLT/0ox/34L3PnZ2F0wgBpUCWgqTM9a9JamK/eo0mKsSfIMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UmumPQmqoHeeD7tniSO853R8ahN9Z54coVnD7ot5Dy8=;
	b=2hmvB/yFuIjj63UMZOYyIKaiyWtDpXm+mw+tI06YgVkK2Z+rf1eVfjHvqN8drToOFaXN
	 3YMIoqw+0ObjbqTf5Mj+5905mQICBxBVwrtrXaM/+jOssXLgcmF5Fa8QP8Kx0Jtg4Loux
	 lnLLwHABfeaULMf19k7Rs4aemIJAKvlcc425tPX3CxnHrkY9QxHe6s2bbvXJmZk5fQrdW
	 u62wpghFaK4Xe9daNHmHtnGhCLMmnqg0kfsYYpyO2vdeWgYybb1261y/BbvoCqlj8Wk7P
	 hX3TbidE3DRagldlN+uyaccDtRYDy2gLzOmKFTDhnMeAFJmkrOvaXTf6hwfGDT6iBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgQ6Yajp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53286606A68E;
	Thu, 10 Dec 2026 15:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgQ6Yajp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73AE1F00A07;
	Thu, 10 Dec 2026 15:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914867;
	bh=UmumPQmqoHeeD7tniSO853R8ahN9Z54coVnD7ot5Dy8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jgQ6YajpLqF03FZdbl9lwI62gra1jS4lu7scbzkURyqGlvbZxO5e8CwZF4ktc9ic0
	 BIsKI813MOTvt1eXM+7FuVg96Rwn+YWG6mN84JXn3wGbLgM0vyb3IGGx+OOtVf8PFJ
	 k9jVIsYYC3KyS/F8OhXIBPOI06nyZuWnrPlSdFQY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 419/592] firmware: arm_scmi: Free mailbox state on mapping failure
Date: Thu, 10 Dec 2026 14:38:10 +0100
Message-ID: <20261210134042.902288535@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Adapted setup_iomap() to the four-argument form by omitting &smbox->io_ops. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/transports/mailbox.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm_scmi/transports/mailbox.c b/drivers/firmware/arm_scmi/transports/mailbox.c
index f43e00c46115e..3e6c25e0e2846 100644
--- a/drivers/firmware/arm_scmi/transports/mailbox.c
+++ b/drivers/firmware/arm_scmi/transports/mailbox.c
@@ -198,8 +198,11 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 		return -ENOMEM;
 
 	smbox->shmem = core->shmem->setup_iomap(cinfo, dev, tx, NULL);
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



