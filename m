Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912011;
	b=zq5BKz4BplBPKi9UB5HUNT5n36bslgHDW/03JRJFlqtihntI2cYoVnq8fHQBawjUzdIU
	 SgVP98s8w0rM5HgUSxMpXB63kt2UHIBid+hMRVeXkoX78RMdfzSc8NTMFSXxa6nKuaXgQ
	 qXcSZW3a77Ymwc/6bdkLTNij1g98aGuVPhIGOlCNt3wZ6sevGKU40eDmi2EYg+AB5SUcu
	 90dDGB7hKbuTgwmPIg69yRiwebOcmJwLd3PYm58oDIDWB9Tel1xqI9PzuUF5jCN3t6hl5
	 k5tElUmDWtqetsKTSCxX+i+dUDCPyvCS5PQS/AkiG57H8GpX9ff6Sw54GNKGDNoWMHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912011;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GMlESFob/La8ucR59Az5aFs4X/v++g9nbLYqVpCmfGs=;
	b=eqzYliEsDvfr0+MnMY7SmOmrM7xFjjewXKhY7ucs/IkgBRPjEKn2ADb2982cR3US56yz
	 Sj9QWEVwhmxuBU1Np4EAngCIg7nEXut2QKXkh2I+oHoji9zAa0wh+0EsnmCWJ7fyC5Km8
	 /6Ez+bNjAE9Eaou6k3qyw7kxsQNwC+6HZmdo/0bInPKqDlcbq7l0CgmAFKZeKiLNRZNmH
	 swcXqSe/bp3wxj3C09sZJS/1Exj1TQDsDr3T6Ip5ahsU48TvMwZ+hRH1IJd1aJmzDz0k9
	 p1Iwd+7JDREyKJj5uxdQ4vmNta5Ez9FkY9g+MjQdgTNekxuS8NSk+D/yarj9axfLK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jp7cHxUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F891606A31A;
	Thu, 10 Dec 2026 14:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jp7cHxUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2CD1F0092B;
	Thu, 10 Dec 2026 14:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912011;
	bh=GMlESFob/La8ucR59Az5aFs4X/v++g9nbLYqVpCmfGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jp7cHxUqcQkUuUqOLr0f+JjDBuIkiLIFm/PkNMUth8wFq0L0D9ZNmR+snKWZdMoN0
	 mYDufYESuEbo+f07JJssGeeHHKF6YLVs7zfivFUYg9gXKxF0pj9bsWOxAbny6XFMyy
	 u0N6tjTzdzsV+gUE5eCKhfmGzgBzTrXir5rZshNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Peng Fan <peng.fan@nxp.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 163/588] nvme: use assign_bit() where applicable
Date: Thu, 10 Dec 2026 14:33:55 +0100
Message-ID: <20261210134036.291715619@linuxfoundation.org>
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
index b396e3c5cffe3..cdf42e4708d99 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1166,10 +1166,7 @@ static ssize_t delayed_removal_secs_store(struct device *dev,
 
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



