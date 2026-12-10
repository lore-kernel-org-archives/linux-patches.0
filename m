Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912034;
	b=AhHp64AomVyu11SvOZ1Sl/5qUtFRDpGGPfVzkBEfNyUngqeaNtY860GJRpPVWLneNuSs
	 yyKHUjuNea6PKXWK41RcraZYEvpLlg6EvQW8HcaCLP7PBGDuhPus71mWar+Zlhd8A0DOG
	 nc7KbkDmwIsnVF5R6V6aMHRKcjIFl5xEhLfRF7oq7qEmc579EIm0R3vG4LPfqT+9NXUQ0
	 F9LgVnYUBlRtIF8NGt6G9YDG5R5xCg1JfrYXrHCAh1fIOgELRneF4Kf20lBx8YZfSQH0E
	 SrVLwHUENC4U+ysja/k4Plx32o0R15Er7sc2NEw5ScR8qpphsUanq0N+Yycx0bEeF+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XG9Y5HYROYM1FWo6YJYcQPalxegtNY3spyOZ76w92VU=;
	b=w8tk5SsujbKrC/hZPe5WpjF/qHGosfMgxSW1WSuaZ9zWXZ5QcV7cjxEo2JBgqsNwrwPN
	 2iN5lRrigIizTdMp29kD6p6TKH+gxrYhU3fkB/HG4Nx9k25dkOex5BtSAtaXKyiOOSzGX
	 pixeqNfJdHln6MCs8L12juTGZgzEXcEK3p460RKQap5xElqgOshfg4wYSFeAZubBnuZ1d
	 HNPkNM4ZVZXgkheXdq5Mn4598XhS5kQ6Cwyh6CF2n0qVq+GECNXx37RJVvKTLVp00+4vI
	 3MGgOAlUPr0J3zd121/SS9vSMIBO92rlpuwC4OyLDaDkQ/cuyTRdzNt/KE6THOd0I0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Asljpsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F2C606A327;
	Thu, 10 Dec 2026 14:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Asljpsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C704A1F0092B;
	Thu, 10 Dec 2026 14:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912034;
	bh=XG9Y5HYROYM1FWo6YJYcQPalxegtNY3spyOZ76w92VU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0AsljpswoDaTpbfafAeiqtJdwg8dpWpGScF4BXvMQCX0jV4KNNpQGjOYHzHv/YqrF
	 ZJ4dKSyie01v1Kr75Wfmpqq5iBbVeI2Sbapb0kYFjzT49th1sayBvFVhdRXNFr7aM/
	 HqaJzXiXNVZNEntn6wj/921kdO8C8hO8VUYvT2X8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 170/588] Bluetooth: hci_sync: Dont make a periodic advertising set connectable
Date: Thu, 10 Dec 2026 14:34:02 +0100
Message-ID: <20261210134036.476690201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Michal Dzik <michal.dzik@streamunlimited.com>

[ Upstream commit 592031ccf61e07ffbaae4c3d477f1ec9773b6909 ]

An advertising instance without MGMT_ADV_FLAG_CONNECTABLE follows the
global connectable setting, and so does the instance of a broadcast
source, which create_big_sync() starts with no flag but
MGMT_ADV_FLAG_SEC_2M. Whenever the adapter is connectable, e.g. while it
is discoverable, the set is configured as connectable extended
advertising, and the controller rejects enabling periodic advertising on
it with Command Disallowed ([Vol 4] Part E, Section 7.8.63), so the
broadcast source fails to start:

  Bluetooth: hci0: Opcode 0x2040 failed: -16
  Bluetooth: hci0: Unable to create BIG: -16

Don't let the global connectable setting make an instance with periodic
advertising connectable.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Signed-off-by: Michal Dzik <michal.dzik@streamunlimited.com>
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 26d7239c25834..225b6a3ac47a1 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1492,10 +1492,12 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	flags = hci_adv_instance_flags(hdev, instance);
 
 	/* If the "connectable" instance flag was not set, then choose between
-	 * ADV_IND and ADV_NONCONN_IND based on the global connectable setting.
+	 * ADV_IND and ADV_NONCONN_IND based on the global connectable setting,
+	 * unless the instance carries periodic advertising, which can only be
+	 * enabled on a non-connectable advertising set.
 	 */
 	connectable = (flags & MGMT_ADV_FLAG_CONNECTABLE) ||
-		      mgmt_get_connectable(hdev);
+		      (mgmt_get_connectable(hdev) && !(adv && adv->periodic));
 
 	if (!is_advertising_allowed(hdev, connectable)) {
 		if (instance)
-- 
2.53.0



