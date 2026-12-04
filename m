Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381740;
	b=hV7zLjoXt/ei1OH20VZ/NzsQ77jsPXg5AT38dqb1fQ3CDRDfKKj4IdQME2/QRF8f3fZZ
	 mWxPyGZqXIq4KXMlZlorGM7vo4aVuDKEKcBrSIfTpqAQi4cCVB78PQyN/1OBLfBAlX7Vc
	 WGuwKaR7rBN9hO6O6vERe7pG+8y+ok6gprIJ+nJHF7zO7BedY0w7UeepaesfSkzWgEe/c
	 8GaRP5YtAQtUoNaJbPsQ9nOY8ZlPdLX0b7sCWyZGTRlKeaKuvzXLFztNcEZurzxk8oCk4
	 +mxIoPY5KJ+HewYQKmgPOuhLn041QSGxSQlHpzo0p00jm33PE+G04fSZ9Dt1wcYqEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wpERfHXr7zgdgsMTk1ojgFPV9COsv5mvSyrwT9NjFKI=;
	b=TYmc9rBH/udOBpm1iwD60sSXkbR1m8ZSEzE4pkqMtEbaYDyhn+S3/GPvd5U/KS3lWSvJ
	 cvSeeZnlMMFDp4MIZXbX7kMegyJlvOsfjzfqrBdQTusXnUI0xxz/pf16/sVn4PKpQK4uA
	 mxAQUrnT4OZE4W5RWwEK3SslYXx73Mvctqjx0uLEYBbTXh/1gwDcgOM5DabPqJxLlU/Lj
	 lIU8YODbc7Y1L6b4ETsabRgQU4Pthq5JbTmFQ3/weltUlAJmNGJknucUP+9ayQEZtq9k9
	 iSuPzMDgdVmN9j5I/Vkjmtdf1aY2n617t/Dv+hAe+bnrh3VKIWiQMFp+sE/yFiMIHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="aY/sD74j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDEE606A68B;
	Fri,  4 Dec 2026 10:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aY/sD74j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991971F00A0A;
	Fri,  4 Dec 2026 10:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381740;
	bh=wpERfHXr7zgdgsMTk1ojgFPV9COsv5mvSyrwT9NjFKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aY/sD74jrffZ6FS+PsmAXEjVshaOfCvE4HBXHIenOIsWpGu7so4vbvPw8Gf7tzCHs
	 O+UaijA417nTOdIXCN48HffXJuNPMyG8R+LYt0lQ86yuhaKCgrx/IBiMy/Eqoxazp6
	 4q9f3X88RSLA8VeHtxW1XJvUgnX60EtqtjJspNNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 154/703] Bluetooth: SMP: Dont create the BR/EDR channel while unregistered
Date: Fri,  4 Dec 2026 19:00:53 +0900
Message-ID: <20261204100631.998602546@linuxfoundation.org>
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

[ Upstream commit 8a119ba64f33dd9ab265d3b978f7811a80b7fe8a ]

smp_force_bredr() created a BR/EDR SMP channel even when the controller
was powered off or not LE capable, leaving a stale channel that
smp_register() later warns about and leaks. Only create it when SMP is
registered and guard the removal; smp_register() creates it on power on
if the flag is set. Since smp_unregister() runs with hdev->lock take it
around smp_register() as well so they can't race with each other nor with
smp_force_bredr().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-a921c99c-0b41-485c-91a4-1c6e54b45b0b
Fixes: 300acfdec916 ("Bluetooth: Introduce force_bredr_smp debugfs option for testing")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c |  2 ++
 net/bluetooth/smp.c      | 20 ++++++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 3f75dbd63c279..b17b6b3a08d27 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3823,7 +3823,9 @@ int hci_powered_update_sync(struct hci_dev *hdev)
 	 * registration is required so that LE SMP can clearly decide if
 	 * the public address or static address is used.
 	 */
+	hci_dev_lock(hdev);
 	smp_register(hdev);
+	hci_dev_unlock(hdev);
 
 	err = hci_write_ssp_mode_sync(hdev, 0x01);
 	if (err)
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index a6b4593c43fbe..5cb4c1e5f6761 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -3394,20 +3394,28 @@ int smp_force_bredr(struct hci_dev *hdev, bool enable)
 	if (enable == hci_dev_test_flag(hdev, HCI_FORCE_BREDR_SMP))
 		return -EALREADY;
 
+	/* The channels are only registered while the controller is powered
+	 * and LE capable. Otherwise just record the flag, smp_register() will
+	 * create the BR/EDR channel on the next power on.
+	 */
 	if (enable) {
 		struct l2cap_chan *chan;
 
-		chan = smp_add_cid(hdev, L2CAP_CID_SMP_BREDR);
-		if (IS_ERR(chan))
-			return PTR_ERR(chan);
+		if (hdev->smp_data && !hdev->smp_bredr_data) {
+			chan = smp_add_cid(hdev, L2CAP_CID_SMP_BREDR);
+			if (IS_ERR(chan))
+				return PTR_ERR(chan);
 
-		hdev->smp_bredr_data = chan;
+			hdev->smp_bredr_data = chan;
+		}
 	} else {
 		struct l2cap_chan *chan;
 
 		chan = hdev->smp_bredr_data;
-		hdev->smp_bredr_data = NULL;
-		smp_del_chan(chan);
+		if (chan) {
+			hdev->smp_bredr_data = NULL;
+			smp_del_chan(chan);
+		}
 	}
 
 	hci_dev_change_flag(hdev, HCI_FORCE_BREDR_SMP);
-- 
2.53.0



