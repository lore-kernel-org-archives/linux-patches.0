Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912041;
	b=bYcDztTFnk6ikZUrWcSTm3ulvoGD6R+xrItfQZNGRl9+WN62imgf9oYEKH15wO0iYYFP
	 DKz2moC1m0Yo792M6A9CMfK99MUz0JfiAxB6RhaQp/emYoKc71lmCMOnNX9YssvbzEFqZ
	 SOLBtN8rdx2LJtvb2GQpnq/Ytx0srdCfsz6bWVcjvCGCYv7MXsd1gf/fjSjKpSXARt9/K
	 CDslzNmb8Kymy70pGQf0bd/1MrcFG+5RJ7lv8erUUCzqvHt5nAfgL/Z83GvWB/3cLbnrv
	 vVQyElNAbsQmJVCihuUHBfh5QNqLB0Hdlqq7sVsEqoI8VVRsKN2CffMSbZDveChqnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ocxseoOCzoCFkt2+nXqOAbdwizS2YYBaXKbxAWE9mYc=;
	b=Vi25jaRjJt18HQdcaeGRaLgEQmz4IAkqTbzUaP5+uNtmrpapaf+CtiS8nf+cgDh9qP5i
	 9V1uIqY+qQVgG2fMtOKkcKdwl64I3PjaP46BBYsjWc+YaKyLAYqP+mPujjLhSGK2aSBEb
	 xzbMPhurGcF53AuG8OB0TU4QXIIwXhyBGFmtDCnWBlgcGTeUJazThW+NgnulAX946swzF
	 58vk/hjH98e1ce8vtqQ85XxzB16saZs60XLKlYof3h7mEjxymU5AgPMJs8cg6A2FVv7WR
	 f1YcB6gJaywVzVcW/Ygd+luYiGcHGwPpxwzz9TMlMEGE/7UGZjYez8W7Cp6vZq1FuYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Bo9yA/Mi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A1A606A32F;
	Thu, 10 Dec 2026 14:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bo9yA/Mi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEDF71F0092B;
	Thu, 10 Dec 2026 14:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912041;
	bh=ocxseoOCzoCFkt2+nXqOAbdwizS2YYBaXKbxAWE9mYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bo9yA/MiRXvlSAGBml6cU+jawBcLNk5tsFuN6pZY0A3EkpI4t+ib5uMGMg9s24GMj
	 xpSXvkBfu2KttqBVRZAcBYSFzNozp96Uhsz/TwDztFQMOJkJDv9SbctGJO9NuyutZS
	 dJ5IuoVmYWc51UziEtvMoI9Xt+Mu4bKE/JQFt8Ws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 172/588] Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
Date: Thu, 10 Dec 2026 14:34:04 +0100
Message-ID: <20261210134036.528860271@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit 02466e0aeba6e59cb621305739cd8864f1a5b4e3 ]

hci_le_pa_create_sync() waits for an extended advertising report of the
broadcaster to learn its SID, and while HCI_PA_SYNC is set the passive
scan filters on an accept list that holds only the broadcaster's
address. hci_update_accept_list_sync() then enables address resolution
as for any other accept list. A broadcaster that advertises from an RPA
nobody has the IRK for cannot be resolved, and a Synaptics controller
drops its reports at that point instead of matching the address as it
is against the accept list. No report reaches the host, and the PA sync
times out although the broadcaster is in range.

Leave address resolution disabled while the accept list holds a PA sync
target that is an RPA the host has no IRK for. Such a broadcaster can
only be found by the address it advertises from anyway. A broadcaster
known by its identity address, which a bonded one is, still needs
resolution and keeps it. Resolution comes back with the next accept
list update.

This needs no quirk, because it costs nothing on a controller that
matches such an RPA as it is. The resolving list cannot resolve the
target, and the accept list drops the reports of every other device
with or without resolution. Nothing else needs resolution in that
window: hci_le_pa_create_sync() holds the cmd_sync queue until the sync
is established or times out, so no LE connection is created, and
le_conn_complete_evt() maps the RPA of an incoming connection to its
identity in the host.

Own advertising is resumed with resolution off. The stack already
advertises that way: hci_pause_addr_resolution() keeps advertising
paused during an active scan while the host uses an RPA, but
hci_stop_discovery_sync() resumes it before the next accept list update
enables resolution again. It works because with privacy the host
programs the set's random address with an RPA from the same local IRK,
and own address type 0x03 falls back to that address when the
controller does not generate one from the resolving list.

Steps to reproduce:
1. On a Synaptics controller with LL privacy support, listen for a
   broadcaster that advertises from an RPA and is not bonded.
2. The PA sync times out with no advertising report of the broadcaster.

Fixes: bba71ef13b20 ("Bluetooth: hci_sync: Use address filtering when HCI_PA_SYNC is set")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index bec585c5a7229..00c990e45b9a6 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3005,6 +3005,7 @@ static u8 hci_update_accept_list_sync(struct hci_dev *hdev)
 	struct conn_params *params;
 	u8 num_entries = 0;
 	bool pend_conn, pend_report;
+	bool resolve = true;
 	u8 filter_policy;
 	size_t i, n;
 	int err;
@@ -3047,6 +3048,16 @@ static u8 hci_update_accept_list_sync(struct hci_dev *hdev)
 
 			rcu_read_unlock();
 
+			/* With address resolution enabled, a controller may
+			 * drop the advertising reports of an RPA it has no IRK
+			 * for instead of matching the address as it is against
+			 * the accept list. The SID the PA sync waits for then
+			 * never arrives. Match a broadcaster without an IRK by
+			 * the address it advertises from.
+			 */
+			resolve = !hci_bdaddr_is_rpa(&pa.addr, pa.addr_type) ||
+				  hci_find_irk_by_rpa(hdev, &pa.addr);
+
 			/* Clear first since there could be addresses left
 			 * behind.
 			 */
@@ -3172,9 +3183,12 @@ static u8 hci_update_accept_list_sync(struct hci_dev *hdev)
 	filter_policy = err ? 0x00 : 0x01;
 
 	/* Enable address resolution when LL Privacy is enabled. */
-	err = hci_le_set_addr_resolution_enable_sync(hdev, 0x01);
-	if (err)
-		bt_dev_err(hdev, "Unable to enable LL privacy: %d", err);
+	if (resolve) {
+		err = hci_le_set_addr_resolution_enable_sync(hdev, 0x01);
+		if (err)
+			bt_dev_err(hdev, "Unable to enable LL privacy: %d",
+				   err);
+	}
 
 	/* Resume advertising if it was paused */
 	if (ll_privacy_capable(hdev))
-- 
2.53.0



