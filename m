Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910152;
	b=s8xGE2G8pJBoMvBWBsp+MUXKn3F7s3TyDIiZzf1DdOUFyyLVa/QmoD+hncgOHg6tZkac
	 /+vUsDYjYMP7xnUx7hkDOHWNhlMq3WlzZJOwIQsB9ZxpUYK/u7DnIxGVZqupF25SAHtt4
	 1oJHCmWhCmDsQka1uQkNB8FlgvL/eti7fJ6S8gG5p3Qg9Gp/CbOqPMCGZF+7yxU2pxw33
	 KiR/tlK5OTsRdU049CMidS/psFP0Sn0Kf+0OSLeYRuyydOTtjP8n3cngjqj9Mqk/PQsSo
	 6uahhwscK00ysiiOWSCa+kuppR5Oy/FgEEcUiUPI2LlQGszqas3Kguvhqnw4hpmd6Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BW6w1vmB0jewy9kzao0IXha4SNwT4GGkQme8SG7IY/E=;
	b=vrnmgcQ3213f+iGUAxSJwdc2nJdmJObsxQ/sKU0wtQC73PnjbH0/5qfd8sePAjZCu0RG
	 uNq/f7rrVtk+cEnlpvr0LmrrKR9/UlR+EUEmJiZhKrNdT+UfZai/Ahjf5oqOfgYh/iErA
	 41ZfJ2VLCtnBNp/dnYTRrYV2UxYD9LEad3zKQyCcRWA18XT1eV9OC7Yg68Mjwnzlz2V2S
	 lm/+kVPaHTQ2CWAaQESkOeF63SckiEo/OOk6S6XJPvII+XXy8GI9juWSVGylOx490ETlm
	 RzypcOEhDZlLjQC9KQm1K4cotb1OHxX7rP6EFurB7y5hp+8W8Xbjttuaowmp/Q+mQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpdqXCkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA22606A31A;
	Thu, 10 Dec 2026 13:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpdqXCkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932B31F00936;
	Thu, 10 Dec 2026 13:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910152;
	bh=BW6w1vmB0jewy9kzao0IXha4SNwT4GGkQme8SG7IY/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XpdqXCkJR2/SAVUCbl9GVVT5Rbk0e5A9Yh2rsg0jTieA1GuwLMsuoMdieTMmB+R3h
	 EtNpAWLXTdJ4hbfMsLmirpJ50t7F00usfBA32dftm2z0XnNMfSBVz0W6rlWukebdc5
	 uzdJPKm6mUZfQvjGg1trLkfZrhH1QuCEihNnH+QI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 004/509] nvmet: synchronize DH-CHAP secret removal
Date: Thu, 10 Dec 2026 14:32:31 +0100
Message-ID: <20261210134023.356620784@linuxfoundation.org>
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
index a4cd045515dc1..cb9a0f1b22f0a 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -27,6 +27,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 	int offset = 0;
 
 	if (!strlen(secret)) {
+		down_write(&nvmet_config_sem);
 		if (set_ctrl) {
 			kfree(host->dhchap_ctrl_secret);
 			host->dhchap_ctrl_secret = NULL;
@@ -38,6 +39,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 			host->dhchap_key_hash = 0;
 			host->dhchap_key_offset = 0;
 		}
+		up_write(&nvmet_config_sem);
 		return 0;
 	}
 	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
-- 
2.53.0



