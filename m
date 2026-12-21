Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868668;
	b=MEDE5eD7EGqP3QOrWRTPzpIjt7wRajEv4tRUL/Th2j67c807vRASjRuFii+hQThYCF+s
	 pY5rNvVoJfhtKK09LMKsyLMjR2FKLfKBF5RvMWet1ZVS4gflHlPq+OiPoT8h2QoMjEPkm
	 igU+Uki2C8EmaIfkOYQS+DXfohzbCo66TCJzGj/d02ZP2JwBE8ydNdclnTeQay1I4ZAao
	 t1WyYiT5ZqVcO4C1uBCbAOywij//whFJdhqR2h4WBuRbyI5Rzv/RzJHYgBdmqs6zrCSSI
	 LokKSuFIPFbxQw1wdpW79lACbpz6FmbNhRsNTyY7wHUk4n6vs0cqrFudb2rSDY+mEzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V0uXq8PEqbOeMqCi1u4SWG1SIFpFN38OVgjQ72gZckA=;
	b=QJYH4/fA6oVCekatU9w2m2Giv6yM5hDDLMfw6P9sqeo2thXXLPpBx8BBHz7rXrb+XakQ
	 hB/oQBlw/5JEJP+sgJf4RPPVi8gRmqiwNE99ac+j01o8aXAjP5EXzvdJsstv+PGkGgQkC
	 nc5zWnOiM5Y9m8Z3dZqo0P4na3DzBaqhsdQV7Dr1WF4rINQwnazjIMBaWqKybu62DWbHW
	 P3wYRwwIB7uZFRpeVH+CrCvWiGKgIwJ9tSdvv5/VBrBOzkbs68Fz2fHYHQo5E6PD2zrUK
	 Jb3iOcJW8s9xgM2b3VfNbP9jBDRqBVceOgoh3eljZxED+b2mQSOZbHVstuahX7HRh3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wzr+5clr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA0E606A31A;
	Mon, 21 Dec 2026 15:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wzr+5clr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39AF21F000D9;
	Mon, 21 Dec 2026 15:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868668;
	bh=V0uXq8PEqbOeMqCi1u4SWG1SIFpFN38OVgjQ72gZckA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wzr+5clrbKd+CRs+hKcowRBxnO0YQJpDTLobpEECXOrN/0etDqJCHwI7h0b/YYhmV
	 BuzsNmdwyJwBeAdxtZDZrRlt6kMMuhAsrM7BgsYJpTcjgXzaX0nlfqS0fR7ruZFfqC
	 b1eUOs9DbeeNJaWA/kBpnODyHb4prcj005LRVJc8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 090/359] Bluetooth: hci_conn: Refuse new connections once HCI_UP is cleared
Date: Mon, 21 Dec 2026 16:49:50 +0100
Message-ID: <20261221155108.143163880@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 54ef17b0764a0..e86b7a310ad60 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1043,6 +1043,15 @@ static struct hci_conn *__hci_conn_add(struct hci_dev *hdev, int type,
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



