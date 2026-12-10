Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914240;
	b=T5zFQQliE0fXVXP8UC710c+gpzRZRyWajF9FoefxLnaGUO8k+HnkNFx2xECJsAgsqMut
	 QboFRdZzzUrvTcf7W1K/TDNWIhm4S6bJfduUxhAXWPQy+weBhfEfdmVFrRWBndLoK5Ysd
	 4Fl8GHxndn4/JeX9CglHsj96PigCUY8UANTaQsBD+KojqmWLpVdnZSR5Fk7+zoQUE+fK2
	 oPV0380SePCuFK2hjk7w4PmW4vfWHGWZvOjWfnLX2DzUUWC7mhK3SdQCFbKlbWmnTesNM
	 it9J0IMCBji5DDw6eJEBumeVlWfDKChmFTewtpdZ/hKhAXRgMPR79/40WfgnerHsBaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6KA+0EWB0TqnSlveNqmkzqmFKhuBsxZgBexZiWblwHI=;
	b=Dwe7Y0HFIuDvG5z04UwGKb1jmQDgCHl6UFRDNFWe5B2Qff3kri8AQdEygFO+pig09hzM
	 S76QOvp7hGKCX/2IFVZN3mghazkA1soCX1XqzJ8AGm0xXLxuOD+X8L5bdjlJfm5uGFjPq
	 zgWD451cvo495D4xBe35vOQ3bE9eY51GOZ+BXEiq4PXNFt8J2Ka9QS6O3+FKd4Kt6liwk
	 96vdKNbHyNVk689TjvmfKRuFgL6cmw7K9ZtjTCVIZioFxTe1qQwU++mktFnfpCtm6995a
	 KAbBtIPlDrQd0889jQv7IyJD4JvGcLtSRSDR5LbbRXiHQjdPQcznVWkYtacJg88i+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s4oNXAv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F868606A31A;
	Thu, 10 Dec 2026 14:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s4oNXAv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D126A1F0092B;
	Thu, 10 Dec 2026 14:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914240;
	bh=6KA+0EWB0TqnSlveNqmkzqmFKhuBsxZgBexZiWblwHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s4oNXAv8TaWck5/xTiPLEdZgRS35MtnNh+NQlPeESAV769ddzcU/RG0xbUccrH0zU
	 uxn5XuTHBTR7M2ajFMy4FV7fmqW4lmdht/GFc3KTpBbIfWCnVh+WEx5cwgFG0RRoCg
	 CTcnfJz+nJCzoD1ZDnwKl/l7mH9wvPmNIwKrB/8Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 198/592] Bluetooth: hci_event: Dont report a cancelled PA sync as failed
Date: Thu, 10 Dec 2026 14:34:29 +0100
Message-ID: <20261210134037.520214737@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index ba15618645c00..dfe65d4320263 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6530,6 +6530,13 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 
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



