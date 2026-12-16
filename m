Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433565;
	b=e1GLuk37HU12pV2P5SOJqHftaceocgzZ8gLmFuoKirHBzn35D7kh1SAFd3nnB7i4RIh2
	 TpXbJZxh+H4UzKAqdlVQHdSt+CU2vgyRSR4IBK/kXYOwHBly5QetruVz55te82CDNqmCG
	 Ss++XJ5H7gfPetBedG7SWH/mWniwM0fYoEFZzsiztthrL9W3MwoZ4q1p2s4SrxzOhGqth
	 4b2olh+/lDRGGuSUkF4Ngt1jK9F0Be6T9wkz0+GjxPusHntA/y+N2855XJeLkE2A9MIRI
	 sr+CtQs0iBLhiy9bpk7tODFKaZWUN8LQMt6e4UtYIeJkkFTi9GlNvO8Jc48IDRrX52g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/WylWErpSuK9r4FBUe9AaL6/hQirFoJ+K3JGs9N7O54=;
	b=Rz7ofEGkKumDaawzNIhdBqIV8f7J6/TWMbhBKyKVThDKEi63a42mBLYfM9MzIb4SsjhW
	 wfQZ8mnx6Kk4Mk52rUO5p63LgBrTU64VvmorHqNHKK5YPGTtkvfhyUmUUQfcpaxQbD/E2
	 hsTHFjUuDhwbLFIt/qlbyIaZjr/52zAxEKUf8MfTejlu4boIHlDCCGadvSZV5FHA9ZSQ7
	 u1XFMdjZkOl1YaugruHClrE7hNeoUAJoLpsg4/2CkhJFvy1ApA5lSYJp++Dg6Uq2deMwc
	 2nUg8X3001hDr6VOeSKv6IjdXC+j6MghxeBmfdtpMq+Re1gTVCyafCZvyTXCUmy7kKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IavwcRG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A60606A31D;
	Wed, 16 Dec 2026 15:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IavwcRG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C0C1F00936;
	Wed, 16 Dec 2026 15:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433565;
	bh=/WylWErpSuK9r4FBUe9AaL6/hQirFoJ+K3JGs9N7O54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IavwcRG9YgjCiwlvhwfQV/bPl5v0mDiSLO7dS4sp7B7OXj1dQdo4XvnyBpiSGG/1r
	 FZplqohmkfki53FzX5cCofTlZ4RIIP0vjtLcxdd4KV0WXn6ag7H28GVUQ2wOMGPho6
	 EyIwDeur8UXtm7cPnudPq5RZiRRjRqdf3KxaSCIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Weihong Guan <weihong.guan@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0251/1124] Bluetooth: hci_core: Add hci_free_adv_instance()
Date: Wed, 16 Dec 2026 15:39:52 +0100
Message-ID: <20261216145348.770892577@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Weihong Guan <weihong.guan@gmail.com>

[ Upstream commit 8b1eff978e66efb5ed66b79591851203d05ab303 ]

hci_remove_adv_instance() looks the instance up by its number and then
frees it. A caller that already holds the instance, found some other
way, has to look it up again by number to remove it.

Split the freeing into hci_free_adv_instance(), which takes the
instance itself, and have hci_remove_adv_instance() call it after the
lookup. No functional change.

Suggested-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 4dce35adafb5 ("Bluetooth: hci_event: Find the owner of a terminated adv set")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_core.c         | 24 +++++++++++++++---------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 4d984ff3ba3a0..6f9baac86bbe7 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -1931,6 +1931,7 @@ struct adv_info *hci_add_per_instance(struct hci_dev *hdev, u8 instance, u8 sid,
 int hci_set_adv_instance_data(struct hci_dev *hdev, u8 instance,
 			 u16 adv_data_len, u8 *adv_data,
 			 u16 scan_rsp_len, u8 *scan_rsp_data);
+void hci_free_adv_instance(struct hci_dev *hdev, struct adv_info *adv_instance);
 int hci_remove_adv_instance(struct hci_dev *hdev, u8 instance);
 void hci_adv_instances_set_rpa_expired(struct hci_dev *hdev, bool rpa_expired);
 u32 hci_adv_instance_flags(struct hci_dev *hdev, u8 instance);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 4b8538f8eca1c..ac18c32de4ed1 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1665,17 +1665,11 @@ struct adv_info *hci_get_next_instance(struct hci_dev *hdev, u8 instance)
 }
 
 /* This function requires the caller holds hdev->lock */
-int hci_remove_adv_instance(struct hci_dev *hdev, u8 instance)
+void hci_free_adv_instance(struct hci_dev *hdev, struct adv_info *adv_instance)
 {
-	struct adv_info *adv_instance;
+	BT_DBG("%s removing %dMR", hdev->name, adv_instance->instance);
 
-	adv_instance = hci_find_adv_instance(hdev, instance);
-	if (!adv_instance)
-		return -ENOENT;
-
-	BT_DBG("%s removing %dMR", hdev->name, instance);
-
-	if (hdev->cur_adv_instance == instance) {
+	if (hdev->cur_adv_instance == adv_instance->instance) {
 		if (hdev->adv_instance_timeout) {
 			cancel_delayed_work(&hdev->adv_instance_expire);
 			hdev->adv_instance_timeout = 0;
@@ -1689,6 +1683,18 @@ int hci_remove_adv_instance(struct hci_dev *hdev, u8 instance)
 	kfree(adv_instance);
 
 	hdev->adv_instance_cnt--;
+}
+
+/* This function requires the caller holds hdev->lock */
+int hci_remove_adv_instance(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv_instance;
+
+	adv_instance = hci_find_adv_instance(hdev, instance);
+	if (!adv_instance)
+		return -ENOENT;
+
+	hci_free_adv_instance(hdev, adv_instance);
 
 	return 0;
 }
-- 
2.53.0



