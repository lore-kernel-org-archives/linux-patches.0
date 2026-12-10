Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912006;
	b=fIFJj3R5GjpxtB0k56koNWIZIhcJNzM+gvRcALlEEj/36QBwXGQ0p4aarEkd506zfRGp
	 38eeTiKigsgQkN6/3cyClVYxq5IpWwIlIx7YlVCQy1vDu5Yq71fq8gdFnrdfdLX691VOG
	 Y9Xv6uBQ4dFqQCYxUp9kizGUGgbUWTA9PuCAYgG/vnAubxBzbbyZrYhm+BPgar0pi20OT
	 CqIee2n+dqeswPW98wmqJJPEBbv4CXXKsYx1QO1PatrBRgOFUOyNci+2/hGzkT3s/p7Ev
	 db+/PHhReyrEskYzEX9MB2uDqdN4G//Qwe61yVFz2hGdx/Bb52rmMf90RZRYf8UWtTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CpSIOsBXmmwWNILPUtiDQi3BRZiryPNqAhFanluNqtY=;
	b=YykoJT4AyStSgv1YfPhY74HCR9FUe56EBELf6VcljaBQolG7GHtMAo6/4hqtn2f+uLO7
	 mzbg10WAS8J0h1kQ/PgcfmzIEVyU+eR1djWzM/THN8E4FOTLdeKZ5SXtvldYPMdklT9VR
	 aaLFdSmnkpRu5aCOzv8L4sHauT4vhfrJiPotLE8QKi294ReVQzHc/GRJJ3VD97SXjha8S
	 5OBq23LpsjODGXbZFbzd7pG40jsNeCruVXEh7Ab91QBo0jvtFqFnyJUW2Lr352vByU4qs
	 Yd8kDGxKAgiC6fkYtBFSvGGgRijm3uoMuq2l3rpmw8JYx2Ze7FnCAkbh9CsqmtXQduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="UPjHKbf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F99C606A325;
	Thu, 10 Dec 2026 14:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UPjHKbf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6690F1F0092B;
	Thu, 10 Dec 2026 14:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912005;
	bh=CpSIOsBXmmwWNILPUtiDQi3BRZiryPNqAhFanluNqtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UPjHKbf/PI68wUW6HxQaHFoXEZb/5jP74qaSiNgI7QM5vHlku73/JRtJpGhRzfYKO
	 Tu2oMYVu2Ab0ReGtN7YczftpFtZt19EqH8+btiydn7hKTCsJqOyeYJJeAhA6rVPklX
	 ZxAN+BzyDSK08VcobC6Dxl48Mr6RqXxmdO2isGgE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 161/588] nvme-multipath: keep a large delayed_removal_secs from wrapping around
Date: Thu, 10 Dec 2026 14:33:53 +0100
Message-ID: <20261210134036.240047563@linuxfoundation.org>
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
index 9a2250d02ae34..b396e3c5cffe3 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -686,6 +686,15 @@ static void nvme_requeue_work(struct work_struct *work)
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
@@ -1321,7 +1330,7 @@ void nvme_mpath_remove_disk(struct nvme_ns_head *head)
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



