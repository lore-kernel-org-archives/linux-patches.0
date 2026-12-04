Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386154;
	b=O84rAJBMdZYWVuW7VDTWUPQ1FhDVchHhyID2eYAx+cE7CB/GLrV18JJUlDUDnP4EbJvB
	 zxiRuOFQfelk9RgYT985W+TwAjn3C9SONm8JWM5jaMdyO91dW0eI3wVUnFs0mIuUWLwyb
	 +ZmBAy6k49RTB2bc387beWGd+GJ/gMG4AflgYuQdaHEnjh87xmBSTSCacI8cfyQIACOIb
	 /FuUh3q3UnnVOnxPANTFP0XnNrrkjJwlHzw/SFpKfPiUq4DuBfFVE43Oukgy5jBO+JomN
	 96f6Di6wfcm1vu1+J47RsReqXmI4cSEjv8HwGFtqGUILTMVLQzhI29HsBmceCsi1Dlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ebk+CCaKjJofBSwtbYIm4corIoKQB49N9NVEYPDj5Zw=;
	b=uRoU3CDI9nV42nlzymAYyme5t0qNTyhb4p1gDfDX5VGKClAwlIB0OR1e1laYizq50qgf
	 +zGFQZ/oROT7Ib19sir1cSSdJkPyRLTr6tyJsOjJ73GMNUMuyvT0lcy4oNtaJma+YQ1w9
	 Ms+f3EnBN5nPEXa9+S1YSKljZbKlQyZavC+I/gp0C1ATw1QrfzILH8KBHbWTy+ehQOP8a
	 eW9C/o/7nUKmmAIS8seWhCM6LJKJCOUCE5C5fRCXfz53Cn9rLjDtAMRRtvqngB7p9DEw0
	 8uQ6+HNpLrkd8YqWhJ8Y1cbWPZ8uqHQbJ6xZljnigD1BiWK5XwPuOgiye7yggLfF+oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dEmkDr00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECD2606A322;
	Fri,  4 Dec 2026 12:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dEmkDr00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BAF51F000C2;
	Fri,  4 Dec 2026 12:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386153;
	bh=ebk+CCaKjJofBSwtbYIm4corIoKQB49N9NVEYPDj5Zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dEmkDr00fozvsFKVBoQdGy7vE4Vo8p23QJUzcMufvY3lsuXkJHNFtO3iZ0tJagBIH
	 7hTw3YwRI1Fo+CDY88JLMIZjTma6z3lgktcnV8ydddh5B2vHMnPAsknwoF4G+ToC8i
	 dJ45Dgj37aiOly9O0+JKmADGgrPzPQZGDVicxcdY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0847/1167] firmware: arm_scmi: Unregister notifier on enable failure
Date: Fri,  4 Dec 2026 19:04:34 +0900
Message-ID: <20261204100724.182452537@linuxfoundation.org>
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



