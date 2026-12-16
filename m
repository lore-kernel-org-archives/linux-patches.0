Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438161;
	b=t48pcyCCKFgAMj6H2toK/MjRD/A9e9mAy6I8sSJsKXOJEQO4RcDHVY6MXqgJHuaZMsxJ
	 SgVMcR66mSgPEPpW2NXpx8zBexLg71ozmbvc+gZQRnWhtFgV76tGEbhz94sAiPqL4tooD
	 BAWEPWdsxgLwYSMsNZyvVVQcBs+J/BwqmNYTBSpT2CU/XgiQvnk0pp6Nk/ILGkSANtyVq
	 2hmtoVSHZysg14x1YW8zOoH4MmyG7toS9Wzu1pSeJY6FAXCTG65kvX9+UqDQXaJ3xeHd0
	 pbng32VTtxEBT8/qzXfn27V58OwxrP4mM98JQMalY4+0veucYPrKlANQonAWSi5nZ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLL66RU2mgZl0Dr7r3um+pWL4Y056dog39Dg1LV8Dr4=;
	b=PMGqrWRLIl2TDRNRf3yJP32j+hjbLbNpOjou+yaqqPhGLHX/idMUfTfJxHM2CZkY3j/i
	 HmFeqgMvIY+6ReIcoyv3ROlD96aOifWx9u2X+W+JwOMscB823zGOTzrlS0f9TLCVR5/+7
	 3VOK2MEXRdQI0DIM5PXMiWdMfGJ2uHwkza5c9+hB1PijrGFJ9a0GzSl6+V03QJbvXrbgs
	 1jKMnNo4Bzz2BpvsvsXXB5sKPzdCpvIL21ftpwq+9A1sraUGM5XLvGarVEu9HJ9eJQPmq
	 1j32jdOBFSs/dxRbXintpr9oKDQTF0Zm1nS9qYVPjkb686me1QAOJ7RpS1CL8Ix4gLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zurxf2+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB12C606A321;
	Wed, 16 Dec 2026 16:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zurxf2+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E391F00936;
	Wed, 16 Dec 2026 16:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438161;
	bh=OLL66RU2mgZl0Dr7r3um+pWL4Y056dog39Dg1LV8Dr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zurxf2+5zKWbhJ/2APMREFfUUpcn86mbgz6HC8v+Hyuce/45toIxHTUR+mqs7dCYm
	 x5+jEQtqp1jsuty51x9d7pwJKCnuRkQVJY1t6KglPft+P3y8tSb9jyjxOOqfNzJX8d
	 1lHMogo+5RI+2i870fYoecB8vkBvnlB+CfvHYisA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weihong Guan <weihong.guan@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 244/986] Bluetooth: hci_sync: Drop the commands sk reference
Date: Wed, 16 Dec 2026 15:41:43 +0100
Message-ID: <20261216145335.266051411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Weihong Guan <weihong.guan@gmail.com>

[ Upstream commit f3183d7ad10120437bcc3f4a751cd256ba69793f ]

hci_cmd_sync_alloc() takes a reference on the sk a command is sent for
(sock_hold()), and hci_cmd_sync_complete() means to drop it, but looks
for the sk in the response skb, which never carries one. The reference
is never dropped: every command sent with an sk leaks it, and with it
the sk and a reference on the bluetooth module.

The commands sent with an sk are LE Remove Advertising Set and LE
Clear Advertising Sets, for MGMT's Remove Advertising and the instance
removals, and Read Local OOB (Extended) Data. After each, the module's
refcnt stays one higher with no socket left open, and the module can't
be unloaded until a reboot.

Drop the reference from the request command, hdev->req_skb, before
freeing it.

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index c3972382ed041..d77c5fbefd548 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -31,21 +31,23 @@ static void hci_cmd_sync_complete(struct hci_dev *hdev, u8 result, u16 opcode,
 	hdev->req_result = result;
 	WRITE_ONCE(hdev->req_status, HCI_REQ_DONE);
 
-	/* Free the request command so it is not used as response */
+	/* Free the request command so it is not used as response, and drop
+	 * the reference hci_cmd_sync_alloc() took on its sk, if set: the
+	 * response skb doesn't carry it.
+	 */
 	hci_dev_lock(hdev);
-	kfree_skb(hdev->req_skb);
-	hdev->req_skb = NULL;
-	hci_dev_unlock(hdev);
-
-	if (skb) {
-		struct sock *sk = hci_skb_sk(skb);
+	if (hdev->req_skb) {
+		struct sock *sk = hci_skb_sk(hdev->req_skb);
 
-		/* Drop sk reference if set */
 		if (sk)
 			sock_put(sk);
+	}
+	kfree_skb(hdev->req_skb);
+	hdev->req_skb = NULL;
+	hci_dev_unlock(hdev);
 
+	if (skb)
 		hdev->req_rsp = skb_get(skb);
-	}
 
 	wake_up_interruptible(&hdev->req_wait_q);
 }
-- 
2.53.0



