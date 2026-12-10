Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910628;
	b=mNJxDdsx5E8tPN7n6TgMCC/pSzXMwI8aEZC6Ah8zwqh6KZuiluW059MaPKQ2m7cCPcMW
	 AqGEy/meGnereLGaeYHTB1wmJQFBq9PsAC1vKr12WGLEE+fLKhQ/H8dGJ7pYR3w0Iry4M
	 0QWkz+ybBz4UE76lTUDnA/AaYhbQ8nemDk840iDWXQ39MRCwu5X12ufnYyIK3onoofv6W
	 Pskq+FTKYzCCPxyhzFA2frMwZ8fgaqfo5Fyg7f6HsiNPMv3bhhrwSPDCBLVF+S8/Ru6Le
	 rWIxbdo+cZmKFl+8/8WM+N5OayTTZHdHQ1RgNfX1FQjgCwCR5o6SCqEdsVI/dV7N/fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vnsvELYY9xuEASRtuiwYLdFm+/p9lfKfxBYAQ4/DrAc=;
	b=btFhujoF7XHW7aqbf2ifJUZq3hNxCRXGXZKoyaSJndJR/pJYvinc5kF753GtCythjUYm
	 ND3Iu0e8+zDUMfWHiBd5sQ6lyCVHzygspHTty5/XgFqDqto+VQOv33QhAvYiK+b/U2PV1
	 pk0ra4Lhdr1zNdFoSs9GXqtfdlvUoWQFxe7HEUsjdwzPCLr5KAvNfZyYQnJ9As/vclm1l
	 Q9nXZbkrquf9M64TD0XEZ/3oNog6K5D9OO49BnGLpZrkBx/+m7CA02O0eogbILLubyTDf
	 lHxQktWMB4KRVr/SVPAd0K3H07LKQ/hwZzDNklBuJZFfXXnVUuMhQS5bZOqXwV+yUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vvuYPMhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE18606A31A;
	Thu, 10 Dec 2026 13:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vvuYPMhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C09A1F00936;
	Thu, 10 Dec 2026 13:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910627;
	bh=vnsvELYY9xuEASRtuiwYLdFm+/p9lfKfxBYAQ4/DrAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vvuYPMhcQWkq8tJz5SIAOIgD1clQqKxW3ZmRkWK0K5+X8ng4BgAApVIWCsWCQS3Gy
	 zY0lE/e1EtDGrrZSXYCpbkE/vRFdcHn8XjEQnZyI90zKkTh6wEkwfT4DIxpIMF/l34
	 EATfLsrMEHNom9dbeCVjIwHb4brYda/gfg0j8H+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 180/509] Bluetooth: hci_event: Dont report a cancelled PA sync as failed
Date: Thu, 10 Dec 2026 14:35:27 +0100
Message-ID: <20261210134028.134061002@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 6450f8f5a5ab8..a63570be71c4d 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6791,6 +6791,13 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 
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



