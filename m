Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386208;
	b=I+LQ8pxQThq1y6rXneA5KI7pD37TRPgY56Ocr6ddvr4VMLDBIAk/0g+3Q1hbzClGIk8/
	 F7XwfKNSm1qS9UpLHgrn69negMKB8ANtKGhHF5IxqZBS6DvYMKDg6ijYzvpFo4I5243J2
	 oQ8z25AQfPoPDDkvd/UZAW8zxLNONGIWj0rxDnXayL3es1klPNR7t13Vu6ccBKbJvPS3n
	 IqAjqcrEgNV0NiNC5pu/Vjwdtq3V3AgGpuizOvG95+JNn/d6PB7AUwi5AzA7lEl0qWoEP
	 gvqivPMWt+RCEuPDtSj3efAh382iHBb9JsBECdAmi9nyJlrvyF+sezhg495s7x70Cuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Do0IGbhoaYA1P5W1an0yIWyK4lhDcu7tsM81/6xI0DQ=;
	b=TaPhhxwiQnJdJ6tOeUXi5rBoHWNBi5vx6F49zVQAHCp81GrloRQkyBNDiH0oyr9k5o2E
	 4QIMYY3fKQZOaTBQB1p6CYoWw6x4nE9d6xfOlpk/TqYnRi+mqNUHfv0GsVjrUhPBiSbyd
	 ZLsurUUEzv5UpB/bc6Q00NI12X4cRRxUZl0IsowvEIjltT+XlHlVBORmufmFFp5YpIHXF
	 +PNAmQaWFsrbHxRPesea7qiIdRqR8pS8Sru8g8VkwwgveBeQXnDe24cY+Kn3um2TIDOLO
	 5s1H3+JR5LtxAXTeLHCYwilJBoAdvGeZMWWEm9cWPwu9NgSWHOhWZmVXp8jhPplZKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V8amRJ2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DC5606A322;
	Fri,  4 Dec 2026 12:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V8amRJ2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DCD1F000CE;
	Fri,  4 Dec 2026 12:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386208;
	bh=Do0IGbhoaYA1P5W1an0yIWyK4lhDcu7tsM81/6xI0DQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V8amRJ2U9si8NoSj5Nua1/01XspZZ/qUNWw+IOD1gZJ0jtPlWRfm9pby4tibVgVeT
	 Nq0ScL17uEK7WJc7dqQ8QoCWkmRuXRCitK9VU2yKzw9wd5y87k5UsJG4wdn9WEd1aV
	 Dwf/PB5KVUJWboizm4YQSkHbfMONA4rmdrWkV4W0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0871/1167] Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
Date: Fri,  4 Dec 2026 19:04:58 +0900
Message-ID: <20261204100724.831993231@linuxfoundation.org>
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
index f9763f73d4ae4..d73077d68bc28 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1587,14 +1587,16 @@ static u8 hci_cc_le_set_ext_adv_enable(struct hci_dev *hdev, void *data,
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



