Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912069;
	b=UOmFu8BlT/nN8Dxb89WsbNQmLDbF5RBGBTHAHkn6L1n+vBMtjrlqxLtMaZT8He1lfMeq
	 s98RHD9woaeO9eu5pvQfJ9UhYx0zobUV227nSC5lMPd+rl7xN7hCRwtYuAgJYZuTxlqAy
	 cvAetXQ/iTW39dZ13/o56YqrtoHExVrvsUE/3MRiDPjaU8l+rEnBE9GTpYuiku8T4SnXe
	 bswv6vnquMlxeyzCgZNSxyQ8XDuQpjjYjGwLuD4mO98r0pKekR7fp3m7i65BmUF37T5LE
	 Wjod8UCLcl5c6RP7IBih3GxJUFLzMbAYc99UVfA7FWByMhCDwFIqP/R3fNRVvXOIDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=315qjOKLMimQGxJ1w//wLRxaHX8GvdfgotpirG6t2T8=;
	b=yMbvki2ySqBOnYydWgojqGhAPXH4oEMbUkKucxw2sjGD7O1qQiidWUlbNEQOkjeYWkil
	 FWEniUvlV0XmxNHWsyvvsOkRV1hCVAwEyS3sEr9rRmXzoVhFbKzVGQtRt84CV3kSpq1nr
	 fAY2yy3DSwFQjiQow07l15mAqcaUbLTu+vqXOpEu5WiuweB22xsxefGkYGg786Pt+akpJ
	 AfryjTKaPA3oTyf3wFuX87ThICr6RvGDdPWmuWQdmV8DX35e+40hTX64oI/aZkameU3Oh
	 KpqtSXmNvvfyiyLG+kU24uDhQBUksA38LO9RzUoxmIjk9HSKgEvcAJ06xdEiEeQWLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oEdNl3R7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EA3606A31A;
	Thu, 10 Dec 2026 14:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oEdNl3R7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92DA1F00936;
	Thu, 10 Dec 2026 14:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912069;
	bh=315qjOKLMimQGxJ1w//wLRxaHX8GvdfgotpirG6t2T8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oEdNl3R7fnIaahtsQab4y79HPWtf+3wVe5ELV1xNyXRCGHaXb9DLIFgKnNf2Cu+sG
	 BD1bT2WNl6ENOXY/Pdj7J7e9JBwlUXEV0JPxLkJpfCOpSmUXaZbq0HqdwBqG8viWwJ
	 lPN+Wi21weX64/RaxFXVKhj3dtErhV9N/vUnoIU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 181/588] Bluetooth: hci_event: Terminate a PA sync nobody accepts
Date: Thu, 10 Dec 2026 14:34:13 +0100
Message-ID: <20261210134036.773953231@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit 4d4a9dd600dfdb958465771cdcc6e470f7363c37 ]

The accept mask of hci_le_pa_sync_established_evt() starts from
hdev->link_mode, which has HCI_LM_ACCEPT set by default, so a PA sync no
ISO socket accepted is never terminated. This happens when the listening
socket closes while the sync is pending. Every later sync to that source
then fails until it stops advertising:

    < LE Periodic Advertising Create Sync  50:1E:2D:A1:5F:1C
      (listening socket closed)
    > LE Periodic Advertising Sync Established  Status: Success
      (no LE Periodic Advertising Terminate Sync)
    < LE Periodic Advertising Create Sync  50:1E:2D:A1:5F:1C
    > Command Status  ACL Connection Already Exists (0x0b)

Only ISO can accept a PA sync, so start from 0 and let
hci_proto_connect_ind() decide. Terminate only an established sync. A
failed sync has no handle, so the handle in its event means nothing and
can be the handle of another sync. The NXP IW612 Bluetooth chip, for
example, reports a cancelled create with handle 0.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 0a3cc6d0924ec..90c2f769b51ab 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6609,7 +6609,7 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 					   struct sk_buff *skb)
 {
 	struct hci_ev_le_pa_sync_established *ev = data;
-	int mask = hdev->link_mode;
+	int mask = 0;
 	__u8 flags = 0;
 	struct hci_conn *pa_sync, *conn;
 
@@ -6644,7 +6644,11 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 	mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, PA_LINK,
 				      &flags);
 	if (!(mask & HCI_LM_ACCEPT)) {
-		hci_le_pa_term_sync(hdev, ev->handle);
+		/* A failed sync has no handle, the one in the event may be
+		 * another sync's.
+		 */
+		if (!ev->status)
+			hci_le_pa_term_sync(hdev, ev->handle);
 		goto unlock;
 	}
 
-- 
2.53.0



