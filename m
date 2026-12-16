Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438310;
	b=whOOsB3zqvliBdPGBv3ttabUfy2G8Sm6Ds1lMmUP1lLdLpfvuGH9sj7+kbv+dcNwHApJ
	 vKgTS1YLWRYB1Mf1lFFuPWH4zXPddNBWLMgGHw2DbfMnDve1nbITLEduYHGUy4+7sU/2L
	 Eb1W/KW6oqTc7C/mhelHc6t4vPBLJ2E2/kULG6qGhyZprD0iQFLRaoD2DVuaSv6hlCzRK
	 6lxQDPNXCkMFrq6eHX9Hui/Gpswyxr0Rorpif8udBJuZIC0Tv72vYAEQmxdT04NDn2kBy
	 MPD+LmVLqxVCBXZJ+PkXvNodBTOEiilw1OQJ95Ml4Rk9NIGu+KBxoWqVc7ltSk2dIjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIQPrzygUSCA7VFltoEL7+S9ltTmwEC4yb49A8xagXk=;
	b=3JSwEaishIwQi05/LPN4pdu4g5AE9SkeNsm4iEF7z0OhPc3pVTv9B1FV+afLFCTid+5C
	 hnkBNbx1EPN1dDDJbSMYJWvdXU2Pdn+Yfp7S49mo6cAxnxe6iPPVG5yogByptdcRgjDk8
	 diudwORWx34hxdQDsoC1RNm4Tjat6VBo93TkNwXebVTPUs/BHKl0szhXg24LMJD0uZtf7
	 iI5Zmbd+1wcCnjbY5iq7mJ7nqwpgBqYCx/OdPlqED26QgtLzLDaDeOG3587T9rTfRwbW9
	 VfuEwBOk9G5pYvQGpDvti4w1w+6o4Kzl4pyvcPzvxlLQW1djRKSVYtqNZzb9z4IX5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xw74DJyu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39CC606A320;
	Wed, 16 Dec 2026 16:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xw74DJyu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD331F0156B;
	Wed, 16 Dec 2026 16:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438310;
	bh=RIQPrzygUSCA7VFltoEL7+S9ltTmwEC4yb49A8xagXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xw74DJyuFlhavP4gwDs4Xt3EF4PbgdivtVY9/xNLYDVHm1e3VJWZXGceV0ZzLuRsh
	 ujCzAHY90I82VyRpQiDlrtUiWSox6E2GU5AezKMsr4uZ+fqZyFbPw0n/uvCqTNO8hF
	 XXRN8k4ZvpwyGbjVZ+GbwpT4hKKnYYqEg0pY+uDY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 296/986] Bluetooth: hci_conn: Free the unset handle when adding a connection fails
Date: Wed, 16 Dec 2026 15:42:35 +0100
Message-ID: <20261216145336.416267480@linuxfoundation.org>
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
index 17b014f21aaba..2f9221a481526 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1186,6 +1186,7 @@ static struct hci_conn *__hci_conn_add(struct hci_dev *hdev, int type,
 struct hci_conn *hci_conn_add_unset(struct hci_dev *hdev, int type,
 				    bdaddr_t *dst, u8 dst_type, u8 role)
 {
+	struct hci_conn *conn;
 	int handle;
 
 	bt_dev_dbg(hdev, "dst %pMR", dst);
@@ -1194,7 +1195,11 @@ struct hci_conn *hci_conn_add_unset(struct hci_dev *hdev, int type,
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



