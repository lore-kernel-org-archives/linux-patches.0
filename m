Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869595;
	b=2nlxFfx6sgjU1QXpGhBxZIEFL/ipxjR4gtYA1I6RGPJZB3VaTJ8o0YJiXmV6iTaFVRVN
	 K77k0E9CBWlXSWYT2RRG8zTRH7MYqKHwbcC7lFxbQGAjRX3V9qhrcT/ebH91xcDrG68ng
	 fDRYtoVKdRlRZK4o7vTOFC5rL5kihxLHlWgfEW3m+fzHkK8heZ8Uuc8VOBzVpbNtunzLP
	 sEx1XwYK/RJ4r7bE1jxrqEYIaNy64RFZ4arbNylDHvuPUL78Uv4AY0xAxdg3CMIP4S2n6
	 Nid+kRqet5fpvOzNn2YOLn9GcaY/AKWILg+8LsNbvm5j7n0Q5Qb8Iu4oTTVoJcD7vDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iz6uypVWnR4hf07rb6pnYYghwngpsBZWy0I2sb5ppzU=;
	b=IW7UHWr+ooSI+vQMKR+Rj9DaFWPXB5XiAsLj5wusA2xOU7yQMyp8PCISfEMnIZEyi+wN
	 h0TrMDDrAIVc2Z7vBnI4EUIcPw4ld2SqjnoNl1Q/hvTzYArvhQpKFehYqqHj/pc/BzFJk
	 I+Y7QItNHEcjaip/eRr21JdLp0BXzNJKdnwx96LpUF7FnFtv6BXqbNPTsffdhkoOBiQpe
	 MDgyWo3ymWCOGQnL7u3Ka9gZITyG0dZ1s88v9DxQMEpjvlJgcaxQnIZAPWGDf0UubzeRj
	 T8sRIvCMfkqgpdo3zW9H4yJVRd1meXfEeBVeM1sNFnJEn2/MTJKhio478P7wf1xUA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tul1R37z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA845606A333;
	Mon, 21 Dec 2026 16:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tul1R37z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D101F000D9;
	Mon, 21 Dec 2026 16:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869595;
	bh=iz6uypVWnR4hf07rb6pnYYghwngpsBZWy0I2sb5ppzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tul1R37zYX4pio/MpIXrsLFAvsOtraKlgL91VNd6QZETpqoeZlFNkuEgaG/SBTNSt
	 YUxqdqN6qv9wC6RsC8QJgkC9S3eumVcvTsCKmSUby4PTfN3zi4vTshrdyu+6yfq4ip
	 Fi9rvnXUHVI/dtyyH8u1v5KFsl+kTpP8hS9pAGiU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 099/336] Bluetooth: hci_conn: Refuse new connections once HCI_UP is cleared
Date: Mon, 21 Dec 2026 16:50:40 +0100
Message-ID: <20261221155105.634752025@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Jeremy Dean Clifton <deaner92@yahoo.com>

[ Upstream commit 56abe5c17b4d7e3bdc83b9671549f407a7113ceb ]

hci_dev_close_sync() clears HCI_UP and later calls hci_conn_hash_flush()
to delete every connection. A connection created by __hci_conn_add()
after the flush has run is never deleted. It keeps the hci_dev_hold()
reference and the sysfs device taken in __hci_conn_add(), so the
hci_dev is never freed, and its works can still be queued after the
workqueue is drained.

Check HCI_UP in __hci_conn_add(), which serves both hci_conn_add() and
hci_conn_add_unset(). All callers hold hdev->lock: the HCI event
handlers, create_pa_complete() in hci_sync.c, and the l2cap, sco, iso
and mgmt paths that reach the hci_connect_*() and hci_bind_*() helpers.
hci_conn_hash_flush() runs under hdev->lock too, so a connection is
either added before the flush and deleted by it, or refused.

Also include lockdep_assert_held() so the locking rule is checked.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 61e331c1f353f..804b70bf3e8a2 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1035,6 +1035,15 @@ static struct hci_conn *__hci_conn_add(struct hci_dev *hdev, int type,
 	struct hci_conn *conn;
 	struct smp_irk *irk = NULL;
 
+	lockdep_assert_held(&hdev->lock);
+
+	/* hci_dev_close_sync() clears HCI_UP before hci_conn_hash_flush().
+	 * A connection added after that would never be flushed, so refuse
+	 * it. The caller holds hdev->lock, which the flush also takes.
+	 */
+	if (!test_bit(HCI_UP, &hdev->flags))
+		return ERR_PTR(-ENETDOWN);
+
 	switch (type) {
 	case ACL_LINK:
 		if (!hdev->acl_mtu)
-- 
2.53.0



