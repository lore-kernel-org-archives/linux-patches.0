Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384344;
	b=AGbOAfvRr9S1M2XNJCAq7pMdnW2T3gT8EcmtTU9X/GyEpjH62/VslVdbqh7HlcaPzykv
	 NQ2f/YCvNMp2+IGqbHmPHIMk9KfMipALXmnaXoZBLvdcwXshcSROqHcf8YFQIIjxfaSvn
	 z/2UZ2W8D0wwPEsHtqYXSUE/v9jexuigKMdO2SgxBL7S4M1MMhuWrWaOizfvlyiJT8qTY
	 EOWreQoraOfzU2qeX58EKkZBBZL2GMd62felHJv6otZ6Ahzh+L3SbQ5mQYSZ88nRbJ7dq
	 XpG5axEDoX057NILioyCijFHW/dVw8HPkiJfLIVYEspB6cEXbwyt7xZpsbUg5E+j7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zPYCTdFM8GfCDPajeId+MKoks1g25JOoDaMvNiqKXrI=;
	b=q49Wd9ZL7RsAxMiu+GWmMGTNq5hV+7e/TodobPenStno2poDBzp70jJTaJ1VVrDvvlRq
	 t1lL+8wykBxONTIih6qsti7ySz1WZg4xmPugSd/evQqiV6oZLlHYBd1O1LS9FlzUQD7ML
	 hr0ezjaTZXO4R9FtBp7mWLRMauLbubF1ejIauCGMbXA1xhVDj4kxpUeYZn2PjtalwI7ko
	 ydpdyrVWgPNcQGw0vs2H8Zm/nVItJB01eOFur9dVlIyWT0DfmjM66Ipbz9+NDErm+TiTy
	 v8akcIGSUyjZCNhrrx8f1SkzZ5seqYAkZzAhDHBYRdPtyyOugEZJgy9szrSdZhm84kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mez2Wy4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE17606A322;
	Fri,  4 Dec 2026 11:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mez2Wy4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575BE1F000C2;
	Fri,  4 Dec 2026 11:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384344;
	bh=zPYCTdFM8GfCDPajeId+MKoks1g25JOoDaMvNiqKXrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mez2Wy4n+tWCixL6SM0gacrNPbjZN4rCCFyX1UeEel/OLdtBX6LEw7EjGigbyOViO
	 XMjdsip+iJuFlx70v8XsPmmKfeo4iqTq4DSNBOMxbuwJ1Wlbiu2KitgKEVGcv7gIZO
	 CXQK97MoRKxjSSIAfVUMdJRizjZTYNt7GoMKHfNo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Binbin Deng <18983559317@163.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0113/1167] Bluetooth: hci_core: Initialize link key before publication
Date: Fri,  4 Dec 2026 18:52:20 +0900
Message-ID: <20261204100705.038028095@linuxfoundation.org>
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

From: Binbin Deng <18983559317@163.com>

[ Upstream commit ae9c8df1ffb84560ac01cbdc26cfb19027f4d25f ]

hci_add_link_key() allocates a new link key with kzalloc(), inserts it into
hdev->link_keys with list_add_rcu(), and only then initializes its address,
value, type, and PIN length.  RCU readers such as hci_find_link_key()
and the debugfs link_keys_show() do not take hci_dev_lock, so they can
traverse the new entry during that initialization window and observe
a zero or partially initialized key.

This can be triggered by racing a link-key update with another CPU looking
up or dumping keys.  In particular, userspace can issue
MGMT_OP_LOAD_LINK_KEYS while another process reads the corresponding
debugfs file.

Complete all fields of a newly allocated key before publishing it with
list_add_rcu().  Existing keys remain visible and keep their current
in-place update behavior.

Found during a static-analysis-assisted audit: candidate sites were
surfaced by a Coccinelle rule, and the reader/writer paths were
confirmed by LLM-assisted (GLM-5.3) code inspection.  The issue was
not observed at runtime; it is identified by code inspection only.

Fixes: 0378b5977013 ("Bluetooth: Convert link keys list to use RCU")
Signed-off-by: Binbin Deng <18983559317@163.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index d8e95cd09d091..e344085aa5f7e 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1284,7 +1284,6 @@ struct link_key *hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 		key = kzalloc(sizeof(*key), GFP_KERNEL);
 		if (!key)
 			return NULL;
-		list_add_rcu(&key->list, &hdev->link_keys);
 	}
 
 	BT_DBG("%s key for %pMR type %u", hdev->name, bdaddr, type);
@@ -1308,6 +1307,9 @@ struct link_key *hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 	else
 		key->type = type;
 
+	if (!old_key)
+		list_add_rcu(&key->list, &hdev->link_keys);
+
 	if (persistent)
 		*persistent = hci_persistent_key(hdev, conn, type,
 						 old_key_type);
-- 
2.53.0



