Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383321;
	b=FwnZiiRkhSQ2HMuP9m29J0urdHeSZH83cGFBMNkUgin9aSie3tHy78/biMTIl8/bjlCT
	 54YE0NQfENEs4zS0Psl5tHK/zmH6UQV9d/pDsfP5py9MOiv6Pt38k7K1wAtsK7trMspk+
	 evJuEsVuMdJHe8twyZF62QiSThMLUa1DYTcYkYReT2xyMIYQ+nlWIy/Wusa3iMAOOLaJw
	 8B/yiBVkplEnqxwIOMA6hLbttl6AePK9G1OgaxZNzEhZm13NculiSGuHXIZFd0z/6nlk9
	 Ljer9qc41chr/pXvwmLUXIKTx4P/Ubs39JmwVCjVlPEJy+hCPeVIbKtciZjcTCr0Niw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bMNdmw9LsUpfnfL0CSTX99wyDK0pgTnsYPYE3cnQmP0=;
	b=oTtelcqYENonNFvqNybYnHbs9FFMZdDFpR2/xHIQqpSsPTqWmzR+OSGZxkKyU50FUHbp
	 g2zKAq/9EYTLPzEBmZAIH7UsOX6u570kX6qk5toZan/Mum1p7xLO6hhgylFRHIsj+b0Ta
	 ZENoAfaCxKgZYQnLtEApQMlty3FBex/keIjCpS+X0IAF83Rxz0I6DePXzQtCB/iJ7e/SY
	 9CMhH2a//Y3cPkYDN00wVQnEDTiVilxiER3ndLm9eUJFVSxPhl/osdDvRGdNQ/Orz3CsQ
	 bTMiWDcBtTXAG1lr3ZwkIDmGFsCT/67smgPo9iO19VsQ/QwKW7n8KqatMSCdS6pBFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0LSke5P6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04070606A322;
	Fri,  4 Dec 2026 11:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0LSke5P6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957F51F000C2;
	Fri,  4 Dec 2026 11:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383320;
	bh=bMNdmw9LsUpfnfL0CSTX99wyDK0pgTnsYPYE3cnQmP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0LSke5P6B6h0gdNB2PMO/oCtFv8Gbdv9uAyfVbZj5Q0rNSFLVZ6ST6nNCXGfu9Sm7
	 1auVu9r6Fg1DszqVDMZcRAMHX61VvncVihMPq6dcJ4uLN9trkIXNPiUsO3ClqS6nb8
	 /zQV93g14M29LOQ8R866IuVeeajxZRi3hw+vCVKY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 174/555] Bluetooth: SMP: Check smp_data before using SMP_DEV()
Date: Fri,  4 Dec 2026 19:03:37 +0900
Message-ID: <20261204100614.827366416@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit e8764a6946341e9ee809393386e7b815179c5f5f ]

hdev->smp_data is NULL when the SMP channel could not be registered, so
receiving a Pairing Request/Response with the OOB flag set would
dereference NULL through SMP_DEV().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-9bc9da90-02a8-4a87-a603-87d0a4cf464c
Fixes: 94f14e472812 ("Bluetooth: SMP: Fix trying to use non-existent local OOB data")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/smp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 4bc8af6db035a..c3e82763b1bcb 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -1783,7 +1783,8 @@ static u8 smp_cmd_pairing_req(struct l2cap_conn *conn, struct sk_buff *skb)
 	 * successfully received our local OOB data - therefore set the
 	 * flag to indicate that local OOB is in use.
 	 */
-	if (req->oob_flag == SMP_OOB_PRESENT && SMP_DEV(hdev)->local_oob)
+	if (req->oob_flag == SMP_OOB_PRESENT && hdev->smp_data &&
+	    SMP_DEV(hdev)->local_oob)
 		set_bit(SMP_FLAG_LOCAL_OOB, &smp->flags);
 
 	/* SMP over BR/EDR requires special treatment */
@@ -1969,7 +1970,8 @@ static u8 smp_cmd_pairing_rsp(struct l2cap_conn *conn, struct sk_buff *skb)
 	 * successfully received our local OOB data - therefore set the
 	 * flag to indicate that local OOB is in use.
 	 */
-	if (rsp->oob_flag == SMP_OOB_PRESENT && SMP_DEV(hdev)->local_oob)
+	if (rsp->oob_flag == SMP_OOB_PRESENT && hdev->smp_data &&
+	    SMP_DEV(hdev)->local_oob)
 		set_bit(SMP_FLAG_LOCAL_OOB, &smp->flags);
 
 	smp->prsp[0] = SMP_CMD_PAIRING_RSP;
-- 
2.53.0



