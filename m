Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380039;
	b=Sh3wxkDWGsE22yjj5yI1PEmlNVsGMjJCCMUJfg5eiCVMw4krrVZT/g+LWdDFeDP3wwoG
	 puwYPQW+bWm5lexj2JeN1ZwUH4sbY1KxWH8F55OKIvcOLCiRTIrsZWAqxsabRLDOa3llD
	 z7e5ooEp9Li8nXDY6Tev98ErRJpDN6gS4FC8B3tRi+htibEU/uC5Fm0zNEoxbqXI/7InF
	 Sn4KgCzaribt24bngxOY6mvImi8ZQnpg2D4dQ35uzRO7SwAVJ19xj4C/RAFpObWb3Zrmd
	 eT7rA46Y7tLvVy+09U6cMSfbJZo0AxK3IjfB0mCsD2o4X1L6veAt6AvE6UfzyCEchQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kZ3mORQRH19tADz8qmSitlxqXZM/yd+BENPWo/XZqqY=;
	b=14a+5OcshgsP4QtaYm1rqJtkP5ilWMpC6TPbpamgC7osPfuDgkXYMunD5tfwH/sxiMhv
	 hOGhx5n/d4Ooe+3w3jsePCd7PDxXZKxQGg+aMEmMx8hoNDm9N71sEt2ZszP9E7PYLqujv
	 GNCCpEx8JyoP1H02cLd5fLuRWcmrn6KQLs15cJm1BErSFjGKM8jbigARJTe41GbX0OC4q
	 Fr/qFd1GVbwoBiXglN4CcFyNofx4LTOBRjRVUbrzmNFiKincEsWV8dAxOhWbFHYjufwfl
	 wxOrwEJ1s0qonz8/48BXkPz2nQdfi+udVC034qRXMpoUCaYJMRZVTVe7lpZG1f2kkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QIJxTq8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CE1606A333;
	Fri,  4 Dec 2026 10:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QIJxTq8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3651F00897;
	Fri,  4 Dec 2026 10:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380039;
	bh=kZ3mORQRH19tADz8qmSitlxqXZM/yd+BENPWo/XZqqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QIJxTq8EkBmPS+ux1uS6XYX8umwHbZBJQj6LDPdrs+k8FsSIz30QEa1OkE7dABhV8
	 kEFUF+jVKrc33Tj1sVRizLNEF1PISpYN6BEsCfJ1qBU8/W8nEMWtUUKmKx1OXjWiVY
	 KLtsWm/DqFXdOlwgC5ufL6HiTyFdCXri3msAmrDc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 102/742] Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
Date: Fri,  4 Dec 2026 18:59:26 +0900
Message-ID: <20261204100637.844272559@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 91e3c2ad3898c..6450f8f5a5ab8 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1671,14 +1671,16 @@ static u8 hci_cc_le_set_ext_adv_enable(struct hci_dev *hdev, void *data,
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



