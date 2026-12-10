Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912017;
	b=MA6cNkMPF+zNBJQgMYqWctSISYQ/Us3XiZJsYapokuR+rQiz2D9O7XJjQqC217ngUVBv
	 BTLojvWxKC0u08N7B7Hu5UUVkjIWx5XLO8OCRpNS5vh89FaQEMpj9ENerBDuIGsVqFE1b
	 xIzMsVqtx9EmwAnDiDU+ZeuTXE2iQGhkgWPTkVWWwErWNWZf/Sh/ig00w1MQ0NXlq/f7j
	 zsGzy5gGvOKyZo2WpFGulSnt4cu+UaJeoVTmrIxpQ8gtzWEwjRoh1FjjZ/nDGz9mykXVR
	 rH3Pu667H/mXD73CwYoLyBNWp78kq37kvL73fiKv26nIpNDvub34NoUebMTtMLudn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8IHj3Q0H9HmUL/YPC7RvZx71KXePWAQ8S6X1qPZlAbE=;
	b=W/PkWMLIZ5n1ZuoFBZEJDE0GVQzenUtxLhI70PfGr8k3uWncJE1UTxYn+NJjDVNHQVKe
	 +m5U89WZCa8YilPJAyt2ZijzKntNZrIlR9mjYcbtYiOrZa7f25fr0BVz6OQF1shBPEfWb
	 24sN9cKQ2twEuXQedSBA/fFB89K6nV3OHOqRLWbD4uPdMJDkvVXyqvy7fVDtf8PltIp32
	 9XVJvYez5iBtEBMqX8Y7Ti3VPxIfEDaCazXF0YnOR2HdXKwPCaT9osFu07VTuacvnjO+N
	 fuGImD+gEU55sBPRy9VcGUpoekRpxXX/ALjPfIzfrSa3hmyEOXsU6YMGNMkajpBcbRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ycgFYX2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAB0606A325;
	Thu, 10 Dec 2026 14:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ycgFYX2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDC21F0092B;
	Thu, 10 Dec 2026 14:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912017;
	bh=8IHj3Q0H9HmUL/YPC7RvZx71KXePWAQ8S6X1qPZlAbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ycgFYX2yQOMf8Oiv2s/sznzoLm2BET/+d4zw0l4obJuI9nSVT7qJuqaJ8ge19+JUH
	 AUyWO02oaITvCxY1AiWb0gnr0Wg8ydMbb4Viwfq6173nLwjK2D2R91iTusu+CwwJ23
	 u+sUSgAU8yGpnZAEDBi6euPRNRDhNvYUFI9k4Jek=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 165/588] Bluetooth: hci_event: Dont report a cancelled PA sync as failed
Date: Thu, 10 Dec 2026 14:33:57 +0100
Message-ID: <20261210134036.343383034@linuxfoundation.org>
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

[ Upstream commit a9e7a232ef4de03b9d7691f123f5db168a97f959 ]

When HCI_LE_Periodic_Advertising_Sync_Established is not received in
time, hci_le_pa_create_sync() cancels the request and returns
-ETIMEDOUT, which create_pa_complete() reports to the ISO layer.

The controller then generates the event with status Operation Cancelled
by Host, after the command complete of the cancel, so it may be handled
only after create_pa_complete() has cleared HCI_CONN_CREATE_PA_SYNC and
the next queued hci_le_pa_create_sync() has set it in the connection of
another request. hci_le_pa_sync_established_evt() then takes the stale
event for that request and clears its flag, so the event the controller
generates for that request finds no connection and is dropped.

Handled earlier, the event is either logged as received for an unknown
connection or, before create_pa_complete() runs, reported as a failure
of the timed out request, which create_pa_complete() then reports again
unless "Bluetooth: hci_sync: Don't report a timed out PA sync twice" is
applied.

Ignore the event with that status.

Fixes: e2d471b7806b ("Bluetooth: ISO: Fix not using SID from adv report")
Fixes: 41bf23338a50 ("Bluetooth: hci_conn: Fix not cleaning up PA_LINK connections")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 8f13af8d61b4f..64f0ff2d1c39b 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6609,6 +6609,13 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", ev->status);
 
+	/* HCI_LE_Periodic_Advertising_Create_Sync_Cancel is only sent when
+	 * hci_le_pa_create_sync() times out, which create_pa_complete()
+	 * already reports.
+	 */
+	if (ev->status == HCI_ERROR_CANCELLED_BY_HOST)
+		return;
+
 	hci_dev_lock(hdev);
 	hci_store_wake_reason(hdev, &ev->bdaddr, ev->bdaddr_type);
 
-- 
2.53.0



