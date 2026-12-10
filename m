Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916352;
	b=mNuYRq3ytbGAXjjvf5j8Mt1FbNRVzK2Knw6iYdQsKSzx7Jsytztk03Fa2l0xNIAKMonp
	 oY+3VUshVJPT6GB3qCqIYHqF3afFkkYMieV92gTkVCsineUkIWUESvA27rDi/no2Rtxnn
	 PNyIQY6jtBhLBTQd7qgEmJ4YDCYrXQV0mQeMNklV7cjZnIxbYHXSNm5dNZZhR5Ya3iuCq
	 il1K7iVmiG9Pja5WkLdHTGs93lxwFNA30Gvj7awVHMZue60xMvZnfp1fcPQJGx+bTVQKm
	 RiqksDuzGPbE1U2oZnCzfdK2XeQdVbzFSehihBMv9xq3O3zw1tVM8eC8vccLMSqcFIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=felUjlkxR4v+zu4dyGlgM8dCwk4vDBKb6U2+uA49GQs=;
	b=DGVOvlmQNyVM6QiBffWtLdlKC+Z75I8EexHAG+VMgbIzxIaxCMsrcyft9HvwnwHbb6rw
	 gLwvehFvAouQmwQpYajuFSmmIPBodlLHaPFbuwmExTn1cFFKzyH3fS8gD4HfWr234ZxoF
	 Fp4gUsNN6wmK5I8N//J3Zb/BcLbuicAUInzouz1Vk05r2jl+HLS9z8fFIA2TyOtDbsL/f
	 2atk9GE+a0WPU/WVadHINY089qnHTc6eY4vTLvAJHTbFkpzytkexDxFvcuC8T114gFXMt
	 xMyAbrKq2HXUogpNWuHj52tBgjIFlzJZTzQba1HJNhDxvO1dXIpDU+5MzNF4LkIpleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qj25Fh5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C48606A325;
	Thu, 10 Dec 2026 15:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qj25Fh5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B691F0092B;
	Thu, 10 Dec 2026 15:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916352;
	bh=felUjlkxR4v+zu4dyGlgM8dCwk4vDBKb6U2+uA49GQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qj25Fh5QOjTnPnzT8Ky0EK20mcoQc0I/rGcBVXjheyTWD5l7HUlDesKhzOt5aio43
	 fTaTabMUBZStN3uNkecX8UTq5mJ0cYCh5BzEgHHvGjT/epozjdI4tlXzC+1G3w4Agj
	 VYCXXl6iSU1lH3xgqUX4gjPr8JTgmbuhA6gX0jKo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 345/502] Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
Date: Thu, 10 Dec 2026 14:38:13 +0100
Message-ID: <20261210134032.316217548@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 7c8dcf322b0d978c80001632c1206d5fe1ee9ba7 ]

mgmt_powering_down() looked up the Set Powered command and read its
parameters after mgmt_pending_find() dropped mgmt_pending_lock, so the
command could be unlinked and freed in between. Do the lookup and read the
parameters while holding the lock.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-e45413fa-48a6-43f1-90be-638841567534
Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Adjusted the context in mgmt_powering_down() because the HCI_POWERING_DOWN check is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 2187998fe8d52..35f5120a47a72 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -10203,16 +10203,24 @@ bool mgmt_powering_down(struct hci_dev *hdev)
 {
 	struct mgmt_pending_cmd *cmd;
 	struct mgmt_mode *cp;
+	bool powering_down = false;
 
-	cmd = pending_find(MGMT_OP_SET_POWERED, hdev);
-	if (!cmd)
-		return false;
+	mutex_lock(&hdev->mgmt_pending_lock);
 
-	cp = cmd->param;
-	if (!cp->val)
-		return true;
+	list_for_each_entry(cmd, &hdev->mgmt_pending, list) {
+		if (hci_sock_get_channel(cmd->sk) != HCI_CHANNEL_CONTROL ||
+		    cmd->opcode != MGMT_OP_SET_POWERED)
+			continue;
 
-	return false;
+		/* cmd can only be freed after it is unlinked under the lock */
+		cp = cmd->param;
+		powering_down = !cp->val;
+		break;
+	}
+
+	mutex_unlock(&hdev->mgmt_pending_lock);
+
+	return powering_down;
 }
 
 void mgmt_device_disconnected(struct hci_dev *hdev, bdaddr_t *bdaddr,
-- 
2.53.0



