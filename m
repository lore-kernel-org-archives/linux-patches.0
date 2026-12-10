Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910669;
	b=LCAW7ksdOQC6f0f6mGbB4ByzOLSHOCa3miLoG4RLh2r57d/jsPlYI9F7n5UbyxWIFD6c
	 /Z1a33SuVJXEPlq4gB6WRNQY6umLBdT0E+S8PcCY6W7EpD7eJfXz41uo5trN0oad6ZhVe
	 WTDRQmveBNcPGVXRgVkUewE6ft4p7BrM9grDzAmwoFwAs9SkGQwzzD8G1hQoQplELWn3f
	 lRcj42AscChC+AtQNlQJVXIDQ1gB2as54FmPGw6u6KrCtOq2QLmc/63iGt0MZnwDHg5F8
	 kJ3qRR+p1apvvdFpp3URfpiBtPOzNdIVkOKR1uNA+1njrSc46iFCqEzUOBS1ObGe+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8HeJ0hXvlPqvXjs3U0xN6DgxE7v32pIjJJX8vFu8PHI=;
	b=ZTcz8etNaRY6Mj7UGI7oPq1YyxwpJnUjpWl6U7Q5U9iBBoNrS+6sToEtFKgXl1UKMmtf
	 JCppqmUNNyTvGGLINhQkwB/L7jXUTFAETMmcUjSX+2EDSqVxRlo/0AN/ahzh7+cvygrc4
	 ha/h40ElC1d0q3Vlpu3sUPcm1q2OnVIWpewHdSruE+giNOWXATeKQnqUQIDjA9ZP+jhXQ
	 7iCHUWnhHvWgi2Mwf8Qb6H8OMqk3C5v0M3pMkI0MpDBZfUysT7CsnzJYKxld3S/EPcoC7
	 w+3pt9xedT+OlvbKq/aSbM5ZrsbuefIZ8cHK4ka9mdB8SSkjNykxNZX/c/Z4+I/2Iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r2G7W2lK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AF7606A31A;
	Thu, 10 Dec 2026 13:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r2G7W2lK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129AC1F00936;
	Thu, 10 Dec 2026 13:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910669;
	bh=8HeJ0hXvlPqvXjs3U0xN6DgxE7v32pIjJJX8vFu8PHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r2G7W2lKuzMsbNt9EH1aQhThYRLd/P2mpoDkf41Ea8pHMsm4EDUP2I0buc8fSy7b8
	 mTO/L6yiuWJXD6zAT9reA2Zo0pBPXs1aEp7ZS1HzH2GRgAJTqzXsX/oZeO0KX3Xvjv
	 mmVSoXHvUu4DQBklc6XEFpaz+mqSN5m9y4sOqqrI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 194/509] Bluetooth: hci_event: Terminate a PA sync nobody accepts
Date: Thu, 10 Dec 2026 14:35:41 +0100
Message-ID: <20261210134028.514155393@linuxfoundation.org>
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
index 3932da760701c..331422368bc84 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6791,7 +6791,7 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 					   struct sk_buff *skb)
 {
 	struct hci_ev_le_pa_sync_established *ev = data;
-	int mask = hdev->link_mode;
+	int mask = 0;
 	__u8 flags = 0;
 	struct hci_conn *pa_sync, *conn;
 
@@ -6826,7 +6826,11 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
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



