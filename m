Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383254;
	b=B0yP01VjCIu9q2mLO4eXWa03Lo9v+dXxUUwtKpjchodZSXjNhLlQtRu73R5Vv7satue9
	 kSVsCZzjRL50To2/koe3KRkZxA1JP0/aJy2AlEKsEuEosyfatvQXesWrSzN4lwMpfjg0/
	 qRLSusCQFNgKr3KMRWFgI1M2Nrwdg8YUNzCMcDbKC/C9SnzDz6JLRkjPwwdp8pvboewQa
	 DxlKSYmwM56jk4107T1zpqDSPL2VXkoGnMrOCt56xf/bJ3KYZoMabezdHcTB+DIL2qNxF
	 m7fb5/JzeoFfce2ZXpLw2fOB+5zNahH8qGK8Sv/1z8cfTcWDqvI/Yjl9OrPV9PPOMpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkYYhbkzcMEMPwU6bWa/VbvcXSf05WA3FHIncKEJsJk=;
	b=QUwwYiQku3hJqsxBVRpzBKmI86SGIyci+O1LprT3Og9/lZ/d41EkeTK+MwikvNvtGrFU
	 MxY6ZnoXdtX6C4dWhf7luAZb8hcD/8ZfT8p+prUkuI3QytpLXylwaPIgSNb4V/ulGLU/w
	 3HQ/qCEWMP8g4/R7xLWAKUNBO371gneYYBxIaui2MoviusFcfiEH+5X9kPOdtyqOJmabX
	 tyYHh4mfy5iKNNUMNBd9sG4S5OJqmBUY8mqTIbezOHDZoo+qywC+IHEXrr5I2QLTDfTMF
	 1BdFl9wOGMZZ2VIC/S0/+fR4Vp8V12iXIscYFD1gDFltft1+xIpGLT7uUWD/bb3oSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SI/aL2mj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2609D606A330;
	Fri,  4 Dec 2026 11:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SI/aL2mj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910B11F000CE;
	Fri,  4 Dec 2026 11:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383254;
	bh=lkYYhbkzcMEMPwU6bWa/VbvcXSf05WA3FHIncKEJsJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SI/aL2mjMpB3+sIzV2cWTwKXInRn1wIfEfprB40fxme4GqS6upqlaFwWbB46jZ83/
	 GnaFihkmdqWirUbjFFZodwoTgUv2KeMdRT4lnVkLCfqywfvvd5vWhci7oD1k+KO14+
	 ncuMnFY41HGekxwuAvetBS9O1+1+qav3cZgnThQQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 149/555] firmware: arm_scmi: Unregister notifier on enable failure
Date: Fri,  4 Dec 2026 19:03:12 +0900
Message-ID: <20261204100613.930767341@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index c4d4337ac3a34..98edaba2a5c9d 100644
--- a/drivers/firmware/arm_scmi/notify.c
+++ b/drivers/firmware/arm_scmi/notify.c
@@ -1378,8 +1378,10 @@ static int scmi_notifier_register(const struct scmi_handle *handle,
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



