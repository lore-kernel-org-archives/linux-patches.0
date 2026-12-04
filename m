Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386190;
	b=yNsk5P+GWjEK5MhooXw2WVbXPN1uUqL2XBi+/XqgNkLws7k4bGyJkUvqizByeRqRLqAs
	 FHuM5EOGhQe5uEJ0HWhu+b6RPeDrLUyUZA18cBmSXXlRgBuKjw42prU8dRq/kK/cV7DgM
	 sbMcSzoiaH7PXuERrZleL5RjqZKX3AFGy3C7/kW/LTzQ/6djD5ZTuVjLN35oS17Tpvy1n
	 PG/QgaJpBns6sJD95CrSHhD7+On/m1FvXzDtbmVR8LDpt8UrwvQI5RauMYRqx1Z8Dbuc0
	 eEc5NRea87+aMBJLb5qKFlUkmCPt/VHZIK9VPcDw6xRHJCowIjRY+NXhpDIfVfVTojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIw11VvnVujabv9GZ2mh+VMUNQWwxzVa10ivS/969eI=;
	b=cjjHDZXkE5eAjXR41wF+7onozPmbx2peqj090ey19JhdEyobKC4TrHVX09ve+apN0vFl
	 0Mp1b8X/xbpg6cGSvTdxBDE8DRFWGqn5QH9lHtSF+/kXUFhmu43l9azQuP/XZt4BA5JYT
	 tz8iTdqkRJ7n1TMZZEB+1QivLftTI8DfHhn+eSROx8MpQ/9YojR2pHg/ioVJRIaOgtUdU
	 1Ekp7qOnlva5NIVPNheNiFG5Tbx482rh7TNanwlVFo9eUtJhQXzDOm+Bo9bUM1W2uIqqf
	 EBv2xQ1y5oOUT6DZh3yyiySrKOQF/gFI+Bp5naq6Bkt8eNFrR6D0r5Vpm7ET2WkBEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TactLkH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFC0606A322;
	Fri,  4 Dec 2026 12:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TactLkH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0DBE1F000C2;
	Fri,  4 Dec 2026 12:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386190;
	bh=AIw11VvnVujabv9GZ2mh+VMUNQWwxzVa10ivS/969eI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TactLkH5LIl7SS4NmBKhAUZKJGwyjpQO5h3dxSPqMpURhfW16AJs6Z22LZaZVg/d6
	 f9yMn2sbhErcwzkvTq900KKBnBQhSMeoR2zcrIQa/6FZed7C+WoYl9D+k0OIstBG8S
	 Ba1oYoNvUF4HmyyONA2JuHKtsoD2E4twNWqAF3YQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0865/1167] Bluetooth: hci_core: Take req_sync lock in hci_power_on()
Date: Fri,  4 Dec 2026 19:04:52 +0900
Message-ID: <20261204100724.642882606@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

[ Upstream commit 6a296a4658124490d7dddd2b751e5f9ae5c5aec7 ]

hci_powered_update_sync() issues synchronous HCI commands but was called
without hci_req_sync_lock(), racing with other request users.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-1baf7393-3aeb-4fa5-806f-19cea743b9f3
Fixes: cf75ad8b41d2 ("Bluetooth: hci_sync: Convert MGMT_SET_POWERED")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 9d1946e877315..7b198f73599e3 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -945,7 +945,9 @@ static void hci_power_on(struct work_struct *work)
 	    hci_dev_test_flag(hdev, HCI_MGMT) &&
 	    hci_dev_test_and_clear_flag(hdev, HCI_AUTO_OFF)) {
 		cancel_delayed_work(&hdev->power_off);
+		hci_req_sync_lock(hdev);
 		err = hci_powered_update_sync(hdev);
+		hci_req_sync_unlock(hdev);
 		mgmt_power_on(hdev, err);
 		return;
 	}
-- 
2.53.0



