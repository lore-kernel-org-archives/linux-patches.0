Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388908;
	b=zpVvkMcVKAtRugbGvjK7IWLoD1KFB9P+EU9+PVVb+69i9rjQKSrx+k7neZV+ZaeOEIXk
	 5ZL9/dsZFfevaX6O+uD0lmHIY0cpH22HeWgCZKm6I4u2PIxMdWFOIDksp9L+Wx/u40E7o
	 u4Uj4VELUSy3SWuKzMwhcFTdn1kZm3BPViT8ePoxoAzDBalyezHJj89q46WNWgpg38rvv
	 v8kNOWC84yQP8gfm0rvRYjRXRtxg4+3yzEYUIqZHrwQ0llawLH7aEWq/pkAXZAOc71HuI
	 svtNU+nwu6xrwajZZTHFORzvYM2Vwl+SbAQIKSCM7oBYclrrw3ATILJy8R1pDwtyqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbUjMW0EyOmLPhtKcCXFbXFppgdt2BAOAoY+aZBZ9b8=;
	b=dPf2K9uZ3nSACaBMqnAb6H/d/izoIoNQIIwf86jZlqlpZu1ugZ8bLib9P4KDA/xYrubN
	 r8YHntFdiBc9ysMEMcTC4qB3lb91zD9mU0q3O+0Iz0oIhyPyFPHOXd2xYxqq9R9mIHQW/
	 1cSQFLA2gZsIX36JxFES8u8RmFR1RD94CiO1y0+XsuJ9xjrM5KGZkmMR9FDmnsCLxBeWX
	 lhgkRzw4cT80SmAvm3ipbHWn2kCV28uAdLcoW7i9BumqbY11JY2GUrLCUVjKafVLI+MOm
	 fKyyMKGH0+UMxu7K932SQ7G5KdEoAWIAsfu+fXf9Lnx7xk+semyC9Okr1zI2NffmUzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j4il9aVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17756606A333;
	Fri,  4 Dec 2026 12:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j4il9aVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC101F00897;
	Fri,  4 Dec 2026 12:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388907;
	bh=GbUjMW0EyOmLPhtKcCXFbXFppgdt2BAOAoY+aZBZ9b8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j4il9aVYbI7uOaMZF4hne91vrzecqiqfse1jwCgZM5SzZNa3LUswpJNg50XDXRFNj
	 kHdgqvrTXrisS7G6QjJu1uESlhgC93rs5Ohmd4UGqPPPiUlWDb9EQFeGjVqS/5vK94
	 2oAQ7NMLvjUynQAW+q0TbWs6EA4erhi/Z03ZAtg4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0794/1059] Bluetooth: SMP: Dont create the BR/EDR channel while unregistered
Date: Fri,  4 Dec 2026 19:05:25 +0900
Message-ID: <20261204100704.598954672@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 5834be9c0ce46..d596adedded96 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3705,7 +3705,9 @@ int hci_powered_update_sync(struct hci_dev *hdev)
 	 * registration is required so that LE SMP can clearly decide if
 	 * the public address or static address is used.
 	 */
+	hci_dev_lock(hdev);
 	smp_register(hdev);
+	hci_dev_unlock(hdev);
 
 	err = hci_write_ssp_mode_sync(hdev, 0x01);
 	if (err)
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 46a9d187fc6e1..4650be11c4e47 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -3381,20 +3381,28 @@ int smp_force_bredr(struct hci_dev *hdev, bool enable)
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



