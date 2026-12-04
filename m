Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380000;
	b=hkE2X/FuxUW2Ski56B/UORFEZjnTiqorrii/CoBvpBEnNxmbtqOsAfEyNoVd908PYrm+
	 X76R79h2vkU0UHLo7d0M8FxLiwJ7JY5kECBeYhim2CNTo8pEXCVWJDgjjMXZvmzFuhYPb
	 pYezeFykAEOpvzhUF2VaJ2ziJvVjxVWUwIGshfMZPhg4BwuSrchetODdpZEgmSwViErFM
	 xjPG637lQJ+gTQ6lnuER2cVAWO6ike+1fFW2KsPJbK/39XxRONRBa0vatAn0pbhHz5hfQ
	 Uwou4jC0WhMzkylb2Lw8QzIPqHzh1QxuzuiV2/SgQN7dVimq1asgvMzmHa2YWAIYCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=893EChW0HG3tMQiWe9sUZLtmNq48fxl3BPzEe6Qop2w=;
	b=k1xcEA3JFDKG7gBHaoUHxl0iPiJ7LBEpspvjeuX5zt+tus4ZJroAUWaB/pvK43xtEEKY
	 tIaLQRCay+2Iz13oHICZ5pf/8qI8Oqdw+o6R/eSmqYebJzDsGTN0VMjgAYQOwpAxWnIoF
	 gKPw2T/SPVW27y3FI0KpX9T1x9Y89IVkk3mOnLQ84L1sYWYvqzIsTxCWDtV3Jt8kRRPq5
	 jTKvvgIDYQaMJ8VNH6V+kIga71gwqy55KvNu3QYWU2DeImrK4s6rGYOe1hPr+/2hnP+JW
	 sqAQ+uO9N0iX9Nf6UdfZHheoTrS5KLIOD+A+Zcwcmt7PMCKDIBvBVL5PdU/0MaUaQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bkY+r3So;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E048606A322;
	Fri,  4 Dec 2026 10:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bkY+r3So
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DD71F000CE;
	Fri,  4 Dec 2026 10:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380000;
	bh=893EChW0HG3tMQiWe9sUZLtmNq48fxl3BPzEe6Qop2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bkY+r3SoUT9Veu6Wit07ojG0yNK1rjGZtdNkbVeLU4XZ0G6hbQiEjcV5Eo6AnkfzL
	 d5otGnDJBNiQGEtR0TPyGG4ioAM4so5p440fvhdSAR34v7bjAtZltexphzPIya7FBJ
	 JL9CQnyL2rX70KPtN2Ol2hwoP1AGDKv4wR+TSKF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 057/742] firmware: arm_scmi: imx: Track copied syslog words
Date: Fri,  4 Dec 2026 18:58:41 +0900
Message-ID: <20261204100636.593766140@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

[ Upstream commit 3baf579ba76613f65b03f43a2f2642340e5fb717 ]

The MISC syslog iterator records the number of returned words plus
firmware-reported remaining words in the caller's size output.

The debugfs consumer uses that value to dump its fixed-size buffer. A
malformed or inconsistent response can therefore make it read beyond
the copied data and allocation.

Return the accumulated number of words copied into the caller's buffer
instead. The generic iterator bounds this count to the initial buffer
capacity before processing each response.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-67e325a9-473e-450a-a2a0-bf4c0c720624
Fixes: 4fa62e80c7db ("firmware: arm_scmi: imx: Support getting syslog of MISC protocol")
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Link: https://patch.msgid.link/20261028130502.2999676-1-sudeep.holla@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c b/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
index 637973fb45e65..0c708b2dd4967 100644
--- a/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
+++ b/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
@@ -438,7 +438,7 @@ static int iter_misc_syslog_update_state(struct scmi_iterator_state *st,
 
 	st->num_returned = RETURNED(r->numlogflags);
 	st->num_remaining = REMAINING(r->numlogflags);
-	*p->size = st->num_returned + st->num_remaining;
+	*p->size = st->desc_index + st->num_returned;
 
 	return 0;
 }
-- 
2.53.0



