Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440505;
	b=Xav59gFq1PVkcJbMuIPF2wck6+Rdn4eNkygzMGk2c/AXO4Ko1ysjXeddX190VYr4CCRl
	 BPFgNswl/SKv8rqnWwfnMETmMUXYrXvTviG2OTALhvGcD6ZQ7uD0Lm/Pnec6u7lpWX8Wo
	 zZlTcvC8gt0KKGvgjP63RB30DsQ9+J/Pzi7KQ/5b/zGHy/kUmDFyPREAUgFDVzElZxBcO
	 /zuaL98mTYhBDOLOvXPYhR5yqJROvxYohUqErcUi2bjoid/q+qjMthtqeVYX54zo9r42Z
	 sUYuK4FQJWB/egVDnJAf1hrrytLstZFJ+Z93o8n3yvO5ToDO32+lO9zCqrO+BMYL4Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l2ynnoRUYZgJ9LLzwC4zSPE2vRVosecDx8i6d60kZ/M=;
	b=oZyYeG9gJm8KfTLJhMy7h8nmpaIiPNkmxtUYy2gbxB5NjfLfSzRpW6lnSNNXl0vJ12LH
	 FqsHQJ7gMMqWgPmwbOeSlIL8G49fsc1wB3Uodo+8k8N4u4RnT4OLdXOQvJTBdeQP+7PkX
	 mV353YFOGdxSIA8ovfgbejrajDmxbaB0cm1l8/HlEJbzlRmbiP9OTWuDr2mAwfGLi3YrM
	 SFqwDXyHF3rB23JZo30dqt6mpnRp4kym0rfpHKckMKVLKs0rjuaNpM6roSRrS/IUh0e/c
	 n6fmXEvFkpiV1n0zas+v6BnO6V3gvy5gAxn3S4v7gRGL68Piqt57bNtEvFn2RZdOMWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VgTOgzip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B649606A32C;
	Wed, 16 Dec 2026 17:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VgTOgzip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484581F01565;
	Wed, 16 Dec 2026 17:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440504;
	bh=l2ynnoRUYZgJ9LLzwC4zSPE2vRVosecDx8i6d60kZ/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgTOgzipPpuBTMn9JjiZ9K9uxNT+GhDwz+W4twJL/k+Ko2tBmvQWvWIoSg0a5ILsa
	 UXjaNL59uneQCvleCAzbTQlHERhS8JJZCTxZOsw8CjEVVSIkQ46zndH1vafnwxzo9G
	 ArDuR4YV6Bu3moCG170ntb1/1rI9CWY5YHueBF4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 091/747] tee: optee: allocate a bitmap for all valid notification keys
Date: Wed, 16 Dec 2026 15:42:41 +0100
Message-ID: <20261216145308.133194594@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

[ Upstream commit a06ba9d002b09160f99b19996ea244726765811a ]

Notification keys are checked against an inclusive maximum, but
optee_notif_init() passes that maximum to bitmap_zalloc() as the number of
bits. The bitmap is therefore one bit short. When the maximum key is a
multiple of BITS_PER_LONG, accessing that key reads or writes beyond the
allocated bitmap. Word rounding masks the problem.

Allocate max_key + 1 bits so that the highest valid key has storage.

Fixes: 787c80cc7b22 ("optee: separate notification functions")
Signed-off-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/optee/notif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/optee/notif.c b/drivers/tee/optee/notif.c
index 1970880c796ff..9bc31e0d747fd 100644
--- a/drivers/tee/optee/notif.c
+++ b/drivers/tee/optee/notif.c
@@ -115,7 +115,7 @@ int optee_notif_init(struct optee *optee, u_int max_key)
 {
 	spin_lock_init(&optee->notif.lock);
 	INIT_LIST_HEAD(&optee->notif.db);
-	optee->notif.bitmap = bitmap_zalloc(max_key, GFP_KERNEL);
+	optee->notif.bitmap = bitmap_zalloc(max_key + 1, GFP_KERNEL);
 	if (!optee->notif.bitmap)
 		return -ENOMEM;
 
-- 
2.53.0



