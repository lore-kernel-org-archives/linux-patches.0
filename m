Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380037;
	b=nh4bOKSBxEhkNCYGScsB2N3nxjbE30i2nrd6JfscEnWfGcmtph9NARub4ta7guWm15+I
	 BeSvqGOh6hIo3FUBF7EMnN1qv6dumO2WgqHDj9zqJNdbaIJO1of1UfLhTdD5Nz+wu97Xb
	 cN2GQiAkDtjHNgVW3sFqhv70sLyS3uldO+peOaSCoSB/yX/AgjlbPdhFydZF4yr7hDVc4
	 M3Cb3Vo8jLKzpRmemyc6ZzPoqF3v/KS3eJ8v23r4y2pa5aLQ1gpcNRmIwn8TtMkglRcgN
	 nodvJHHlJFtsbN9nCt9QsCeF+UVBwLT3Wmov2HmYI4Nt8SdVHAN+hG+666+lMppefAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VMg2KsSL0Zbyld59WP1zX4QabV3Dor1xb9Ihw2dcHHs=;
	b=vd643eoyeFDPC0hdQdJ1oBq4j8sMKfEeDg0tCyPlTtEHFwjGzoBqVwrwkSK2rrvcFu8E
	 TvtIDlBU1SECMIQ11+GjMEnzPlJhW6lUd1ctS0vu7LXl86PR9ik+cb7ie4w4C8cSsnQIU
	 m1SFpslcOnJtePbzRN8RMfD9rGPDnXcgDieePLXBdkjAGlnAwr+1My7R12DRx0xuww1yW
	 LZXH+XFmjZqet/CNKiPJCBiiLL1pn6PeRgfDiUHcanOQ2xnOqAfDk0Fd8Cd2kClLpNI91
	 5ap/hYKwxNIpI9caM3jQq1/hegXvcLDlueC/PRnzlNqPkn3uBDpcNwAO/ZB5oyMFOSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DtxrXuc7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAD4606A332;
	Fri,  4 Dec 2026 10:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DtxrXuc7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979451F00897;
	Fri,  4 Dec 2026 10:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380037;
	bh=VMg2KsSL0Zbyld59WP1zX4QabV3Dor1xb9Ihw2dcHHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DtxrXuc7X/PDlwtECbQ2A0c0MYQ/DTDJmJT3I9ee7WBLvlgBEQ6EIDgovFzZH2ePz
	 950P7JwDoDoFPHQEBUTi5kIMQTinO4CtcKRE50cQiuvs2aRqEEnKZf0ycEo/zI0NB1
	 FrHYD2XJfKSlzkihU+mheEx2/IRjWXZ6bBbfVxJo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 101/742] Bluetooth: SMP: Dont create the BR/EDR channel while unregistered
Date: Fri,  4 Dec 2026 18:59:25 +0900
Message-ID: <20261204100637.819019296@linuxfoundation.org>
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
index adae6e2fee1e1..970e16e64461f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3814,7 +3814,9 @@ int hci_powered_update_sync(struct hci_dev *hdev)
 	 * registration is required so that LE SMP can clearly decide if
 	 * the public address or static address is used.
 	 */
+	hci_dev_lock(hdev);
 	smp_register(hdev);
+	hci_dev_unlock(hdev);
 
 	err = hci_write_ssp_mode_sync(hdev, 0x01);
 	if (err)
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index ae71a754d176a..ae94d33d020fa 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -3368,20 +3368,28 @@ int smp_force_bredr(struct hci_dev *hdev, bool enable)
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



