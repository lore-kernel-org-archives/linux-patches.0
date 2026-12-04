Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383352;
	b=B2vtBtYeB3ssTUEINZGeV4t7Uou9W/CaT5UqsuxMRNEfhjcMLbVB8wVoBXR51l0HoFpx
	 m2w4iKMrfWLsxv9B8oQh++tU4aL76t+0CrJ+OZSCSq5weTLTmuBOJ0rgexLvTUal02h2g
	 9dJcwE3X4711IdzMPczyc7SiQHeyjoJXY1FPgILipOXq9acAbCtWUebU8Lc2RSr1E/QVU
	 nrc4wUzjIauN8KOMHhO4qQpvemZw7V9+mviwGVuE9O2auocwnGC55HyS9amgpJ73elIjD
	 5aripEVZ10/xv6oC70U1nLU1d4r9NkWBx4gR3BPwk+PAX/0cgWBSwwVsRvrAoVREdHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7R2Q5m6SFOiKNcFN2EiS+PCDLUeggiuMaFR8eGHWDY4=;
	b=g6+Qz7j/4v6lD4qboMBeNOkadvwTw8VtHXMOayIyKxGpeixFtTv3mAbCIag4rKzs617b
	 oulajd3muMBM/bZBO/pR+h0JpxLn05FcKP68PzKLRXTaBOmdyegl48r7Msqz6aftqVUvh
	 5ytMyOvh2xXUgggoH5QMNXTvO8rK56ySdshzDF1Zh+XGJhgcXE9nqO2QDmDoKHbAax7G3
	 7fl36BQ3gZTykJtZr47e4YGsH/LKkhbaX5XXKhjLKeFz2B5CjvNSR1hx9ZLZLe+p6nGPB
	 Nd7quyMqOMzkOj5/4Zaa8MMz436jNSkauMzzHYoO5t1i1B40y2nn1LQE1/ml8CT6MjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y8dc1xjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B975A606A322;
	Fri,  4 Dec 2026 11:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y8dc1xjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F71F1F000C2;
	Fri,  4 Dec 2026 11:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383352;
	bh=7R2Q5m6SFOiKNcFN2EiS+PCDLUeggiuMaFR8eGHWDY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y8dc1xjAvnDQknfBKL30Va3COJc4xCtp8/Jji4A7QYKTdVjxhCxHSZQlX37PdJVbn
	 G6X7B3YAbuqM2nc14FO0J+vnlh2W3iZx8AWfwmPwy/rHfJrS8V7vxsni8wdSPDMHVx
	 vbEBpUCxPuIRxtTVP28XPFRPHCfkbalwidobzmKU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 191/555] Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
Date: Fri,  4 Dec 2026 19:03:54 +0900
Message-ID: <20261204100615.431930643@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index f813ca5480ff1..7cb3ff9ce9906 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -10343,19 +10343,27 @@ bool mgmt_powering_down(struct hci_dev *hdev)
 {
 	struct mgmt_pending_cmd *cmd;
 	struct mgmt_mode *cp;
+	bool powering_down = false;
 
 	if (hci_dev_test_flag(hdev, HCI_POWERING_DOWN))
 		return true;
 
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



