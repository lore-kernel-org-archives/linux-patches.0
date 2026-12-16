Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439039;
	b=F+kX4sC8F64TfNEoAmSo5oO/qU4SjByPgqEBI5jwaHfuLSktq6oV7L5Q7BeZam1eXrLQ
	 7eS+m0s45l3Lwlb8MJtbLBbU4nemm6oQnSzFmMl7tAZoBbsU6ujbwZws2jBbqP7i4TYcB
	 stVrAsY+X/w060vH2yFFhXzI3R0oyUCdDX7pkrP8hidYWRl/7cA3EKvSA/U+XRuwHagY2
	 bWzTMxsjLNFrmH1gkhZdfss3F/SpQm3IIlwBhfJQ4UmlUyFXU7Mr5ANdR+1a8lMW/57w7
	 PBUiBNZHomTpJyKbM0V0XnxNzVypckm+Av6VnQTix/bOeqYVi/eVAGWgma85e/pBSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CY6nJ8ZL72yH4VweexKnY+3J/N3SPWAcxsUBIRMkAeM=;
	b=eMQO8NzQKt/AZd2G527A3Uqpx7nIeORk7Yda1d6LT7rmOugtMxXsMH7U18NIQvTHqoix
	 uYd//26XqqkS2OLWZHJjqwfGM6C0Fqj6vwb7tgfuAD/HNyj7ov1qoQtZpxqjqXZgudOQo
	 Ly1kXg1GMrwVNEUiYDH9wX+yAJSBdkYS4kIDZVUNh2MUdJxvxuaET5ERbf9asORvsS0uc
	 NZp095Cd/G6xiJp/PgUtT7ZSyFRZuWFWbXgKwvbzHDXeT+Qtwaelfd/lFMJ0Gs4EH81KE
	 QxtmX4grwZPTqreO33WfeU6BdvHotPqBm7MhetW+rpRgzu9ldul/isicAeO8bvk68vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kTwP2g4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D362B606A31D;
	Wed, 16 Dec 2026 16:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kTwP2g4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359C91F00936;
	Wed, 16 Dec 2026 16:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439039;
	bh=CY6nJ8ZL72yH4VweexKnY+3J/N3SPWAcxsUBIRMkAeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kTwP2g4o4F9BhMREaqpQ8fajZDiumpFxB/ang3gKCVq9L9EzCgNM2C1aDlJPLZIhl
	 O8BcrbbPdoFtj5szAFU1x9cUfcHuVDnvD7PTrWGXschkv/YDkFUJw3ppvnYb+AMdf7
	 3FGGWutOmd0t/ATliAVANiDegeLsj4fK1zrdSvH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 518/986] Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
Date: Wed, 16 Dec 2026 15:46:17 +0100
Message-ID: <20261216145341.403969010@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
[ sashal: Adapted find_bis() to use existing unsigned long connection flags instead of a bitmap. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 2f9221a481526..41ca6a3fb1477 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -858,8 +858,9 @@ static void find_bis(struct hci_conn *conn, void *data)
 {
 	struct iso_list_data *d = data;
 
-	/* Ignore if BIG doesn't match */
-	if (d->big != conn->iso_qos.bcast.big)
+	/* PA syncs can share an unset BIG, so also match the sync handle. */
+	if (d->big != conn->iso_qos.bcast.big ||
+	    (conn->type == PA_LINK && d->sync_handle != conn->sync_handle))
 		return;
 
 	d->count++;
-- 
2.53.0



