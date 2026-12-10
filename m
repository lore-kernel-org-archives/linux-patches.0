Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910625;
	b=WoaVHMjrJpndEAcGLWp9INBSoZcCv+Sjlqm034m8Pcx6aA+ZvgLV16BfFRu9E8JVf1K1
	 IbXp9/TqVkLrQU+eMOw2BMy573srjKB/LhSzELUo1Fku3I1u5oEx3BoSASosCy/NOZzYT
	 z4gUrd4bBBOCYTUl3BMfK7+0mGE5iNjaf/bXDqfkP0NUZY7Qeo0gR9JiKxHO2y6vVWCA2
	 q4AxYusopqxp3bzyT/fICBgV+zXaAfvSzucLPb8gdsSKGBmJB0OHs+vttRA9ZZ/NjHHrI
	 TPebMhy6e5jtcZorcWiIg+2NnsEMIiPPHooUnSnZ5FlcJqyRcjzCQLYE4N7wlsYixFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Np26My6rjzQaI0J3SgwAKRjFTLprWuTpTgKDhUDgIrU=;
	b=zWVCwAWWV88bxiMtNHIN+cTC53Y+Xr3kArlipsA0ad6fXHdz452QeAWlkTdIhwHz7/qL
	 oWX+PRhbH//Ckvnng70SW+taaR8BfFJPENm64QmSmdcePj2/s4xan3i2IG4sC+H3vaX3U
	 uDl5qdyU/T5+UljE3V0HZUHxRYRtbpW2lb3hKh90sFpU9VTdWLD0M5bHoCW284oW+qJl3
	 VHf0aIbhrIl1f7wiKmgCUmwozxeKc88gyWZcxDL2XklerF27iI9TLJXKmaGNv2Fp9Zdpr
	 pRi55I4SQimJH6EivI203WM/O7v5SV9Aey1kBUXl33Wx3surOwpV+o4X8MICrvpl1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKTfCcEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38260606A31A;
	Thu, 10 Dec 2026 13:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKTfCcEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA221F0092B;
	Thu, 10 Dec 2026 13:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910625;
	bh=Np26My6rjzQaI0J3SgwAKRjFTLprWuTpTgKDhUDgIrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKTfCcEhMF060TCg3q1HVTHW8J1SDY54ETu1lmTJCLtcBUI/dnvet8UrYOKO1H+eN
	 y/qiV9x9lbzrFb6yLoY5HBenFrXQbfH2XbN70bGUjixzzZ+Aw8A5BY59sMhVggI7Q/
	 z3jihtMvRZCakVoR01F/xlNndYPfXEBSpekLHQY0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 179/509] Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
Date: Thu, 10 Dec 2026 14:35:26 +0100
Message-ID: <20261210134028.106301485@linuxfoundation.org>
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

[ Upstream commit 28c476588666636008cf27af4f6a3df2c3b9cff5 ]

hci_le_big_terminate() keeps a PA sync while another connection with
HCI_CONN_PA_SYNC has the same BIG. The PA syncs a scan makes to read each
BASE all have the same unset BIG, so one closed while another is open is
never terminated:

    < LE Periodic Advertising Create Sync  50:1E:2D:9E:E7:92
    > LE Periodic Advertising Sync Established  Sync handle: 40
    < LE Periodic Advertising Create Sync  5C:B4:7E:26:20:81
    > LE Periodic Advertising Sync Established  Sync handle: 41
      (both sync sockets closed)
    < LE Periodic Advertising Terminate Sync  Sync handle: 0x0029

A later join to the first broadcaster then fails and the BIG sync never
starts:

    < LE Periodic Advertising Create Sync  50:1E:2D:9E:E7:92
    > Command Status  ACL Connection Already Exists (0x0b)

    bluetoothd: iso_do_big_sync() bt_io_bcast_accept: bind: File
    descriptor in bad state (77)

Count only the connections of the same BIG that have the same sync handle.

Fixes: fcb89f120376 ("Bluetooth: ISO: Fix bcast listener cleanup")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index eebd73988bf66..513505e456277 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -857,6 +857,18 @@ static void find_bis(struct hci_conn *conn, void *data)
 	d->count++;
 }
 
+static void find_pa_sync(struct hci_conn *conn, void *data)
+{
+	struct iso_list_data *d = data;
+
+	/* Ignore if BIG or PA sync doesn't match */
+	if (d->big != conn->iso_qos.bcast.big ||
+	    d->sync_handle != conn->sync_handle)
+		return;
+
+	d->count++;
+}
+
 static int hci_le_big_terminate(struct hci_dev *hdev, struct hci_conn *conn)
 {
 	struct iso_list_data *d;
@@ -874,7 +886,7 @@ static int hci_le_big_terminate(struct hci_dev *hdev, struct hci_conn *conn)
 
 	if (conn->type == PA_LINK &&
 	    test_and_clear_bit(HCI_CONN_PA_SYNC, conn->flags)) {
-		hci_conn_hash_list_flag(hdev, find_bis, PA_LINK,
+		hci_conn_hash_list_flag(hdev, find_pa_sync, PA_LINK,
 					HCI_CONN_PA_SYNC, d);
 
 		if (!d->count)
-- 
2.53.0



