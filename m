Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914861;
	b=BDqtvRvK4EtbwWaUY/YS7tNyMfHkwWFbKFUt/QARHIayEjM48SP/hYbJ08Niu9Zhqr+j
	 MGGleSCmkkSxgUdvfEXrW4Hqq55sVxOS5jW2IzdkCWLR0rTxUvXmzI2RZicDqNZXwxjTy
	 9ly6fEx7DlNozpotqPZZSDqYtg8QAUp40K0xr0YZ4VgM/I0nfF8/RwaQ5GBlBJiMlqZxu
	 bLkQ+P5MSyHrFxMUg/Ys1984qM7tl/4jfBVFIHrqXdgLzeIqMswVwz2TwwY6B1ad6/y3i
	 1VsQT/qMEjRkd3qp6yZ3Yd3gCgTrikH5ALR4VVUrgYLrucBHI2yP8KcdjAFffroA22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VXgXDKU78JuNzqKuntQVyiNi+P3d6WI9mm0Q9vGuZdw=;
	b=zARti5Q1SXURYNhJMHa6WayGJqEgUUW5cwayWOr765hvN2lCDGWEt7WYZfcFlWN8FIFw
	 FCCwIyNnHvibuc2RBKjGU+KnA5YFdos0QX/TnCrOi9WAEgQkoRAUOiUAs50t4xk6GZh8D
	 QkgbEsLmyDfm4HYrEbo+tpadvm560dQdYEaGcYYMq3iA5AVmTnXTp2J+oYp5kbxaiHHl9
	 GgGdjt3fBx33LnSr/wusrA1slKY9WCbfWRMdrufShqJeYkULOGmDAZ9RykSdzX08vu0HO
	 jsd1exMjaXKGNS+4UUZTvIl6L84j4/0WkHoLcbe0kVXVoZ8BXm23GtblWZaZJdFTpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RW3x/ujX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC13B60A5BC3;
	Thu, 10 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RW3x/ujX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2766A1F0092B;
	Thu, 10 Dec 2026 15:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914861;
	bh=VXgXDKU78JuNzqKuntQVyiNi+P3d6WI9mm0Q9vGuZdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RW3x/ujXeSfBerhlr0Yn11FGR3LXxq5rwTOGWe0vuzS/FTAVKkHO73k8IJ0TatggR
	 ZFficyxcnaWSGvs8zaDqIPOm1RnIFI502h+p493I44aY/ECr6LgRtQjPVBUVY3WWsq
	 ombpYnfROI+OZ+aQchJK+TMAX61e7t0RtVKOq3hA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Cemin <dcemin@nvidia.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 417/592] firmware: arm_ffa: Compare notify_id when looking up notifier callbacks
Date: Thu, 10 Dec 2026 14:38:08 +0100
Message-ID: <20261210134042.854909441@linuxfoundation.org>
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

From: David Cemin <dcemin@nvidia.com>

[ Upstream commit 8ab2e426762d199ce8b799d029edafbfb981f5c6 ]

The notifier callbacks are kept in a hash table keyed by notification ID,
but struct notifier_cb_info does not store the ID and none of the lookup
helpers compare it. hash_for_each_possible() walks the whole bucket, so
any two IDs that hash to the same bucket are treated as the same
registration.

With the 64-bucket table, hash_32() maps IDs 2 and 36 to the same
bucket. A driver that requests notifications sequentially therefore
fails at the 37th request:

  ARM FF-A: Failed to register callback for 36 - -22

because update_notifier_cb() finds the node registered for ID 2 and
rejects the new registration as a duplicate. The same lookup is used on
the delivery path, so a notification for a colliding ID can also be
dispatched to the callback registered for the other ID.

Store the notification ID in the node and compare it in all three
lookup helpers.

This was found on an arm64 laptop whose embedded controller partition
declares 38 notifications: the EC driver failed to probe and every
EC event (AC, battery, lid, hotkeys) was lost.

Fixes: e0573444edbf ("firmware: arm_ffa: Add interfaces to request notification callbacks")
Fixes: c10debfe7f02 ("firmware: arm_ffa: Add support for {un,}registration of framework notifications")
Signed-off-by: David Cemin <dcemin@nvidia.com>
Link: https://patch.msgid.link/20261020220902.611138-1-dcemin@nvidia.com
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
[ sashal: Adapted the notifier ID check from three upstream lookup helpers to the single shared notifier_hash_node_get() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_ffa/driver.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_ffa/driver.c b/drivers/firmware/arm_ffa/driver.c
index 04a4a58cb68b7..8c8569a8be003 100644
--- a/drivers/firmware/arm_ffa/driver.c
+++ b/drivers/firmware/arm_ffa/driver.c
@@ -1134,6 +1134,7 @@ struct notifier_cb_info {
 	ffa_notifier_cb cb;
 	void *cb_data;
 	enum notify_type type;
+	u16 notify_id;
 };
 
 static int
@@ -1205,7 +1206,7 @@ notifier_hash_node_get(u16 notify_id, enum notify_type type)
 	struct notifier_cb_info *node;
 
 	hash_for_each_possible(drv_info->notifier_hash, node, hnode, notify_id)
-		if (type == node->type)
+		if (node->notify_id == notify_id && type == node->type)
 			return node;
 
 	return NULL;
@@ -1288,6 +1289,7 @@ static int ffa_notify_request(struct ffa_device *dev, bool is_per_vcpu,
 
 	cb_info->type = type;
 	cb_info->cb_data = cb_data;
+	cb_info->notify_id = notify_id;
 	cb_info->cb = cb;
 
 	write_lock(&drv_info->notify_lock);
-- 
2.53.0



