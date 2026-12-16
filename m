Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441533;
	b=DlMigSs704+SS7v9HUp2jbAXAMJfb6cT+dpC13GamXMPwjTyLk7wgMq97dvcRfnY0oLa
	 DpP3Ebwl/Le81wCTPHkQSBA9ADKkOYAAQvRrcDtmXDzzaVDZVmH6/FCEUrcTTtnIoNd0A
	 rhlZavdOUbW58gVBB8JE1x+EnviRyH+hBSuqQdLwY1mghytwYcI6lPyIbJTlsjqvpKamb
	 WTmOy6Q0/iSJ8LkTwypl6M/FPBRwu8X/WGf6s6BLqBCH+888pgS3lGwI0cxcs32fImdFn
	 5CxsXy4F3zQ9hx/+CDFlwHSYqjtyV7WeM5rrbSBXWLemPwumrrzpjH6G66nWezyUcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9hvX0ccu6AIHNRq+T8NpKlniFfNdVsbV2iFu7hly54=;
	b=2otpq/pR6hhnwjDtXvBSwlACCBrprPO6v0YyUHNe5cjXx/BUT9vsBUIbXT9fQyR9WQHX
	 2cXWw6c0PNmQ28FEntAXppw3+Tg/8o9Q2RsuukWsKN6tdY+QEiXQwQZXWMQT2t+mR0qaK
	 GKHNPWJQ0NERQQCOqAC4pIewx6owxcdcwJE3ANmNwkYzr2pXPYXLrXhUWv/xJH5PUteGC
	 CHkpCRUmQPMrxNfJSWM+9GErrsaMrePxaPAPE7F9cB3vyNLKxRhTAR/znnYwnnFwRq5Te
	 TGTefg2VxB4cF0n5r2DfLooqIvM71JCes2UDjH+GU6FJzA0SwbVNZTmY4JWuv6P7gBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1sbogHxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFF5606A31D;
	Wed, 16 Dec 2026 17:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1sbogHxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878091F01562;
	Wed, 16 Dec 2026 17:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441533;
	bh=j9hvX0ccu6AIHNRq+T8NpKlniFfNdVsbV2iFu7hly54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1sbogHxiO54+CMPUpoKLM/hvvksszg93VNnVQpJ/z+SLGbDqz6N3Y2pWMB8gXAbwC
	 7RCyxslmLbTETFzJDDU31OD1zx3E29J3h+/LwaT1tR6HAIEx4IDeEI1KOX4Ok8A9+i
	 G98rAL3HZw27JvsG/E9lo+5V9X2/rE9HfpQQ+790=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 457/747] Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
Date: Wed, 16 Dec 2026 15:48:47 +0100
Message-ID: <20261216145318.441505946@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Folded find_pa_sync() matching logic into the existing find_bis() callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index cd740a35202c7..be814985acd9f 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -859,8 +859,9 @@ static void find_bis(struct hci_conn *conn, void *data)
 {
 	struct iso_list_data *d = data;
 
-	/* Ignore if BIG doesn't match */
-	if (d->big != conn->iso_qos.bcast.big)
+	/* Ignore if BIG or PA sync doesn't match */
+	if (d->big != conn->iso_qos.bcast.big ||
+	    (conn->type == PA_LINK && d->sync_handle != conn->sync_handle))
 		return;
 
 	d->count++;
-- 
2.53.0



