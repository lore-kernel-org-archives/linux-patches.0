Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445138;
	b=MCS6XnV2MWEuGwO63yf76ionjRFfKoeRAQD+3lyvB4gmkPpBdH2+JzI42Vc2g3QcnPzy
	 IUz1tX7at9s0Atm9YgfvxmXt9fTVtoGJ6yqx+Lw9B3zqZTFhNf3nRpdB/om2tV4OOmEMq
	 IG/UCwsuKKaVpZLpFyVbktpZU3tuSKimWlL3X6C5wNZxUervFEG5DGg+68MtpCj9P4In6
	 hrXUjf3aGoQQBsd1S0HzmQPUfSpAKtYbWu0DWbn2Mr87McknN/xNVAOP0Vzl99aLuWqGe
	 lY4OzzwW9Ur+THKyzijuTl9Ph8Fx7GBqcMuZQ+L8sxKSJx8Dmr5flPo96oSOCBw5vwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=da3ukNY7P9WGz4AO/G5grO4oWGoi/RbfUkBLp2Um6kM=;
	b=h5tSu44Co0ExK/ZJTPtC73gYHwqJRdQHBckKp2fKhKGYfbsG1uboYifBubD8bngFeJVW
	 jM8JAN6c/aCcwnmzOxnLTOG7cvlriKnBavydyBNhIhXNpxBwMz9Uq2FyY13F+xQGcKnp2
	 OJxL4n4d82JP1di8u1rO3aAf2AYFPD4XQZcTzSPcdtl3+/CJIaFWm0SxBX3vXGITipChN
	 z/jZSnN6zIHqSCGx2GGOYcKGX0AFjsFjjeThTv1SSzo6lZI2ZTenUHW8i4sfbTckWmOLf
	 MlAI6S49iwqw+JPkj7Y+Ja7yZM1USVKbplsePw3V7D5pRJT5gMqm0sG5IxFLCOkfooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bzdvRrQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49224606A31D;
	Wed, 16 Dec 2026 18:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bzdvRrQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BADD1F00936;
	Wed, 16 Dec 2026 18:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445138;
	bh=da3ukNY7P9WGz4AO/G5grO4oWGoi/RbfUkBLp2Um6kM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bzdvRrQ5r+RK7032VlFv2WFx98cCl5tkWo/bid2PTqdAfUkxLzSZ/+O8VbGtaO4+q
	 WdUOJpZhPFSqIpSdwY74aTBa6DDjlI+k4SMzw95sbWY1R1HsDT3RudSy0pwJMhscMq
	 jT887nLb5dku/cPxJEfbU/G1Ld2WHSZEJ/jdrWb8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 351/540] Bluetooth: hci_event: Terminate a PA sync nobody accepts
Date: Wed, 16 Dec 2026 15:50:08 +0100
Message-ID: <20261216145256.018597036@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Omitted the upstream status check because the handler already returns early on failure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 959f831788733..cd037e5562964 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6471,7 +6471,7 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 					    struct sk_buff *skb)
 {
 	struct hci_ev_le_pa_sync_established *ev = data;
-	int mask = hdev->link_mode;
+	int mask = 0;
 	__u8 flags = 0;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", ev->status);
-- 
2.53.0



