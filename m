Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385875;
	b=4VkyPvs0CJqVXxkDI04+6J/qCtseqVWB+ARPhN/RHZAcml6rDI8Tbikt//pnOMrEU3Zh
	 YQaTv6piGsQH5cN1dRZHS2XODO+LTRQTO8V/0OGl3qE31b9RdNzPe/QW+5EKe4r+QM/O/
	 iBw50YMNg4ZokIYTRsn9nbuFwPG49X/Yh4buwZAn+D4QxYYUOTBvlJmRFKBg+GgjRafzQ
	 P88rhte8FsIMIGcLquiUPYMxdk5ckJVpnBVFk8NrfROne28bd0qQdgWJ5OQnaPoWMd+Ha
	 QasgTKUdGmHKWTq+KOT6V7wF3XlSOkg9pzEC74V8CV78sIJdYun9gMYku6oJFlHTeyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AVtXtaAMvo74trUDU/Dr7zemR9Bn4hdKzp4k/dZKc/4=;
	b=cT9Y1pV5lC4V9qIXPrl9tVqO/wfzA1zpN1iPbcPiAolEZKfaTES9jWh3NOBlW7003i4L
	 gPbGNxek2ya6ntS/3yOifRaaHQnFa+XKy82D5YJLFHU/cHHDQw7b4qteymhrZXdwEMXid
	 3f4rChKscfCzeEUBlygHffK20ro/Se6tGYITaeQ8hfE7Aq5chdr/bZje41UwkE/QeWj/m
	 GBMCpmvflwIJfgVxu55+Jj/vFeLyjsrn6z/SLcS+dolopjtepPWWjLbjsSwCbEKFAgx/h
	 NcCKrp8pq3vYE1SEsD1VZAqupdY9mvp+ICHchQ54Ol3RoiUDl/jQ8GxpeDdSOu5eaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sI1nvGKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6541B606A322;
	Fri,  4 Dec 2026 12:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sI1nvGKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E121F000C2;
	Fri,  4 Dec 2026 12:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385875;
	bh=AVtXtaAMvo74trUDU/Dr7zemR9Bn4hdKzp4k/dZKc/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sI1nvGKMK/JWz2R+FIE97I291axASvhkRxJCeWARvCEqzgwFC8uMzKFqZUgTWIEF9
	 +wCjAtAOKxOhdGxYnADntdh4e3E3RoqbnJQ21KUxPQqN6MPpjn39gQaxCd8hFa3YUl
	 N+HMTEZMonq+0+J3dcFCykwINA4xS/fVkQn4chGk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Petr Vaganov <petrvaganoff@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0730/1167] Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet
Date: Fri,  4 Dec 2026 19:02:37 +0900
Message-ID: <20261204100721.091065786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

commit 59437cbb5781227567dec226aaa88c66a09ccc5a upstream.

This fixes not checking if skb really contains an SCO header otherwise
the code may attempt to access some uninitilized/invalid memory past the
valid skb->data.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ Petr: add Fixes tag ]
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_core.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 4c2289103ff92..9d1946e877315 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3880,18 +3880,22 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 /* SCO data packet */
 static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_sco_hdr *hdr = (void *) skb->data;
+	struct hci_sco_hdr *hdr;
 	struct hci_conn *conn;
 	__u16 handle, flags;
 
-	skb_pull(skb, HCI_SCO_HDR_SIZE);
+	hdr = skb_pull_data(skb, sizeof(*hdr));
+	if (!hdr) {
+		bt_dev_err(hdev, "SCO packet too small");
+		goto drop;
+	}
 
 	handle = __le16_to_cpu(hdr->handle);
 	flags  = hci_flags(handle);
 	handle = hci_handle(handle);
 
-	BT_DBG("%s len %d handle 0x%4.4x flags 0x%4.4x", hdev->name, skb->len,
-	       handle, flags);
+	bt_dev_dbg(hdev, "len %d handle 0x%4.4x flags 0x%4.4x", skb->len,
+		   handle, flags);
 
 	hdev->stat.sco_rx++;
 
@@ -3909,6 +3913,7 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 				       handle);
 	}
 
+drop:
 	kfree_skb(skb);
 }
 
-- 
2.53.0



