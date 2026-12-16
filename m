Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436221;
	b=ZO4HdUqamUNPb2qBdyY3bNpam6SpEf9zSe+xl5OWEXgNr5eZCD8FrTBJ4J87L6lJGeIY
	 EvK2tW24gp/LwdwNW3EExbEx0tvMtlg/MVxOZWJYCFNJPas0FJIsrQAosc/jBFrdi+LaC
	 aluatdKcEdn0+si82NIZB7Xh8CSVx65fX+2wxlKd9QM/egObLjjLjhKP2oo4nWwpIFUPi
	 iH7FEKn+iZWeSO+5bXGVRuQ+Bn91eVs3PEDsqX62HqM11zCgaIU2a/JTM1C97w1Lfpen8
	 Pj551A8cIGFnfhMVb+iXGF02CcEt0M5Huln6+8v7hFptjkYdi8GS5vzydTKMAKewbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXgajEgEvrfffb899HpBriKim+kZcPpqF7FLZVtLWto=;
	b=eOWuKpBqEHld2/wNalIe39coDfA3DFYehH2nWTHeoacvcS3+PWlyvPcXBhn6x5H/67D3
	 138U699u12y6YCiCehAk4GSff2FHQWZlRmRnnKPrQDi54dM+LnU6WSdoGpvxAO2xbWCah
	 tXPUTPcvqk9yO/zXP4L/Zg9vgvijE8ZdFXK6I+GkOOU6DZNJP3pADSsILD5EYhnAmxzgt
	 d3u3McCIHzLbnUSovGU/23gW2yTDiQSq2F1+p/GsgM5VOQkHpOWP4fwvM9MzGr1PWsOe5
	 fKzi1JXTz+oQcq1sz/QLazSucJgsCkfUx9UhzxsJ6+onNhbKXjQj437tyxVoxVFYfVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2vhZSpKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C628606A339;
	Wed, 16 Dec 2026 15:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2vhZSpKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3917D1F01566;
	Wed, 16 Dec 2026 15:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436220;
	bh=tXgajEgEvrfffb899HpBriKim+kZcPpqF7FLZVtLWto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2vhZSpKSZ8Ikq7Kj4fKtlYbK5CgEVAMsRugYvGMB09V9z0AnawjET7e9Bo9UlJzgS
	 5wmnt7z2DQDaj/G5NmCgOkRYOrklkewhALc1j1MAbQe2J9iTDVIc9mvSplUla0ebWA
	 zgLYhRn2OK1rwkdubqclMKgb6T1Atv3rEQknX6y8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0977/1124] wifi: nxpwifi: validate command response size against buffer length
Date: Wed, 16 Dec 2026 15:51:58 +0100
Message-ID: <20261216145407.264797707@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Tristan Madani <tristmd@gmail.com>

commit e6af8fff2c954ea19f49fefc8b016489716a9ef3 upstream.

nxpwifi_process_cmdresp() reads the firmware-provided resp->size field
and passes it to individual command handlers that use it to determine
how much data to process, but never validates it against the actual
response buffer length. A firmware response with an inflated size
field causes subsequent handlers to read past the buffer.

Add a check early in command response processing that validates the
declared response size fits within the response skb.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cmdevt.c b/drivers/net/wireless/nxp/nxpwifi/cmdevt.c
index fc1950a125b6..ebcfee8cb387 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cmdevt.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cmdevt.c
@@ -732,6 +732,20 @@ int nxpwifi_process_cmdresp(struct nxpwifi_adapter *adapter)
 	timer_delete_sync(&adapter->cmd_timer);
 	clear_bit(NXPWIFI_IS_CMD_TIMEDOUT, &adapter->work_flags);
 
+	if (le16_to_cpu(resp->size) > adapter->curr_cmd->resp_skb->len) {
+		nxpwifi_dbg(adapter, ERROR,
+			    "CMD_RESP: resp size %u exceeds buffer %u\n",
+			    le16_to_cpu(resp->size),
+			    adapter->curr_cmd->resp_skb->len);
+		if (adapter->curr_cmd->wait_q_enabled)
+			adapter->cmd_wait_q.status = -EINVAL;
+		nxpwifi_recycle_cmd_node(adapter, adapter->curr_cmd);
+		spin_lock_bh(&adapter->nxpwifi_cmd_lock);
+		adapter->curr_cmd = NULL;
+		spin_unlock_bh(&adapter->nxpwifi_cmd_lock);
+		return -EINVAL;
+	}
+
 	if (adapter->curr_cmd->cmd_flag & CMD_F_HOSTCMD) {
 		/* Copy original response back to response buffer */
 		struct nxpwifi_ds_misc_cmd *hostcmd;
-- 
2.56.1



