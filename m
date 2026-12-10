Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915847;
	b=WZ8QISOxI4rQ2kwbQzJA6zE27zBvcTXthdwrcmmSIorupiRA/sl4JMTLEcM1YfP9CK2h
	 7xDXggulQhjBFS8rKn6Ir4EZJ/HfYFfB9UED/kDCCRgTERr2WtMoae4tJ6m3yXDM/f90J
	 fVv0I8cxYT16fyeLnUO2qpfDzPBi6aOdKP21jleRAdP0zXl7p+bv5MOB4BldraiEsIs3R
	 LwcHBukED4RfE9xymGXNCbMznQS8L5be/vrV3A6M6Vgq3/pw/xdZ/40jjRVhOi8EZanyV
	 UXoBcbeXp3Y6jprMbDsLuTP5cDBGDI4kKOjyMfGXKIlGQwoSoCtrfutafrJuBvf4Q7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ojnUA/T8Ec85dxAIl7x4Oi3yVsrRkxbEDMxp9KrHnBA=;
	b=o+IaNvHqhSoLwKrAQnKTNhKWYfpupj5oGymlIi4BI5kA0e28W8EqrITfcVbsyp9OwOeH
	 UuK7eIBxI7WvI3VU4te1Wrbk703ZiFmphaf3/NnthTBCQzPx1mwRyD4lE4rzXNs/CJalY
	 75Fv3U6VoMhV0VlxtXnggEK75+dJeS2IZmlm2j78ONGFyv5XhohV+DjExUVVweN46AVKY
	 h5fbUCf6kUFCZrDQPQPzdAd+CPpfoYBZ2+EJYSFTGEVN7GNcPvO45W1q7Xge1nO5YAW/h
	 mhO+yeseaIi5jmhiY+cSZ5oQh0N1oiIeDY04tErgA2q7Z3F+g/KusIyMuMK6U7yWctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kUteFVie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76220606A682;
	Thu, 10 Dec 2026 15:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kUteFVie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C75521F00A14;
	Thu, 10 Dec 2026 15:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915847;
	bh=ojnUA/T8Ec85dxAIl7x4Oi3yVsrRkxbEDMxp9KrHnBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kUteFVie4jtkdiUIZdv7hv5s7PREU2zq6UTrvN9/FLIFh2t3OY6cdGjnlWm6AAXki
	 AcJtXpOCXWYdpI26qZbVXmdXw0PSKS2qxQck4kJwPC+4311iGSpy3d1QtCM/ErDcZh
	 UC0tP6OJ66y8KN4A+9HE82qYatBoyKSFzL7xbLYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 174/502] Bluetooth: hci_event: Terminate a PA sync nobody accepts
Date: Thu, 10 Dec 2026 14:35:22 +0100
Message-ID: <20261210134027.815905722@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index d73077d68bc28..6bfd795e2baf9 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6456,7 +6456,7 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 					    struct sk_buff *skb)
 {
 	struct hci_ev_le_pa_sync_established *ev = data;
-	int mask = hdev->link_mode;
+	int mask = 0;
 	__u8 flags = 0;
 	struct hci_conn *pa_sync;
 
@@ -6469,7 +6469,11 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 
 	mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, BIS_LINK, &flags);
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



