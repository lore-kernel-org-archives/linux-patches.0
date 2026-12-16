Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438150;
	b=d0YWWZhEnQ2xKLmo/r6B+bMtN84Jq6ggC1H0zJJondMWMHvGPNw2gA9EsCfpL/JmF0Mt
	 LOWpSfkbIUiughpDHPG86K8+6Hu0AurpSyskvET8gfvO0xUu7nqTKRQvh979Ee2R0Ba8z
	 YXN7IiXi8NZwPSSBMQgQaysCT4Kdo6YRkpXq7T+naWfCrbm7bHWKBT+gTT00w+KX1X7L+
	 etWjVbSoUrwx5VWZgQUtowyPboKXeXBK8H1z72krv4/tgGz/jAKrqxSmQVteEoVXiulA5
	 tPMjS/DyA6Z3xqjnoEinCzgJF0E2fCTcPZFXyFHtz0mDLDVVOCapbxWNf/CoewEh6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+H5knJAMI7cY2P/ZAg+Y8zIGxr1DOGpbmMT4a4NyaQA=;
	b=NIkcxTHtgRPiNQL3Mvnbfbe0bGkCFQi2cRT+muOVtGqc/wQ+nZaPS5uyKdaMjr2DDmfE
	 WvVjNljaO7ygIVbzBG5f+KZ6MH4fYQrpYjM77h/Ec3Cfvdhfb2LjKi4Gwl0YLvLb6dgu0
	 pFL+RssOmNh9DpPd+umHA3ARssemJ9LXVhh1I7WlGgA1W7sKUMuICwC7wQxG+W8sUCiGu
	 baJTfPWceNjZNseEaXK3OjaNZx/K8wdR0Bs4ME4l+6VgkWkzNNnzdjVW4ydgWzdce0VfF
	 9ZzhCWGm9rybDOIurmEnyZl3JI5tZK83KxolV1WphksDUdZiK6J9MAHaMWEUw/bHdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7+aHctn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82372606A31D;
	Wed, 16 Dec 2026 16:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7+aHctn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D821A1F01562;
	Wed, 16 Dec 2026 16:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438150;
	bh=+H5knJAMI7cY2P/ZAg+Y8zIGxr1DOGpbmMT4a4NyaQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y7+aHctnDryCoPdZz3WoLwARyuNqvxxrWnIF1IauWzgu7Bll7VHLzrss9jmTlqnGH
	 wFNOQ8kGQTfmd/pelZww37sQvWA2vJsaA1XsfqfCWBNLGeGamXZpFgbYDxHOZyX8jn
	 L6JuQxOzR8jQw8LJx4snkmRVZ3qGvX3smSqKMa2Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Weihong Guan <weihong.guan@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 241/986] Bluetooth: hci_core: Add hci_free_adv_instance()
Date: Wed, 16 Dec 2026 15:41:40 +0100
Message-ID: <20261216145335.199309645@linuxfoundation.org>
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
index 1f6a43850bcec..a1de9ca52d799 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -1906,6 +1906,7 @@ struct adv_info *hci_add_per_instance(struct hci_dev *hdev, u8 instance, u8 sid,
 int hci_set_adv_instance_data(struct hci_dev *hdev, u8 instance,
 			 u16 adv_data_len, u8 *adv_data,
 			 u16 scan_rsp_len, u8 *scan_rsp_data);
+void hci_free_adv_instance(struct hci_dev *hdev, struct adv_info *adv_instance);
 int hci_remove_adv_instance(struct hci_dev *hdev, u8 instance);
 void hci_adv_instances_set_rpa_expired(struct hci_dev *hdev, bool rpa_expired);
 u32 hci_adv_instance_flags(struct hci_dev *hdev, u8 instance);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 8f31efe7fa23a..eea58836e1fcb 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1701,17 +1701,11 @@ struct adv_info *hci_get_next_instance(struct hci_dev *hdev, u8 instance)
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
@@ -1725,6 +1719,18 @@ int hci_remove_adv_instance(struct hci_dev *hdev, u8 instance)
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



