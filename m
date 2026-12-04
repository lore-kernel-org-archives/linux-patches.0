Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385388;
	b=pVs6Tiwm9wHgZw1hYLra5+G3y3ihVWmwH5h0h6WWe529D2BJ6mQR998PNLc6GJO+l1bK
	 XmpLBpEInOLQo5Pgy09MVvR9eTF6cEqGNQVbbUrqj2JqY6bWzo2iDswD2fH2Z0Nv0IUuM
	 9lxK+KvVKgrzOaGL9Qp2kig4N2PQcVoOQy01vgQ9TBhqhsBMZbvqX6H+sgLGQW11YG4bx
	 yzsyHcq1QQd0p+p6Wcjrw5g606/6yCBL3QD921c+XTvynKwfqtO2wfgSAu7fWvQvnsnf2
	 fwa1lNhT7cJzkSpgN3qALQJ2heAjQcy7iJ7lNjx44bwXSaL/PK71up/2Jxs5JFjPErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLdoLM/PJnspTuw2gRAAbY2OqmiulJBBOGC4o2YctgA=;
	b=VszlXabv/hcGZgdqzHffAXty+/qtoX5mektgUnZeEYWjdiRhqZyj7w3bVq39tfKZJi0V
	 /iasXLJFsvwIusDbLTTz9y5QA+qr/YLJQbmF3qXy+fXVHsb1ZZHIMRqNEuNA+g5fwVOJu
	 WEwSovDUxclZuT5UBe9+ni+m6YvV+k82tzd7L951SY1OBcvc7Fdb14kr0xCXFbZrRfAgK
	 aM2It1SHcjwTfX+VkC1Li+1+KrPSHIg9H6PSlduDjLkxAsAGN/75ouqN3OzzBL+BvkjqU
	 m/1YjRQDG92T7qayoGUhD6OS40PVgjtnPW8MA7YUB3hY1tjdyxsNjMs1tef+3Uzajag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Ke/d/ICt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DE0606A322;
	Fri,  4 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ke/d/ICt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBC11F000C2;
	Fri,  4 Dec 2026 11:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385388;
	bh=hLdoLM/PJnspTuw2gRAAbY2OqmiulJBBOGC4o2YctgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ke/d/ICtMbL8mljxsXimvlafslavMDfQ0x4Fi9esj6KAN6e9nXLeNvjr5WwlBd8eO
	 fexrt0px/E8AG0jAaB0kAm0PKuJ6jB++qFiwI1uwsjcsFNS/61QbaTOMDzhLYOX6hj
	 Y1aySf9DJ1W3fDjbYk51ydDtIE6fbc5VEjAT8Aic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6 0535/1167] Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
Date: Fri,  4 Dec 2026 18:59:22 +0900
Message-ID: <20261204100715.988925487@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit eeca795cec6d9c6c193c2c1bd0cb26cde44f9fc3 upstream.

qca_debugfs_init() creates an "ibs" directory under hdev->debugfs and
stores pointers to fields of struct qca_data in the debugfs files.
qca_close() frees qca_data without removing that directory, while
hdev->debugfs is only removed when the HCI device is released. The HCI
device can outlive the driver data, for example when an HCI socket still
references it, so reading or writing one of the ibs files then
dereferences freed memory.

Store the directory dentry in struct qca_data and remove the directory
with debugfs_remove_recursive() before qca_data is freed.
debugfs_remove() waits for callers that are already inside the file
operations, and any later access fails with -EIO instead of reaching the
debugfs helpers. This covers the two writable files as well.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261102113654.8724-1-25031212351%40stu.xidian.edu.cn
Fixes: 0ff252c1976d ("Bluetooth: hciuart: Add support QCA chipset for UART")
Cc: stable@vger.kernel.org
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/bluetooth/hci_qca.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -159,6 +159,7 @@ struct qca_data {
 	struct delayed_work ctrl_memdump_timeout;
 	struct qca_memdump_info *qca_memdump;
 	unsigned long flags;
+	struct dentry *debugfs_ibs_dir;
 	struct completion drop_ev_comp;
 	wait_queue_head_t suspend_wait_q;
 	enum qca_memdump_states memdump_state;
@@ -650,6 +651,7 @@ static void qca_debugfs_init(struct hci_
 		return;
 
 	ibs_dir = debugfs_create_dir("ibs", hdev->debugfs);
+	qca->debugfs_ibs_dir = ibs_dir;
 
 	/* read only */
 	mode = 0444;
@@ -725,6 +727,9 @@ static int qca_close(struct hci_uart *hu
 
 	hu->priv = NULL;
 
+	debugfs_remove_recursive(qca->debugfs_ibs_dir);
+	qca->debugfs_ibs_dir = NULL;
+
 	kfree(qca);
 
 	return 0;


