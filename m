Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438020;
	b=hYZbaPOV+gC2qTYQ7wzCMbkDRkf9dEdqPwVJVF0aWVa0RrAtChSCZxmVg1H+WHTw3PK8
	 lZ4ZVk41FjQYjqaQKm9eYNqStXdkD+hdHrpqhfPsnxalynreILR7D/s9h2+Cug0/NOIm0
	 hJtcJqPgNZjaRz7QRhoGK2Dwcpavh9hGyo/qOaRT8NMZDWYkjTmn7ALfyLIsSb1mpyAtO
	 2WeIoBKjnlO6SzsjBDuO2fIK+hjskZ+pCDqwKqwJrkQW9OFU2x5LYzK4nL+0cc6L9am9n
	 eAYx/W8JPA5fZsWjYOfGwdRfNEGWEvlnPGsOyAj/wEthBeYN2NyN4J1zq8WPBi6qH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pL7ZtGIxXaKCe+sjAT8xcjFHeKduPJVwJV0JNHIC+08=;
	b=mOWM8J4FPyh75l9J5urNG24s4jOMIZbuyW5RrFWlssy9zObaXAAsx3dB6oBR4YnKL5Ez
	 LSVt3SDMy2sfuZDnceuVzDmInudad3jBPGDDyj9vIKeSNSgEgdymNkrUh5qRpXJcANpXh
	 kjWPmB2qF1hJpE5RCJWaa6+lrZt8AEXZr8POyPhqwizmR2tBjwqjmtdkeh6N/VwtXR+vZ
	 OmTDsRy6PYkwa5J5exadAjffUf7Klk2WmvPzvK0wSTaerWxqG48yKCxqCqZW4GPLYjN5V
	 SJud3SuI48743KD7yqh+MM4UdTNdfk1ZOUmJW5snuYW3IzCAc8obK2yc0yQlsrAgOLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zYeKOzk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E29606A31D;
	Wed, 16 Dec 2026 16:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zYeKOzk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD581F00936;
	Wed, 16 Dec 2026 16:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438020;
	bh=pL7ZtGIxXaKCe+sjAT8xcjFHeKduPJVwJV0JNHIC+08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zYeKOzk5A6N5VsVMxA5NTviv3V+jLOjV1RmPXzsHS5U3F2qTVg1EszKnf8tRBfIEh
	 W35V8HQdDXjoG6MXYBXjmh+ZQ3zhxeo/frIo6RpY5WYqd2TJdufzzcxJRFdhnbf5gE
	 W7ralohaTT2tgUvk928OxI0poMaYLXtn1X+jGk1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 194/986] RDMA/irdma: Do not allow rereg_mr to revive defunct MRs
Date: Wed, 16 Dec 2026 15:40:53 +0100
Message-ID: <20261216145334.139538597@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jacob Moroni <jmoroni@google.com>

[ Upstream commit 6b5c8236e3008f7795ce558a9235c38f829a94a4 ]

An MR can become "defunct" if a previous rereg_mr happened
to fail in between deregistering the old MR in HW and
reregistering it (e.g., due to ib_umem_get_va() failing
in the IB_MR_REREG_TRANS case).

In this case, the MR is left in a state where the umem may
have already been released.

If rereg_mr then runs again, but without IB_MR_REREG_TRANS,
it will end up reregistering the MR with stale translation
info.

Fix this by rejecting any attempt to reregister an MR that
has previously failed during rereg_mr after the point where
the MR has been deregistered in HW.

Fixes: 5ac388db27c4 ("RDMA/irdma: Add support to re-register a memory region")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
Link: https://patch.msgid.link/20261029133121.1204636-1-jmoroni@google.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/irdma/verbs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9ee59f0ca9c79..27fd057e5f845 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3812,6 +3812,9 @@ static struct ib_mr *irdma_rereg_user_mr(struct ib_mr *ib_mr, int flags,
 	if (ret)
 		return ERR_PTR(ret);
 
+	if (!iwmr->is_hwreg)
+		return ERR_PTR(-EINVAL);
+
 	ret = irdma_hwdereg_mr(ib_mr);
 	if (ret)
 		return ERR_PTR(ret);
-- 
2.53.0



