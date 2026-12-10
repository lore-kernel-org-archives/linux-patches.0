Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913735;
	b=QGpmxAbtGEvr/6rQhrlOLb9S+2rfVKXwSdGEzIMmM01w7khpivv9UIIDkSlyVSqDHvFv
	 Fc8eIj9j7Zn6AVxiSz5ZFtGXBqZSTDPCxfdCf1JIARXT0dBR8ZV70Fbz2o+skMtOB0lVp
	 DnPs8SohnxdXY00BWYANgM7MohOuj79z/IifSWkP6GBT4TFDWbk757LF6FxL/Fq+P/Th2
	 R3yp0C2KftN7XmqZ/VPbr3qVXRNqvaRqrziSwrWbZTVSBfCE7WBAHPIdtOM6GgWsf+EEz
	 mRXDO5+N+RSKA15ACMl151G2/vnkQAu3yceOUeHzzw41AkHtNTmKP//wVXMTXwmlOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=frfsmvclRSIKL5zpe3MJ9mxY9sMrBDH8LsKWMa/Akkw=;
	b=G2eBuX+XAkRcG8lKUOf0AODsPjquAjntY4+K8fBGKEQBidfqJeeNv+nYKlJ/p+6cLuoq
	 KTG5IYYCkgwy87WcwqA/QbZKVEaDlrLc15kzUTmz15uiSuHjD3GofgV06Zl81GvgOgYp/
	 SE1hstHFbysFHucXCtKFMMJQ1u/DnJWfpHKpdax75k578tvza7RyVu26P7lJxzKY3xACG
	 Bf8CCu61DznXZ/mgQSZKUeBxHhzNGQIIORwK51WyG1PWC3trmOBzZdDxjgM9ART0WZuub
	 +6zP39rhuCqyrcWgRw4+t54e4fcXR4zKgTGTEjgntHq+U6mZnS+m7UVf0CH9mQ0bDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U4uqdEuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783C2606A31A;
	Thu, 10 Dec 2026 14:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U4uqdEuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3FF1F00936;
	Thu, 10 Dec 2026 14:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913735;
	bh=frfsmvclRSIKL5zpe3MJ9mxY9sMrBDH8LsKWMa/Akkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U4uqdEuRoXV6e/FWZ2rKCioMlRUfkH1OveIJiP/Ci9SfkXQHngLJG1MQkpGrht1dI
	 PaZWHyuUV+59T5BGQJi+UrXDfMCh6A7e/89/C1FHR6wFK186xlcvwh6WUfYruCjjXI
	 D4jcr51GIcw71MT/WybHxZGDsmCI7qK88OHq+YSo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 010/592] nvmet: synchronize DH-CHAP secret removal
Date: Thu, 10 Dec 2026 14:31:21 +0100
Message-ID: <20261210134032.551131677@linuxfoundation.org>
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
index d73263e9252e5..db8bc641ca903 100644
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



