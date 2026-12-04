Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380091;
	b=yRGFlsfuaQOpELPGkrlrrmbKYlRLUEhrD8ts4sI5sIGeo8sbxSTARR+bmilPysSrF7tH
	 rSNzPScqh5G0Vfo1r6s2FiDzI2OKT6uKigs4q+IJJSi6IfpO/gur0aDMQ9myw3j5vFaPr
	 55HavxNjakxC3CSgFx4/3XKzOYBSJC5pTBmoUqoZfFcweaOiRcJOon7CI7pWh+Edk3Vej
	 /0RlU0MmiMLVmQea3Jw+XOEmOMPpLRekj4j7xhW53dt0+PrDtxNOPk/WCjqbKusi6CP51
	 P8bXAvqlj+l6JywNyq0Y+opt12VIdoqVA5PSUvcuujSNl/Z6Y3Ua/vyYYG6TQVnoxPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H025oVODt7DE/W3DSq41gEvhcvryWdrW+c2rdlzlfXA=;
	b=l/4QC1gQsdo/KqLcUbKuwRzu2/crOWRugN6A/zQo+Ujr7ZwjsWZAsanlI2h6jqLbgTDd
	 qAgTFGkkaX9YvwVGcUIh08rRtcBKfnmlhovGDQp6I7nabFHrLNay5AME6JuFk93fzwXqd
	 zSk7+VMV7udidK4tWictWn38TVYc4UIDihJp89xmqtMjPoRYA4Xmm/uAOnCOahOQROnTl
	 crSRQ7O8CMiagDghrdsgoIruC6/9WdvifnLhgpWLtyKyh7DzvbBhuRZuA5W+q7huW3faM
	 S9cFAobJUROqjFQDlEpqnyw9QuFPtk+H+1RGRCpJFuW+T72GlTScBAqnMfWBRJrQq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YvJsDNMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9BC606A697;
	Fri,  4 Dec 2026 10:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YvJsDNMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE681F00A12;
	Fri,  4 Dec 2026 10:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380091;
	bh=H025oVODt7DE/W3DSq41gEvhcvryWdrW+c2rdlzlfXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YvJsDNMZocvRoplovJ64apRQJckML2cGQ+WZWuRffgUo+A3UrvpNsBbUTKQ3PPckT
	 b9vTmxzqe+3qscU3pB0q+z6ctjK3bnWrjIjs4gDhyrxYpBG+FPGyPSe7x5Yx5s1ngR
	 EWteLMEXBbWzC68n1xWEFOtOlRM/7R0Io85dp9Ho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 121/742] Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
Date: Fri,  4 Dec 2026 18:59:45 +0900
Message-ID: <20261204100638.340683176@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 83a1454b85b4d..502f6deb54446 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -10399,19 +10399,27 @@ bool mgmt_powering_down(struct hci_dev *hdev)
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
 
 u8 hci_to_mgmt_reason(u8 err)
-- 
2.53.0



