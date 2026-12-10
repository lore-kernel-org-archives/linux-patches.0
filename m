Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914246;
	b=SnqiQB9ND8diAVp0D4wpObG9v9I6cMVgSbzW0hNwXnSAI8MFiFZrtF9/Y8cWsuennoEh
	 IxXSQ69Nt6PMmjlnaOtSqYU0q03KYCRu4ry7xRYa0L10Pj5t0b3Jb7SMo/HturKqEwTCr
	 AV+mNO0exLuUVH1DpQ9B129QUCS/E2GA82ouB7p/Z/RFYxhHP/ygjHbycDWSYhXcRnI3P
	 GklHYbsmu4tjB+BZUXQIYz5f1Vu6S9gPjMBXdqPMKCVdnOFDJTcGh4GfmfLxvkVB2SaVj
	 Urb1wYzYKRIByE02YqHXUJQ58AznS9Cp8yk98sm3ANW0mXTddhieA79F6yvcz03d/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MZRbMMet8YUpeLOIswVzS3jE5V8zpy+Gpnu6I2ho088=;
	b=RyINf1SS093+lAQIA0Nq9USik6a8SgzmKJraf9aco5sgNHIk7LIe7VzINWo26ncdCt/7
	 QUv0NB0Y+dlsf1LMDT6HeXtfCWipFNLtKqGmuFueT8Istqmbmd6FfSEUEdPaSkri3FrsX
	 jRqAd9Xb44qUi/mndUV1ab8/97f64KZuwU5zKalsbphM1hrBtFqa8v1jV0lMz8Q1smtyK
	 xC73nRn1FvEqPLb6UIxvWvNGQ95kVNJcY5nmmntSdjmi3c7LNqAZmdI3MkQdpE+WjeQIT
	 bpcwqWcUehCjH/pmnFLrsh/vkn19xpllBzj3f++lbqUAXsHQROPtHGdDoK0WjfDLq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="w1/oQcW3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E17606A339;
	Thu, 10 Dec 2026 14:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w1/oQcW3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757B41F00A11;
	Thu, 10 Dec 2026 14:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914246;
	bh=MZRbMMet8YUpeLOIswVzS3jE5V8zpy+Gpnu6I2ho088=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w1/oQcW3vIF0OnwfGEavhaXkKKTGOppdmeOxLuDg/2dvclJ4XCFcyDTGmtNIDIMqp
	 cQnFYFtx0F4X45JfQXw8Y8z3ch5WfDwofobVanf/rZYHs9nTG81Sd9+hFgC0FUiUA9
	 qST+rt45R2lJZu2i07XhT4QIEk9jDDy83mz5N/sg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 199/592] Bluetooth: hci_sync: Dont make a periodic advertising set connectable
Date: Thu, 10 Dec 2026 14:34:30 +0100
Message-ID: <20261210134037.543235607@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index e99c2712a794d..54e1abad5b451 100644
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



