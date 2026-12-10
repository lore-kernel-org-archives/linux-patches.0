Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917419;
	b=3RjF+GDyuAI0UsME7QQ3FC0Zta3GZsw4WK9HunpBBkJly2eu70/4GNjf0o2jdpQJY4y8
	 3T/8bcRIjBZd0Antp4fRFb0j0IAAzDNbd5lf8h2hzrM4w5t1Y9+2L9/eopAqUkgWAbXzR
	 wiUZ+kLXeX6rIvmUVRpZ+0ZtN0J+uc6qXh3wTIzTc/N3VQ5d9q6AEoF74a2IJVcIJiqBA
	 Ie2+N9XWsERJ/vWHrSeLy7kPU5IA2LETlHSh8lgt1LWKIcLFhkn1oGqrGeHHnEISyn8rn
	 KtO2/uu5rypbE9LTOAJXc8vw8oNc/dTgpPecI8LqJ6uHbB9q+j4X3GuA18YbvDiLYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8E562LiV4kcMCHr04kb8LVQx1flGN2e6GQmYd9Ke6h4=;
	b=2ESwrBbPpsHW7Oo/M08l6VHgL7ejhMv3Fpf/FEdmm/6XhckJLsD0OG6dbbGHzPurxnkH
	 lUiVfkOBRO4v3B3UsOGIdiTcLGnrlgnM1+50CfcPuTx8cyArkWROR8u8piVrkp6MSUCAO
	 hPvnCKCuvSu9BskbnXvFXLQXhtBHJ9s/7dZEJEXTIN7ZhSZTvtmjU2tBuvlGLUecEUwyF
	 yZYtHKsw731DAglIYKfMsdOsT4ot34XD05XzwusKxk7VrcZ/i1Kf8W8t258LiwMhGREqI
	 SdsdAG1JHJfWaky0bnMwNqtZqgmFF4PjcBFAQtm05dmvnumGuG0WiOQG/2LomTILhWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uF6Yednf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B59606A31A;
	Thu, 10 Dec 2026 15:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uF6Yednf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6DBF1F0092B;
	Thu, 10 Dec 2026 15:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917419;
	bh=8E562LiV4kcMCHr04kb8LVQx1flGN2e6GQmYd9Ke6h4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uF6Yednff/goJig+d37LzPvXI8HL7r+AcZb36Hua4hCH6h7jfhjBRFNxIKIYrldAE
	 PuQA5clUnCWiXq22Ht/f79Peadgox7r5M8V1EeWGofC0ObknA/xabpMj4qVak0qUpY
	 pRP7VJK3yK3YpdbaMYTZmykfmhX0TZdSxWBR/OBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 222/443] Bluetooth: validate retained LE Create CIS command length
Date: Thu, 10 Dec 2026 14:37:05 +0100
Message-ID: <20261210134026.045893831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

[ Upstream commit 1eb52f35fc8fb06ab7f2973fff29cba81f96b947 ]

hci_cs_le_create_cis() retrieves the parameters of the previously sent
command without their length.  It then trusts num_cis and walks the
flexible cis[] array when a controller reports a failed command.

A five-byte HCI command containing only num_cis can therefore make the
handler read beyond the command skb.  KASAN reports:

  BUG: KASAN: slab-out-of-bounds in hci_cs_le_create_cis
  Read of size 2
  hci_cs_le_create_cis
  hci_cmd_status_evt
  hci_event_packet

Add a length-returning saved-command helper and require the fixed header
and complete CIS array before walking it.

The reproducer no longer triggers a KASAN report with this change.

Fixes: 26afbd826ee3 ("Bluetooth: Add initial implementation of CIS connections")
Closes: https://lore.kernel.org/linux-bluetooth/179317462624.87574.6271582002629080499@stu.pku.edu.cn/
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Adapted by making hci_sent_cmd_data() a wrapper around a new hci_sent_cmd_data_len() since this tree lacks hci_cmd_data()/req_skb, and dropped the missing "bool pending" context in hci_cs_le_create_cis(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci_core.h |  2 ++
 net/bluetooth/hci_core.c         | 11 ++++++++++-
 net/bluetooth/hci_event.c        |  7 ++++++-
 3 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 1bac0d11cf9e4..9b86ee07eaf8e 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2016,6 +2016,8 @@ void hci_send_sco(struct hci_conn *conn, struct sk_buff *skb);
 void hci_send_iso(struct hci_conn *conn, struct sk_buff *skb);
 
 void *hci_sent_cmd_data(struct hci_dev *hdev, __u16 opcode);
+void *hci_sent_cmd_data_len(struct hci_dev *hdev, __u16 opcode,
+			    size_t *len);
 void *hci_recv_event_data(struct hci_dev *hdev, __u8 event);
 
 u32 hci_conn_get_phy(struct hci_conn *conn);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 7fd5e63cfb60e..36b1c20b788e1 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3148,7 +3148,7 @@ int __hci_cmd_send(struct hci_dev *hdev, u16 opcode, u32 plen,
 EXPORT_SYMBOL(__hci_cmd_send);
 
 /* Get data from the previously sent command */
-void *hci_sent_cmd_data(struct hci_dev *hdev, __u16 opcode)
+void *hci_sent_cmd_data_len(struct hci_dev *hdev, __u16 opcode, size_t *len)
 {
 	struct hci_command_hdr *hdr;
 
@@ -3162,9 +3162,18 @@ void *hci_sent_cmd_data(struct hci_dev *hdev, __u16 opcode)
 
 	BT_DBG("%s opcode 0x%4.4x", hdev->name, opcode);
 
+	if (len)
+		*len = hdev->sent_cmd->len - HCI_COMMAND_HDR_SIZE;
+
 	return hdev->sent_cmd->data + HCI_COMMAND_HDR_SIZE;
 }
 
+/* Get data from the previously sent command */
+void *hci_sent_cmd_data(struct hci_dev *hdev, __u16 opcode)
+{
+	return hci_sent_cmd_data_len(hdev, opcode, NULL);
+}
+
 /* Get data from last received event */
 void *hci_recv_event_data(struct hci_dev *hdev, __u8 event)
 {
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 4aba79ad6dd84..baa2a1ac3ba51 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -4276,6 +4276,7 @@ static void hci_cmd_complete_evt(struct hci_dev *hdev, void *data,
 static void hci_cs_le_create_cis(struct hci_dev *hdev, u8 status)
 {
 	struct hci_cp_le_create_cis *cp;
+	size_t len;
 	int i;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", status);
@@ -4283,10 +4284,14 @@ static void hci_cs_le_create_cis(struct hci_dev *hdev, u8 status)
 	if (!status)
 		return;
 
-	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_CREATE_CIS);
+	cp = hci_sent_cmd_data_len(hdev, HCI_OP_LE_CREATE_CIS, &len);
 	if (!cp)
 		return;
 
+	if (len < sizeof(*cp) ||
+	    len < struct_size(cp, cis, cp->num_cis))
+		return;
+
 	hci_dev_lock(hdev);
 
 	/* Remove connection if command failed */
-- 
2.53.0



