Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380014;
	b=y8an4b5Un3yi0PqjBl57Gc6l6/a1cHvDShueBfRPWC8Hsc3du9acfyiV2ONIuOol6utV
	 nT3EsjN6hzG5BCWieu/04hGnqT7NBDeCGdXePdVgtTMqi5qO4Du3B874IlQQW/D2WT108
	 r0uMwh0hViaiYb5fvo/pO42GmCOaw1LEw1E0jfesKLkB7INcRW3vyuHckkSbjVr/+9AHF
	 A34nX8R6y1xsZdSE886anfLoJIWHn1KLArXs5WQsRVHTUPvH/HiXN/+WiEPY6FzOnLaoP
	 4YMMXDWZJGoApy+XYqESGpPKASDd7fC+qwMsNQxqAAcJzZD6WIeuPK+N4+3iJXhTPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X+PaoYg6rdlK57SeilZTpaABjmiCittC3tqEaeld67I=;
	b=oBkkonZfzWkyYVEcfXrAXDQu2V5SLZSsugYvsCXKesDFVhI+hg5QxhlfylwilmeqFabF
	 6TBl4CSo+ovxnl/5TT3PiuYvkLOJZOCnnpg+hMgFWryPOGOdzWaqRvb7GzNCUdF6n/fwJ
	 7Ju19Q/3XEDLbm7Bhtu38+0GvSZcWGwCaKsY21E4l7Lp7R/8Ukgk+y5R2MMMQ2sXgwpcg
	 WKCImDnmhbKgVGEecCAwpzNMzIpyZ/59Jxfj/37INNThU0b5cl87FNsy0X0HOCtX1NQn0
	 g3p2Hl8j42h1PrvwDM7K1GGn6nLslYi+5hGD1NvQhr74S1lSaO3d4f3YFmldJNrtW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nkBiMPCt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327F9606A330;
	Fri,  4 Dec 2026 10:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nkBiMPCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF841F000C2;
	Fri,  4 Dec 2026 10:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380014;
	bh=X+PaoYg6rdlK57SeilZTpaABjmiCittC3tqEaeld67I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nkBiMPCtnHp3aZdzodJ9u+dCnncmQS2trKvXRh/SfsJPoog/OaP14IeuTxtX3ZnEN
	 6mso6j1Vz6ItMRGG2S2gliFiVwA9nWCpSsBpbEB6aKAPJ2lQKCEhuIEz1hm0/bcrJs
	 J8PA/av/YvpEghnplMVTcJ6GtHDuC4IC802quVs8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 059/742] firmware: arm_scmi: Unregister notifier on enable failure
Date: Fri,  4 Dec 2026 18:58:43 +0900
Message-ID: <20261204100636.647991659@linuxfoundation.org>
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
index fb60fb07c0ed1..e5de0d29c3460 100644
--- a/drivers/firmware/arm_scmi/notify.c
+++ b/drivers/firmware/arm_scmi/notify.c
@@ -1395,8 +1395,10 @@ static int scmi_notifier_register(const struct scmi_handle *handle,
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



