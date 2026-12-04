Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381742;
	b=1QH/vM1vnFvkjLpdM76x/7mj46pWesuhtukQ6ggA14+Lu686nN81c+jmnPmf0ov9wbyW
	 igzw84TiNiKbnAnJQLJI76fVWdK2a1ukZtiS7bZ/gtQayF1pc4mbr1bheoBfQw0P0p3rz
	 jrhqOzPWPHrSh7GvO3kNObTT5CA3pxM7h1eQ4jOHWmGcJa/7wLjYLNLGmk7HiIbdRAsm5
	 Jnr7cQSBLxqlH8l9/s+998GtUTDPb15/u3bbvOUnlXEcqImXIrBbV4qgZfLlBW8MFByct
	 XnN1Il7LZLibGce1hZrkcKR1rXOD103+kHJ9TkxJU1h0UNE3jxIN3+32TjEDEqaxlEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PDDHCOibqrxGD4RVeY1gW6Uo4hCgxNfUQ2dPZZZhOTQ=;
	b=19WdzmXOse6C7RSP+CRN9qV60QKtOnTIaJhbNSYmecoL8/Df7oXOAk3ddUSfyI1KOLPB
	 JJmSdmM9dkshhwKOQexfVYxka1g2G4//03O8S0v3aItzutWLmoUCGK1QKCoBWJ2AjGmLZ
	 g5yjnLzYteUZcBInBy068mjfBjtwEDhfFmBWSCs6m82VIgQAbCRgZO5vd0jpNa0JtjLJw
	 lSwg6WAPzmdnakRaWvcSvaDR2eMuoAsWm4tek5UzWXnXjBFhHDRLsoDPiuMhRPcgaswig
	 m5rvBnW610trY4Au/iZd8ILvYMm11TzzgiERp6LNS8zEC7jt5FnZ3g377G70CZLHxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u75a9rmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68587606A680;
	Fri,  4 Dec 2026 10:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u75a9rmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C5A1F00897;
	Fri,  4 Dec 2026 10:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381742;
	bh=PDDHCOibqrxGD4RVeY1gW6Uo4hCgxNfUQ2dPZZZhOTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u75a9rmMRlGZqI0DlPnyuJFu0hlFdtBCAfmbvx67hKIwMwOH5I30Q2XfZ+4pz1aCe
	 ZmB7RlB22DOG4pQBxqO/v7LbrhjosLjD7clSgMGup7t1sjSN/tjGzPr5QR+6QwOLB7
	 kpptrnM12cl5DhS8ZpgifeduTEkcp+gsBS09cGmQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 155/703] Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
Date: Fri,  4 Dec 2026 19:00:54 +0900
Message-ID: <20261204100632.022811131@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit ad7c1f067df2772d73a3a34218a8f5db57ceb41c ]

hci_cc_le_set_ext_adv_enable() read num_of_sets and the set entries from
the last sent command without checking its length.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-42bcc244-62e6-4295-802c-f9a512ca49a3
Fixes: de181e887ac2 ("Bluetooth: Impmlement extended adv enable")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 094af9cec41c1..8f13af8d61b4f 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1622,14 +1622,16 @@ static u8 hci_cc_le_set_ext_adv_enable(struct hci_dev *hdev, void *data,
 	struct hci_cp_ext_adv_set *set;
 	struct adv_info *adv = NULL, *n;
 	struct hci_ev_status *rp = data;
+	size_t len;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", rp->status);
 
 	if (rp->status)
 		return rp->status;
 
-	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_SET_EXT_ADV_ENABLE);
-	if (!cp)
+	cp = hci_sent_cmd_data_len(hdev, HCI_OP_LE_SET_EXT_ADV_ENABLE, &len);
+	if (!cp || len < sizeof(*cp) ||
+	    len < sizeof(*cp) + cp->num_of_sets * sizeof(*set))
 		return rp->status;
 
 	set = (void *)cp->data;
-- 
2.53.0



