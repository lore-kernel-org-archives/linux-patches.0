Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910619;
	b=bpzfOHogs7m1wUIFNGjvAMSux4DUowvPT3/sQOD1T3265VXAUS5ZUtd+Hv16D30kOtb5
	 hdFqY0NgXGvJq8DbRDGL97un8DkgPjrvcBVjZfmv6F69zlRpL6qapnRuf64FXzIDhmTu5
	 Ov6YnxVB3/RfVp7SFNe5rR4YJven/DGCJ5CEd0LSig7PM9AATPS5EmRAlrnYshhfAZyoP
	 iYvrTlthp+LuAmUW9RVzfZJ55ogkX04IEcP6fpsSECQNyEzfqZ5Mbf7/Y+1ZE7JWq1ytL
	 E1LuDbffb8WchLq9QuGab8LYAbVxTnqEtvqWuvgVMqtNlY80W10/Cain5ExHDG+5h9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cw0nJyufIVE6n2d0NLhRQA/uVcHmF5sLFnlwvcLa4tw=;
	b=zv7icl5LIXM4MKaiI/5SMpVqPsbL2bWNZCQTZ8taEvbbEGO6xDs5PNgLf8ddgENkbW5J
	 DcUt1BTJGW9X/tZMIYaxpfulzee+ZmIsVsK0wsjaE/YpN1fd/hB8z5ZG+BYznFB6OxbTf
	 JvG4Z+371BBwXNZwjxzD+GoNYJ+DAb2wf85lt67I9tIwjaj13lAX+Hhe4XErLhMUMt9Hq
	 tv951Ys78gZh+fz6m6fb6QtMYuH16gcW3ctlpqHT1Z+I5DGuzCu1HJfNXC2P+IbKYwLbZ
	 3FFiZlMmIYE4zVbvlKdhGPQ6k7mc7r2z+VfDQe8UNxcrwmiDFbszUOwn7U0s9Z4cI7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qQYbMko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6480606A31A;
	Thu, 10 Dec 2026 13:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qQYbMko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E8A1F0092B;
	Thu, 10 Dec 2026 13:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910619;
	bh=Cw0nJyufIVE6n2d0NLhRQA/uVcHmF5sLFnlwvcLa4tw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0qQYbMkoqwCOBWS8p753YiusWV3oHq8pTtk3F80o+mdJNsFEb4G7vjMRloFh6pDlX
	 ij+8/IHivht74muYhej5ZHGi7GhbmZ4HCG2K98pc/fpUYMGeNAmUX9xas40amybATA
	 ww08/cjtCnFveM2WTjlPSrbJbqbRf3JQyZMM/iLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Peng Fan <peng.fan@nxp.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 177/509] nvme: use assign_bit() where applicable
Date: Thu, 10 Dec 2026 14:35:24 +0100
Message-ID: <20261210134028.055223728@linuxfoundation.org>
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

From: Peng Fan <peng.fan@nxp.com>

[ Upstream commit cf23a7bc34e46f4a58c077607bdb9c3c9a00baad ]

Convert open-coded if/else with set_bit/clear_bit to the assign_bit API.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Stable-dep-of: de11351db156 ("nvme-multipath: apply delayed_removal_secs changes to a pending removal")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/multipath.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index a144c9c32d0ae..05b248e97e071 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1171,10 +1171,7 @@ static ssize_t delayed_removal_secs_store(struct device *dev,
 
 	mutex_lock(&head->subsys->lock);
 	head->delayed_removal_secs = sec;
-	if (sec)
-		set_bit(NVME_NSHEAD_QUEUE_IF_NO_PATH, &head->flags);
-	else
-		clear_bit(NVME_NSHEAD_QUEUE_IF_NO_PATH, &head->flags);
+	assign_bit(NVME_NSHEAD_QUEUE_IF_NO_PATH, &head->flags, sec);
 	mutex_unlock(&head->subsys->lock);
 	/*
 	 * Ensure that update to NVME_NSHEAD_QUEUE_IF_NO_PATH is seen
-- 
2.53.0



