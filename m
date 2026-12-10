Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914276;
	b=vDeRuiAH0UfjhFaldrgrvdquOO+erC67Pp9QMbFc/9HfUUIy0/tgZdHmGmN/9nQaarlG
	 xWMFnojLyYdTG9ZfwYYQXkdLayPGA5VVJH+MvH9vFGct8my8D1AyAqKJJjg4KnQnKEdTf
	 p9/CcIeQ4xaPMyMxC1ozl+zWOFPehHrCAje41ZvC7kiLw6iIAGDCEBlWP6b0bNSIpdaLS
	 SBcWUJRc/evFyTaUj1J/k1ar9eaINKBqEn+IcEhS/pqLiC3tMecG5Dpv/TdrnXDnI7G+Y
	 LjS7CeliDbT0V0IoNxrKAnhQ7VT8EaNVDb8dEMpmeXVpYtfpUyMQyyQq56CZORB0hLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EZC9vqJXzX5BfRjm//uhKKNP+K44Ay0wwXQHszxQjZw=;
	b=dolM842MZH4DkdCptgmF3nF2yJura8/XZdGcM6MP4rQ2+unZsosUNy6MKrhJ7IeGy5j3
	 bC0tzRYRlQPABXbFwIpKcD5sFMyqANGXzjZLtsTJSLSKsYs9RATUyLNH3YD3UY6u+Ikaj
	 FUcwbDIF4lj4+Nw4G2qbCo7s4/goHeR9FtQRrCQQYeso1jUT4Y6NHoThbalkPN3oejCdc
	 /ASWjtQrxCoCt8dZIcfTZ0oAQ6i0XxH0w/APeP/5SxVIDvPR08W44GqC+vjh4Wo4kAynq
	 LwqypYlUVRmIYZ0ePlP9NLsB3+cUX0qElZA5KjauwPE+bt4PAYzA+zLxfSGPxYiznig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CxlVwhdP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A89606A31A;
	Thu, 10 Dec 2026 14:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CxlVwhdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C842B1F0092B;
	Thu, 10 Dec 2026 14:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914276;
	bh=EZC9vqJXzX5BfRjm//uhKKNP+K44Ay0wwXQHszxQjZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CxlVwhdPqLcUWqU/4ZOLHAPXKWh3MT5s5NRGsQEtI3OHws+yRKzzToLXB9/PLA7Fb
	 HX87sGfGH0/vfEZt2HLf5nZm0Ae3L60Q8pQuzOGSZrKDVb5dOaB8NaUQJHLTBUP2VB
	 Jj5t3TikuY5QZVJWDj1Q+KwhX+ApojpZoMT7Dbkg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 209/592] Bluetooth: hci_event: Terminate a PA sync nobody accepts
Date: Thu, 10 Dec 2026 14:34:40 +0100
Message-ID: <20261210134037.783559233@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 4e4294c4b5a55..241535ff76c74 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6524,7 +6524,7 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 					    struct sk_buff *skb)
 {
 	struct hci_ev_le_pa_sync_established *ev = data;
-	int mask = hdev->link_mode;
+	int mask = 0;
 	__u8 flags = 0;
 	struct hci_conn *pa_sync, *conn;
 
@@ -6559,7 +6559,11 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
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



