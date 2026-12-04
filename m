Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383305;
	b=lO/jLcRW6gJwqrVwKZW+jlC+R192Fu5E4r6NVV9CIPqTOW0rIeNcLGNmXOYl1MJlWi32
	 odYZVWHW4SL7fvFMq0y8ZbpvgHbA3DlaYYx3iNbJbwRDKKLR+mrdCvWp9g5I26UhuH3Dl
	 H6aA8/5aV4hWRJvpfIr1ND2TGEPd/ykVryfBYPiSCkY943yEmJONNPAtCkIuP1xdCerpp
	 auyJ3e8RY9L3W4v1vA6HS8g123VM53qFmTc3OFPaVl8/V/O9+ZuQgd6zV4ScIEkxqk/aJ
	 HkzpYKNWkDHbBeAa1nqEBdMIdMEY4/I/Hyb3cOjyPpLNX77Cx+og3W6XNqYTtHvlyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kQzRF76QMISzqNdKf+yxWtIKeTU9tJep8hrHeIk2WdQ=;
	b=ErQo8xLGAZrE+5fHwv/mVCjTYpJBPA3adYNfzcO+eAYMVUN83QUiSddul8qUcG9NYJn3
	 H/bzyD+ArdNxXs6OWJbWhQcBKspoorcASar7rMtQr8q9RGdW8+1jJ8szrEjxvVnGe1fV2
	 QP+awgZDwmiJ9lC9+WMCCPhoaKMzx27kcJN5i61rb3aLePq9K/P5Boy8kqUsYm6kQ3O9h
	 79/0sTpHN7ru6B4b7pErJBFMqiVdSYVAb1CLAVmzzeIaRO4iczVT1orFhMphY7Z93qYCn
	 8Fn5u7k2lw+CUfIZ3R/rV8pGVQomdgFmOjszhMc/gY2C3sdKU7O8O08ThqgjSssZpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jaDpTuX2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67739606A322;
	Fri,  4 Dec 2026 11:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jaDpTuX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82CE91F000CE;
	Fri,  4 Dec 2026 11:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383305;
	bh=kQzRF76QMISzqNdKf+yxWtIKeTU9tJep8hrHeIk2WdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jaDpTuX2B9quWeCVYKCjN+gL+ps5Et8SbQRwtaNcNi13kamuIxEpjBgIk5qpSSWsQ
	 DAl561PFidL5iKT50okvLtrrP3eorfJfbTTsbR2Vq77mbeASgPC2FJkA/uhgmTt7cm
	 ylOH6Kf8Uy9Q2my/cCRZlzLcUE/+leK5nbDm7clA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 168/555] Bluetooth: mgmt: Fix read_index_list() buffer overflow
Date: Fri,  4 Dec 2026 19:03:31 +0900
Message-ID: <20261204100614.616400981@linuxfoundation.org>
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

[ Upstream commit cfdd650c5dabbd2f59a0e916aa8ef3f1965a3b4b ]

The first pass counts only configured controllers, but HCI_UNCONFIGURED
can change before the second pass, which may then write more entries than
were allocated. Size the buffer from the total number of controllers as
read_unconf_index_list() already does.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-7841362e-9b8f-465f-aa22-e99c315231e2
Fixes: 73d1df2a7a10 ("Bluetooth: Add support for Read Unconfigured Index List command")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index fa91db7dab4f4..43ccc91ef7027 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -445,10 +445,8 @@ static int read_index_list(struct sock *sk, struct hci_dev *hdev, void *data,
 	read_lock(&hci_dev_list_lock);
 
 	count = 0;
-	list_for_each_entry(d, &hci_dev_list, list) {
-		if (!hci_dev_test_flag(d, HCI_UNCONFIGURED))
-			count++;
-	}
+	list_for_each_entry(d, &hci_dev_list, list)
+		count++;
 
 	rp_len = sizeof(*rp) + (2 * count);
 	rp = kmalloc(rp_len, GFP_ATOMIC);
-- 
2.53.0



