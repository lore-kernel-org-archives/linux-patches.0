Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379457;
	b=14UCcZK50hIAyq+c8RlnlnidFgcTNABeVKpsCW6xmMeT9GA3PVYAGRS1y6gvrggEsbez
	 uReHrhLv9oakKomFXMasrylGEtCpD9B+VpeGPCgEKoP0rhMy/AF70n/Sn6ZIiaLK5GhC8
	 F9ob8Cf9+Zh54q8L8ndRYfnWt7DSH1J7bapDi4iNXdmcEqvc94Ljx1kVPkxo30DAVKIVb
	 EPfNBQNdTLA9GSGLI7/Ufs+/gUcvnwrUf3WlQNzXCIefFj6p+p+zBJkLdYjlXDsqoKmUz
	 LlvnzlD+y9ZEezpigDEe7XVPv/o60qvqami5DyxNYZLVvttniUoSOYaP35Be57sw70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92HLJJz23r1bVjQFrobWd3B5xM+kyMhTtPn3KWgDZS4=;
	b=tkoNnIM/gu+qpiVf6Rfliu//NNsHnHWkMSAjMzi5WmdGrIFLU/Wu1jV+5O2O4EjMG2jh
	 /5NzoodPb/uk4WnDQS9KJXD9FzFtghVHxkK4GhMzZv3jWGklutGItGW/PJVBLku+C1WGL
	 /9AUhNx+5GNZ2q0u4k6Xp76bwaCa9TOZJ7v/JaLF2kkIR3g0Nt8+yH5deF63Jt29j8kyU
	 w9pldhDxt75ZWNBgUOUsH4YGDNrsUzojnRKGOuaaOi4SvCLVuxCh0qWKx+GeFYFVCQavM
	 p4u7gH29NFAgaCQyx9+U+XzUDHbAQmdUwqJHHheu2UyQT5o/988G4KwVBowZPGsoc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vdc+G2ID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2486606A32C;
	Fri,  4 Dec 2026 10:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vdc+G2ID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79941F000CE;
	Fri,  4 Dec 2026 10:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379457;
	bh=92HLJJz23r1bVjQFrobWd3B5xM+kyMhTtPn3KWgDZS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vdc+G2IDLni8Xll5XNb2oRhZFy6VkgFizP9YFn3De4bPan2OkVrwsZM+UJ7vxKvft
	 HOSCzudvoAhYnxH3qGZJFN3HiP0i+4j+6dkXkKohXFmT81CmZ6CRXkuaGM20me7DjI
	 z9T2t37YGepGKptMwETAsyToT3ddiSrpuqiIt30c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Petr Vaganov <petrvaganoff@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 036/555] Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet
Date: Fri,  4 Dec 2026 19:01:19 +0900
Message-ID: <20261204100606.938573898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 1ad2ea661e908..d2fcccdf482e0 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3931,18 +3931,22 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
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
 
@@ -3960,6 +3964,7 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 				       handle);
 	}
 
+drop:
 	kfree_skb(skb);
 }
 
-- 
2.53.0



