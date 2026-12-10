Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910617;
	b=kz6ire1UZRIFUhzcmhZOsCkvU4P4Khl4G4B/qNLZFj0dVwUPWYnH23jMEKbfwl7Yw+F+
	 Hq9CsZrNb1wIThTmnOU/SNu0KeWhXJkGnHg7L63KS3HYdSXqaaHeeDHpztWuA6kU14AOf
	 yTZDhLHpY5juh6XKwHORCogLzb7mvO6AnGIh6q22hdHib7bqN6J6+sPbfFZ/az8ltnole
	 gRrYnuLpzFnzqER4le3+wKmk1nwx+keT6aReC6zuSZkq3Ks40APjrOiIirApX01cO5JCA
	 aUCGapoLpYnq7QnllELnqJgOfHnCn9+fTM6B0CFh+9lwx/LQY7iW9SiWfPERVo9Gc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zjGpagDUvinKfeCiZL3yqBJtEVr7dYtH4F2M3YUH63M=;
	b=MdzNpSLR9SPgEwx8+GX6ldRkdw/JYh9CebmfacLNPJJPwB2jGKmKcFFc0rus1nYJ3Ci2
	 OegHxIFdCtRdTnc/oqYgGk+WaOzKG9VDLv+39J4bBVLaJBBzkj2PdnOeB9XcuGkC9pgA+
	 Ro79cHpeHh8Bvz/7WjUEnKvzdRj6v7sycqSjg2LHy9/KQ+EOwD8DvZe283a/z2X5lNIG4
	 uPt7FZf1ZKNxTIE2ACKV2t8ZDuInEm1+cQdPorVks8byz2suMATbTFJl7f2qVtTFpvSrH
	 LTcdp9IK6pc1RbwWFCEhal40hvQt11fmiY+874HVmynY46VaP2y/W4Tszl92WTa+Q2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D3iz1ls2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02960606A31D;
	Thu, 10 Dec 2026 13:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D3iz1ls2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A371F00A06;
	Thu, 10 Dec 2026 13:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910616;
	bh=zjGpagDUvinKfeCiZL3yqBJtEVr7dYtH4F2M3YUH63M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D3iz1ls21rs26sLNrpcYap3XwzX902WL1aGGWDSFPRbT7Jt6GSVQoAawH+WtT6mT4
	 PnbTLITR8udlDkTO29l3qj1UKEiL+fmfCcSdLrKVycp1wUX4Sk6moh2XaWYGLMoL64
	 ZojUK4THmXUAh9OlfBusmLvTfBMssKidFNjREcWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 176/509] nvme-multipath: keep a large delayed_removal_secs from wrapping around
Date: Thu, 10 Dec 2026 14:35:23 +0100
Message-ID: <20261210134028.029020205@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Qiliang Yuan <qiliang.yuan@linux.dev>

[ Upstream commit d9936426d486629a06e4a3fdaf4c09f2cdc35fa0 ]

nvme_mpath_remove_disk() delays the removal of a namespace head that
lost its last path by delayed_removal_secs, which it converts to
jiffies as delayed_removal_secs * HZ.

delayed_removal_secs is an unsigned int, so the product is computed in
32 bits and wraps around for values above UINT_MAX / HZ. With HZ=1000,
4294968 seconds turns into a delay of 704 jiffies, and the head goes
away in under a second instead of after about 50 days.

Compute the delay in 64 bits and cap it at MAX_JIFFY_OFFSET.

With delayed_removal_secs set to 4294968 at HZ=1000, removing the last
path deletes the head after (mean of two runs, min-max in parentheses;
"> 10000" means it was still there 10 s later):

  before (ms)     after (ms)
  858 (856-860)   > 10000

Fixes: 62188639ec160 ("nvme-multipath: introduce delayed removal of the multipath head node")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/multipath.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 9f24e91112d4c..a144c9c32d0ae 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -691,6 +691,15 @@ static void nvme_requeue_work(struct work_struct *work)
 	}
 }
 
+/*
+ * Convert delayed_removal_secs to jiffies, capped at MAX_JIFFY_OFFSET so
+ * that a large value doesn't wrap around into a short delay.
+ */
+static unsigned long nvme_delayed_removal_jiffies(unsigned int secs)
+{
+	return min_t(u64, (u64)secs * HZ, MAX_JIFFY_OFFSET);
+}
+
 static void nvme_remove_head(struct nvme_ns_head *head)
 {
 	if (test_and_clear_bit(NVME_NSHEAD_DISK_LIVE, &head->flags)) {
@@ -1406,7 +1415,7 @@ void nvme_mpath_remove_disk(struct nvme_ns_head *head)
 	 */
 	if (head->delayed_removal_secs && try_module_get(THIS_MODULE)) {
 		mod_delayed_work(nvme_wq, &head->remove_work,
-				head->delayed_removal_secs * HZ);
+			nvme_delayed_removal_jiffies(head->delayed_removal_secs));
 	} else {
 		list_del_init(&head->entry);
 		remove = true;
-- 
2.53.0



