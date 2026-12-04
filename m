Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388847;
	b=gpaQAsCawa7DqXZpS1PVEgOZ1E6/tsUs4kbsJuvhGc7qzUTdGGmlvsFB5x0/fO4k6ZMd
	 l8iuyhchPow6C3IrjSSeCGihMVuTTCak8JW7JKDPwfM2U4/+bu808otlh/iLHggj4WiB0
	 LjDcb+U15VZ5ItPMbpnB+a/tVGl4Mj5WBx4N126jKajfF1gT/k/2bY85Drs1O6C/AJAbM
	 9lScjpFCBgE74KpUt5Fy41lIP0XAyU9DDNV7cyGJx5u+eyrke3msmJkkoXoWckJO0mO+0
	 oz2O4ULGr4offPWfTQPWsVUi4rk3zpgF4hj8sPzWlT2I2SlJXdv3n/EImvpHDZPTuFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E+4vXQmcINTNpLNDEXx6wzokKGBMMPDK282Okf2dNJQ=;
	b=j5NvHPFqAA1t+RYQmt34HJjynlRdH21yt0hjDixdIdMWp/98Ncpk/z6wO4InrWmd4/l+
	 hJXR+7PjCwfuVRQr4bZHtxfv1WdaZCQsdy1vMD6d1ZmY1zOGG2fYnXsxSOIp+NpZ8b+xS
	 K2p2NtMZKbZIJhUK8u2aqT+m8lSNGDTtnnD2nhFX9XoEAqW+7/arGPkWKG+ZksYPiYtWI
	 LS/YGvw1C9soFH8fCCjEdiZxOQg3O+KTnwPDAMzv8x+hk2yfwwai2gYJDlRJcF5B/nlN4
	 4adR9l3VLYzMoJUiMGzQ0Syjfuy4Ecqzv2CI8IiNQeDbzDwqL+/8eL1wJDdb3PFTy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SwLsAVka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A13606A330;
	Fri,  4 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SwLsAVka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BD51F00A0B;
	Fri,  4 Dec 2026 12:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388847;
	bh=E+4vXQmcINTNpLNDEXx6wzokKGBMMPDK282Okf2dNJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwLsAVkaXEN3wByFHj1O2AUThwJs099BBKrLWIbuj2iMsra9WUaQSFky0moOWcAj/
	 0TcNx9TlvCHVayuyjWxTpBrttt5SIxMdTuIsiqjQ011pZCFmrYh0B6QXBycILHQ1vA
	 +I7/UJDdIHtDLu+hwBPTiC3Xxg3Q4q7/9Xa5bejc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0774/1059] firmware: arm_scmi: Unregister notifier on enable failure
Date: Fri,  4 Dec 2026 19:05:05 +0900
Message-ID: <20261204100704.057845339@linuxfoundation.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

[ Upstream commit b9bb2eb88037a3823e7abd096b54d0a07d428f90 ]

scmi_notifier_register() adds the caller's notifier block before
enabling the corresponding event at the platform.

If enablement fails, the caller receives an error and can free its
notifier block. A concurrent registration can retain and later enable
the handler, leaving the failed caller's block in its notification
chain. Event delivery can then dereference the freed block.

Remove the notifier block before dropping the handler reference when
event enablement fails.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c3c9437c-ba1a-4db6-837f-cb0950d89018
Fixes: e7c215f358a3 ("firmware: arm_scmi: Add notification callbacks-registration")
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Link: https://patch.msgid.link/20261028130502.2999676-3-sudeep.holla@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/notify.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/notify.c b/drivers/firmware/arm_scmi/notify.c
index 1bc715fe3968c..297651cbcef05 100644
--- a/drivers/firmware/arm_scmi/notify.c
+++ b/drivers/firmware/arm_scmi/notify.c
@@ -1363,8 +1363,10 @@ static int scmi_notifier_register(const struct scmi_handle *handle,
 	/* Enable events for not pending handlers */
 	if (!IS_HNDL_PENDING(hndl)) {
 		ret = scmi_event_handler_enable_events(hndl);
-		if (ret)
+		if (ret) {
+			blocking_notifier_chain_unregister(&hndl->chain, nb);
 			scmi_put_handler(ni, hndl);
+		}
 	}
 
 	return ret;
-- 
2.53.0



