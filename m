Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911593;
	b=VFfTiOcKCJc6OShI4Okbwr7lPgdpNqvd1+1WiWqjoItmVqIPgwbRwBUHj5cR1OV7HzUH
	 bXFpYZtWtA/69S5y02JN4R2JuDs/xNlz1w5p8wDPKtmeyUghgkxcBU7xjPzMr6l1ewWYp
	 LdR0adFy4fJI2zz04R1rxAq83HXLaqXJPCjdmXUhlj7uiArSvXHrC87qlPrTWqbPS5XRZ
	 Yg/OoP0L4IDdDR/r5KqMTKNlnXiLdkDeTGvgVU3cvgwbMgqka/Y5L/PNuX5z9acQaS8by
	 hc2WTFOw/FSCuqjFuWRIUsO9PqM6CNab+a6kcIAsdAH4AjxDdTUjXcvAc2+EFPjs1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eAkOYpWjlIbJdeKmz6/JoY0e653Zy2aBtb+PpL8rBhc=;
	b=mQgL3AIVWVPUlhqiEpNNipuuQAtKZ9bmzbCsptrGBckWmYoVojEZRAWne8+UEHzP/BV9
	 EYuGO5m4keVXW0h2IrBzCtNBBykNKyFHnjtc6l35kfmgtl+6upIaICq8l21aYZcnZnWFV
	 DyrvUHu0DQJwcFzdNeqB7xTmmDSqC1O1QGH5Dm+t80W60fGdwMQ0MecGGfKqG1P9WrjOw
	 NJl0xW6qnqAHmn0Op6vjvTIG7K4O/Vk5o1GiXxXxNz9Xg5eMXVwNBRalrJhZtISiJvtXK
	 kQ4czi3tBwtoKbXsLwGgdNJW+AULeRahoKbY2eXC8ktMLH5dIE+/xQXgCg8KO9/1pQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WdimBabM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C272606A335;
	Thu, 10 Dec 2026 14:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WdimBabM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0DB01F0092B;
	Thu, 10 Dec 2026 14:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911593;
	bh=eAkOYpWjlIbJdeKmz6/JoY0e653Zy2aBtb+PpL8rBhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WdimBabM1BiBjHZK5sjbPVrCsUPBkcy4z89qqIecsQFgK6M+rU0gOI+qBQloj7deQ
	 KpZg3bDxXsIy+xokkIBbNMAtvwUk1g8OBJA1d82JGSi0QqYH/Qi7QfWJfB8qj2So3i
	 182KcPkpG+GdY9XL5SE5uQnzRyvAH4tzmNHRXybE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 005/588] nvmet: synchronize DH-CHAP secret removal
Date: Thu, 10 Dec 2026 14:31:17 +0100
Message-ID: <20261210134032.122491669@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 706076f51eb78ebb4cc7fb06751bf09042fb515c ]

The empty-secret path in nvmet_auth_set_key() modifies and frees
host authentication secrets without holding nvmet_config_sem.

nvmet_setup_auth() accesses these fields under the read lock,
allowing concurrent secret removal to cause a use-after-free.

Acquire nvmet_config_sem for writing while clearing the secrets
to synchronize with authentication setup.

Fixes: bb2df18958b4 ("nvmet-auth: allow to clear DH-HMAC-CHAP keys")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/auth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index b982002c940c3..62708a9c2b3f1 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -28,6 +28,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 	int offset = 0;
 
 	if (!strlen(secret)) {
+		down_write(&nvmet_config_sem);
 		if (set_ctrl) {
 			kfree(host->dhchap_ctrl_secret);
 			host->dhchap_ctrl_secret = NULL;
@@ -39,6 +40,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 			host->dhchap_key_hash = 0;
 			host->dhchap_key_offset = 0;
 		}
+		up_write(&nvmet_config_sem);
 		return 0;
 	}
 	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
-- 
2.53.0



