Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433577;
	b=mJAf2dw+x4394y1GFbXgnG8fz7oT7uBrgbx0N/scs/Q2r+cVZNIUhNzQf+ToZ4+IDCJP
	 SO084qBhYW2g+yRaM9RwoCzVvPKzagqbk+c/FXzpqE8sY9ERXepxJ/SFFESyBc/vORKM0
	 ckBAs0RlsXf8PoGsQTW4IVyKFIZpTecdLEyqjcwcmSrN94jrIGdhum2ILRbjKdb9Ysnq+
	 GFaqpOaDXd59ekJU5IsWtDXSGOgTwbbmE55DfpEJkKHxTyqTE89n3BPw/SnMgBvyTCAYz
	 AroyaIMD5yuble1IHXWcnVNdTbkQ4hRx0/A68vv1RSgVnO8LSK4SkDegHjQr5WJlDzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bhBjc/cq7FHoZscd2CuogsyxxKmhtW9Y+b8NhZOPViQ=;
	b=jgkpO+mgiZvrY/PsvZoYe+awObpopceUZXtTjPDooxjCYRfUgDr6z7qT5yCjwYRNpu7Y
	 wmWzv1B4OuM6X+EFK2IC9Nzuuaa3sAPCPmv3Eacj+SbMC1yElocR4RG+DK8k2FPd7A+uU
	 ukRcVpScpW9W64YRcPt7RM0vymZi5U1UnspCUeThWyTZJo1aTHXwTcWiHY1Y+Uulur+1u
	 gdlGhu1ENqQ0rwVWJUFOhswfcwNNqxcVhejpD0V8kEbbB3ZBPUNv6m//QD1C7AD+lb28u
	 53vDQT2Elt9g0nzz6DwgFAE0GwN9bcxzSR2xerLePBIRudDOSwQY/Z+J6AodUPENY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mJAj25sG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDF4606A31D;
	Wed, 16 Dec 2026 15:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mJAj25sG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408CB1F01562;
	Wed, 16 Dec 2026 15:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433576;
	bh=bhBjc/cq7FHoZscd2CuogsyxxKmhtW9Y+b8NhZOPViQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mJAj25sGYwkquPP2Gridla045+Nz18DuH2oxsCj8igPz7fF8MlOabzJ/45OWJsPTs
	 GW9KwBepZDWBiLWiOI18WkDkB3fPoD+Kt2BiV8ku9pd2hYGIk9VgXDhAl9bk9WnVIj
	 u5CCAnTQtISNYFbLJpRjYa+YVN2dx9BLjtyxfXdk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weihong Guan <weihong.guan@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0255/1124] Bluetooth: hci_sync: Drop the commands sk reference
Date: Wed, 16 Dec 2026 15:39:56 +0100
Message-ID: <20261216145348.864795837@linuxfoundation.org>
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
index a53f604259b86..09f40580580fd 100644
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



