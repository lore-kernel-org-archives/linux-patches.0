Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385204;
	b=t5RbMQhcE0w5KUiFywd5K1Vc7wZn2BculLSdRz0+i2rCv4WGiw0V8g9EP6cII2L3O3Eg
	 36B2ifvfqwVSVAxzAnua4W9ikfPll3OeojgWwtT77f1gvJoPTHZhQqs+MYo4goaVQQCaZ
	 v6/OCmdZSqLlPpZ257ZEzzQT41d/auZAfI2MxhtQUYmOHADywod9+tA7hzDFKvhsZQMYj
	 pUsE1YY8Gpy/6XrA5lN7IvjkSAamnjNyByo0qc0aeziNqqWuKaIO4UnXXfpD/w2GBU/fz
	 vJypHulX1xWmZ3UDZxjW3ABLfmlVsQfmgncCa6GlSivcEarsK9vXDsQrKGcdEqmc+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=si3lBOtRnyHiT6CQEnbkjqAhAg9fw9fQ3OCV5FsoMOI=;
	b=WpmERda4wzvPQL9F+IDk0GNm543wYpeeofQccYo2BbvwxcUpDdkThK38j8/8yxP6GzeO
	 Zf28LM9S3fRdeOsnOqOmSDxwkAYjRSSsgzRR//YFd4IcD0TUHgSMWL5SN7eAWhRhtQLsz
	 2BeejX0D8bRkylk7YF9yA3v14X2+g5b0Yz9NrbosxgIzZu/6Jdmo67MS/alh/K3fBTwlv
	 RvQJtJTHbqW4yMETkbDrULWhtcmNyLJ5HijWEtzB3hVhSdb05yaK7NulHxcO1ZQen6he7
	 4A0Nr+4v1VxOqsW/nBqv/TUTBG8kl51M7XJpMZxBEJu5Vo3pC7qwBy53sQK4hgZ6xmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rF4gXnyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE90606A322;
	Fri,  4 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rF4gXnyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F401F00931;
	Fri,  4 Dec 2026 11:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385203;
	bh=si3lBOtRnyHiT6CQEnbkjqAhAg9fw9fQ3OCV5FsoMOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rF4gXnyGq4J+qCkvI8EGlWDHulOEXAPbuPjpHLtnbrK99OT0ZWcL0ffcFiPV3IHlD
	 lwa971UYN+oYFMy5Mn0z9MjJ4q1IqLuY9Si2aQq74L9ZcMFTDBFfD7yL1fbc7CZiXB
	 QcnoboaTtIPLoyvDV+ms0CcOgjlXMTtZLHZagU8w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0411/1167] Bluetooth: hci_sync: fix mesh adv timeout units
Date: Fri,  4 Dec 2026 18:57:18 +0900
Message-ID: <20261204100712.729021762@linuxfoundation.org>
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

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit 8a8d51eeedebfa5aaaae7720f2fb2aa1a67b8587 ]

Mesh adv instance timeout and duration are in milliseconds, see
mesh_send_sync, hci_add_adv_instance.  hci_schedule_adv_instance_sync()
and hci_enable_ext_advertising_sync() ignore this, and scale the timeout
wrong.

Fix for mesh instances by using msecs_to_jiffies() in
hci_schedule_adv_instance_sync and fixing the scaling in
hci_enable_ext_advertising_sync.

Fixes BlueZ "Mesh - Send cancel" test failures.

Fixes: b338d91703fa ("Bluetooth: Implement support for Mesh")
Assisted-by: opencode:qwen3.8-flash-next sashiko
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Non-mesh case keeps the existing msecs_to_jiffies(timeout * 1000) form because secs_to_jiffies() does not exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 2b5923493aef5..c21a9ffc26e43 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1720,7 +1720,8 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 	 * scheduling it.
 	 */
 	if (adv && adv->timeout) {
-		u16 duration = adv->timeout * MSEC_PER_SEC;
+		u16 duration = adv->mesh ? adv->timeout :
+					   adv->timeout * MSEC_PER_SEC;
 
 		/* Time = N * 10 ms */
 		set->duration = cpu_to_le16(duration / 10);
@@ -2166,7 +2167,8 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 		hdev->adv_instance_timeout = timeout;
 		queue_delayed_work(hdev->req_workqueue,
 				   &hdev->adv_instance_expire,
-				   msecs_to_jiffies(timeout * 1000));
+				   adv->mesh ? msecs_to_jiffies(timeout) :
+					       msecs_to_jiffies(timeout * 1000));
 	}
 
 	/* If we're just re-scheduling the same instance again then do not
-- 
2.53.0



