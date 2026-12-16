Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440943;
	b=Jzm2aQ3Pm6VzD9oJ3S3/M6KDxwGbJWg5hd5HqHdr1sBhZJIll7cTzZI7oFN7GnTL6SkP
	 qNpuG4w7g2K5QHEgUSeU8W8IS4pViMuV80n7O0jOLnOR6LimNn5fQqrRIMwVF4U6pIRHW
	 Xs0Ncx+R2/k9xWK1KwtbqYmfPSj4XRdL4ir9zi7u5kMskucoG9bGq/TSj2y32jhRUqAjg
	 cBicgVlkdDykefBp0PYp0JiC3Df6ZRxSLE+xG81FIzBADvikDcRghDmUipIgjeIqXqulr
	 z4WqDQkQgZO1uBdfE5bnflvFCz45khwQWOwopInzz7sCd3gWl+EqEkpIrpBC3M3FMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmW6tLq559eStP9y4cmiGZ0pqYsNJuAKG2MkSd3G4pM=;
	b=cM1hELj6DEzHYU8+XMqnNSR6BebPiGPj1TmD+LO5U1oc3idqGyweqbP7ljzOFDQSITeD
	 YTYnMnk/X2PSgcFwFC5rCLsv8rSXdrh05HO0C5hYpArCx8DMNJ38UBWbrJY9qxtoWATXJ
	 bt/s7Bd0xMXErMlDboGATW6jzGY/OVnPb+hILxcEUFPyE89+mVwW1eQgjvasUmz6o6PdP
	 7DKymHnSKd3sppQq7ieZlAZRWPQ2C8AQ+M2/rME8c//m7FipLA4hwu2HT8d+jjhnhEdCV
	 tzYO5Wm+hS073+0ED7m2ZPizC8zCHFLy1TA//rqU3REKH3LwYYafrkvF9LIGYQRHUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NyCebuY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31575606A31D;
	Wed, 16 Dec 2026 17:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NyCebuY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85BE21F00936;
	Wed, 16 Dec 2026 17:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440943;
	bh=vmW6tLq559eStP9y4cmiGZ0pqYsNJuAKG2MkSd3G4pM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NyCebuY+EPQnaymxkB9I/sq0uqRrwe915ccZkWzOCuhfXoS6uy7t++LsqeA43LNkN
	 4KUNAOvPHFDLTC7A9FcMxXbLFeb0aq9oiQSFUnJacRg2AIeLsUleFmtu8Liv2ozmeu
	 y9g65jXgQYzkd3u+HRT5RlQu1ih7Gh+3VG5YxQRk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weihong Guan <weihong.guan@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 248/747] Bluetooth: hci_sync: Drop the commands sk reference
Date: Wed, 16 Dec 2026 15:45:18 +0100
Message-ID: <20261216145312.566494506@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index a3309a14029fd..29e9cf0be979c 100644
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



