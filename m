Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911266;
	b=EKq8o/5kL1PCaMLxtW7GsI9uTJzK9l/tbTbcy3sL0ejSA8q01/ty1e2hAMNn+4PCBVn1
	 xIlAYTOzR4ZvrbmUn3PiCj3OiMDHrB3GG6MtOefCPtVxTtMbkXSIAe6D2xIk8xwUonIbR
	 TvRCOscAKCDUFyKAxBX5XZ7EezH1QnPIlkCZuvLOGOwnMvuVRSRtcD/1H7TeU/L8/FHxm
	 Al/PrVcjzdaodz3w88xmSoJWa3ZACG+1oF36d/ptQsiiiDKd4YTxoBNRA00gp5089cMJA
	 N6CgoJeRvfqPIG7GENQL3QLzJiUc3dZ1RfDkouVR8mETdsuOlrIWzOi1HOD1azv+49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nDJ/GBZDVkyffGIaWylEvmesCBD5Ui0PZ6ezU4g0+Aw=;
	b=olxQbh8KZbEbHIXAFxVR9zwKigUDN5YsHuTlzHYYkBybKFSeoR+LaYOhtC4YBh3++6O1
	 mh/H4mAGMJVAy3V7Qs7y6s4B/2NHa1J6SJv2vxtxfLcuHSyiHVSLGo3YQwQ5J21eCchT+
	 rp6dqrTUb8JXsfeC+F+3NygoToVOls5MbBdCA4T09wHRImVc9AlKmgrvx9XbSGBrrFqvX
	 bkSu1+8x8x99I7vt5IHhj6unlpBxQ7iBCPWDJQ9w1ts3cl3DsqLtm4+S6HgUWyTbdRVld
	 6ieg1N50YObZJnBsRUEaz0SAMho3YQKGSVmti9w9yeVtKwmy4VDDrLToYZ3WpRVJ4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WCgak7Qm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D9B606A325;
	Thu, 10 Dec 2026 14:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WCgak7Qm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DE91F0092B;
	Thu, 10 Dec 2026 14:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911266;
	bh=nDJ/GBZDVkyffGIaWylEvmesCBD5Ui0PZ6ezU4g0+Aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCgak7QmPVO+W7iZFnc5VJ9/yk2+4971Pxfuo8djTOBYWyrF7GM73CwcTG8JX2TLf
	 yikYfxXR/sj5IKrxCPx5g4tz15zO2Mx0393OngN55AcnoNh3oTUig04TKKVkXoOiQf
	 6yiAgQnyVlseJoeGck750NoHM49/ez/TLo5dRQOM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Srh P." <sprystaiko@gmail.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 368/509] firewire: core: fix use-after-free in build_tree() error path
Date: Thu, 10 Dec 2026 14:38:35 +0100
Message-ID: <20261210134033.109615663@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[ Upstream commit dc6e8c0b700a8ffc7b1fd5731c8fe8e6727ebc0e ]

The error path of build_tree() calls free_fw_node() from inside
for_each_fw_node(). free_fw_node() calls kfree() while for_each_fw_node()
is still iterating over the nodes. This results in a use-after-free when
for_each_fw_node() accesses the freed node after the callback returns.

Instead of kfree(), drop the reference acquired by fw_node_create() with
fw_node_put(). This allows the final fw_node_put() in for_each_fw_node()
to release the node safely.

Fixes: 05bfb1327dc5 ("firewire: core: fix memory leak in error path of build_tree()")
Reported-by: Srh P. <sprystaiko@gmail.com>
Suggested-by: Srh P. <sprystaiko@gmail.com>
Link: https://patch.msgid.link/20261205063309.57838-1-o-takashi@sakamocchi.jp
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firewire/core-topology.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index ee6b54f89859e..b3bea653f7737 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -96,7 +96,7 @@ static void for_each_fw_node(struct fw_card *card, struct fw_node *root,
 
 static void free_fw_node(struct fw_card *card, struct fw_node *node, struct fw_node *parent)
 {
-	kfree(node);
+	fw_node_put(node);
 }
 
 /*
-- 
2.53.0



