Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917422;
	b=TfMvKKvK2V9PhHwFvtws5qkQoMG6PXGhS/Tt5M3eSgxaSA4HeE8AYX7yFU/xytRtIUFM
	 eBK8PsSirxpdAypgmv1M+kmgP+e2UW3OkhKyGNAP/3eGluTdSb3uKn5+KT6o5vDC6h3XZ
	 /Q70wKRMTpz1wSs05e9v2gSFzVqaGXLSbiAZ+A5LWLipzfMQJ7fNaf4UyRXDkqsTz6am4
	 k69FswifguGzmhduTMKBRR/jcGYar9oRltOEfIy+PV/RhXhiiHVkanKZU07QHYnvbz4zc
	 Jd1ja7PWLQn2TqyGRpDy/cSS/2wgNrzWd+8H/2/OegH47hZfN/FgwndKNtIfQ5jEL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QbJlPjW4fueUxZdu/utH5WyDYAOJ1NVbyOHjJ51/y34=;
	b=lNBSU0uMne2lrL3elZ39S37LsCoc9behMkvwet18f3m2M6KsCohs2q4mSsKPTMJIBnXV
	 yrUxTlXKlnRKJzCibku1MGalWM9ViNkMNoES4Z8ddb9iATlUCKIfvxlcGcKWft8aEly8r
	 wRJ0H/Fofln/dtN0eZZkycabBsVfAco8G/g0FFev7eE4O0Padn/4OqXW2eHx9qPdr4qXs
	 XMeJpWVWUutLaIig0BDj9DTiaB+7c7zIMW5ofGX0r4rH30XKm8bpajm+J1PEECu4VmMTG
	 cn2VnmDB5S3XGpxaqm0t/A8/PHNMaYpfU8LNTDIY4o5pvSmKcgdXFtw/yWuJgGG18Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OSg2sf5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A261606A31D;
	Thu, 10 Dec 2026 15:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OSg2sf5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EFE41F00936;
	Thu, 10 Dec 2026 15:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917422;
	bh=QbJlPjW4fueUxZdu/utH5WyDYAOJ1NVbyOHjJ51/y34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OSg2sf5gnr3CQi2Yz20ObRBNLbKIojwYg1/G9ugMwiwdiWpDcGYCMKa/5QHzI9EAW
	 JZSI3VYNjCa02ky+SOvx+T5z+xF6/gYP+mQjp8rJLJQyLmKlmfkupN2ZgjUCs5hC+U
	 JbCob0wYdWO4FBMF9ovfXovB/0+plJUpUwnE/wl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 223/443] Bluetooth: validate retained LE Set CIG Parameters command length
Date: Thu, 10 Dec 2026 14:37:06 +0100
Message-ID: <20261210134026.072562117@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

[ Upstream commit ed4d302af778b9e2ead28134a2196c09a4ad248a ]

hci_cc_le_set_cig_params() validates the controller response but not the
parameters of the previously sent command.  A short command can claim a
large num_cis without containing the corresponding cis[] array.  A
complete successful response then makes the handler read beyond the
command skb while looking up each CIS ID.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in hci_cc_le_set_cig_params
  Read of size 1
  hci_cc_le_set_cig_params
  hci_cmd_complete_evt
  hci_event_packet

Obtain the retained parameter length and require both the fixed header and
the complete CIS array before using the command data.

The reproducer no longer triggers a KASAN report with this change.

Fixes: 71e9588435c3 ("Bluetooth: ISO: use correct CIS order in Set CIG Parameters event")
Closes: https://lore.kernel.org/linux-bluetooth/179317463153.87610.8996555110609321376@stu.pku.edu.cn/
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Adapted the hunk context by dropping the missing bool pending declaration and adding only size_t len; before int i;. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index baa2a1ac3ba51..df442823f0d50 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -3859,13 +3859,16 @@ static u8 hci_cc_le_set_cig_params(struct hci_dev *hdev, void *data,
 	struct hci_cp_le_set_cig_params *cp;
 	struct hci_conn *conn;
 	u8 status = rp->status;
+	size_t len;
 	int i;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", rp->status);
 
-	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_SET_CIG_PARAMS);
+	cp = hci_sent_cmd_data_len(hdev, HCI_OP_LE_SET_CIG_PARAMS, &len);
 	if (!rp->status &&
-	    (!cp || rp->num_handles != cp->num_cis ||
+	    (!cp || len < sizeof(*cp) ||
+	     len < struct_size(cp, cis, cp->num_cis) ||
+	     rp->num_handles != cp->num_cis ||
 	     rp->cig_id != cp->cig_id ||
 	     skb->len < array_size(rp->num_handles, sizeof(*rp->handle)))) {
 		bt_dev_err(hdev, "unexpected Set CIG Parameters response data");
-- 
2.53.0



