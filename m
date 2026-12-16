Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433740;
	b=NKUDb7Yq75diveQay5PlhNx+FcoJVJFCybKy2ZplQvdinuMngzJjPkqT0gIHlGmkjoUM
	 ptQu3ZBRMMu61vjj8Brsj15Yd3HwtOjo7eGPSouhUGsLLUylEihI7QqsUMUjpEW3eyjdt
	 9zJgmtIGTE3e1QUO/3MIzcGV2CMdnSAN7v4BUFo41rsFluiJyCqHE+CuJk508TjlMvm5v
	 85R2KIvV2SrlCt7ALZHO5Oj+DNbnsU0W4zXDNvi4z9Zn/CvjdHRPiaORmxy1uuoVFH6An
	 Ts9tFVw8WmOCGbmVJ4Yrva8oKPJVt/ffjNoFTBqVtMmnSygR0HpYRyn/UTzZ6MYUrvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3J16C3+uAXOe9wyylKKGZXqXsJW5mEkkoBPcOP+s9fY=;
	b=H5Mnq6HEVJ5CftK3X0xzSGJTOFfrTszIXBGw/8AKIjmJp5UMVtqpMJEqzHVw0TCw0fjP
	 vg+DVjWiQ7eYeqUSQ+fhVSDnLmscq1cndOnirji3vRagkeqeJ66uJy3Hi6OV5FnMoevN9
	 8F1LfMEOmISn8w1WoqwfWwYQlbY8z4Izh6j1kMfPP3MrYFdxrD1ysEvbc/cladPi9gMzf
	 cEQPkTX3g72DQYuROsEzFLmeH/dvyAzkxibsksdFCjShxapOzXtdY1CVAJ4sYW8H02XnH
	 ZxJpA4zRvjI9e3VSUzpB2u2nYWrxmySrKTbfrA2cYkFa/w2dyfj3qDcTB3eCD04PU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Ni5YH//Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3DE606A322;
	Wed, 16 Dec 2026 15:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ni5YH//Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC89D1F01565;
	Wed, 16 Dec 2026 15:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433740;
	bh=3J16C3+uAXOe9wyylKKGZXqXsJW5mEkkoBPcOP+s9fY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ni5YH//YLit9FBL542VLyF847/KI/8pTsnFxzGoB9iFsMR1MCE1hiNVzi8RX5psB5
	 NbJzyDad8ZWPtM/TIlWD3BQADxBILdgB8FfCWTmV3YOc/xXvCQU8pfSn7qmoO8OpqT
	 f8UHpgilHTWYgVCoL6IhrFSRyp5U3iEq4Fb7vYWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0312/1124] Bluetooth: hci_conn: Free the unset handle when adding a connection fails
Date: Wed, 16 Dec 2026 15:40:53 +0100
Message-ID: <20261216145350.266442256@linuxfoundation.org>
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

From: Jeremy Dean Clifton <deaner92@yahoo.com>

[ Upstream commit 1f150a0bb8a1a2302f6895ac410f0aaaaa63b756 ]

hci_conn_add_unset() reserves a handle from hdev->unset_handle_ida and
passes it to __hci_conn_add(). When __hci_conn_add() returns an error,
no hci_conn exists, so hci_conn_cleanup() never runs and the handle is
never returned to the IDA. It stays reserved until the device is
released.

The Sashiko AI reviewer found this while reviewing a change
that adds another error return to __hci_conn_add().

Free the handle in hci_conn_add_unset() when __hci_conn_add() fails.

Fixes: 181a42edddf5 ("Bluetooth: Make handle of hci_conn be unique")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 449a5b5800297..54ef17b0764a0 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1210,6 +1210,7 @@ static struct hci_conn *__hci_conn_add(struct hci_dev *hdev, int type,
 struct hci_conn *hci_conn_add_unset(struct hci_dev *hdev, int type,
 				    bdaddr_t *dst, u8 dst_type, u8 role)
 {
+	struct hci_conn *conn;
 	int handle;
 
 	bt_dev_dbg(hdev, "dst %pMR", dst);
@@ -1218,7 +1219,11 @@ struct hci_conn *hci_conn_add_unset(struct hci_dev *hdev, int type,
 	if (unlikely(handle < 0))
 		return ERR_PTR(-ECONNREFUSED);
 
-	return __hci_conn_add(hdev, type, dst, dst_type, role, handle);
+	conn = __hci_conn_add(hdev, type, dst, dst_type, role, handle);
+	if (IS_ERR(conn))
+		ida_free(&hdev->unset_handle_ida, handle);
+
+	return conn;
 }
 
 struct hci_conn *hci_conn_add(struct hci_dev *hdev, int type, bdaddr_t *dst,
-- 
2.53.0



