Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433415;
	b=oxBZpkrAN/FPZOQWcuxD7Ffm59z4rY90r+YgFGAgdXy3TDFeZO+lEE6pEoltwiT9zPrV
	 58TS52dr8ZntESla39/aH4NP1NJoHJh/X99tv0rdkk95dPKEGQu7sVPN2bFVuVwTmuwbR
	 0NbH2stW+Sr+j756pLXxCyKXtuUlGhghWAU6C7zCVU/XMZXgYmt/Qez1B3NZ5pKzEoBAL
	 7Z9A0cJ2OcEN1QgFujfv5wxvt7WoPUS3TKTjbLmK2nGxXG3UEtKilQHEf+FDbBUYYgLbh
	 FejdKOKNfks8GVGcOZ3GMoY1ZXBeN6kpm3hkUzKb/L79HJLbXvEYrxxyVN7pj6NGTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/ABAr4jUQG74OLopSySBp/k6C6QWNWEu6nofhlwPH4=;
	b=wxs5rHVJMc6czHHcznR5oxn/D5OCQMUDn/M1lBx6cU+vAHJOEekybneVk9PSI6P9Is9v
	 +5tHHb56GY8R9w+nIbiCGnFMeGRvE5EcgzHvdHik+/J0YIzYUXjTbIpDZgU3yNVI27mAr
	 FK8F+e+6NhGyL+VlmXdFwkT3adkGtHH6VYB423mlEXsJHdOV7wSl0YEcoXbDSCWztXJq6
	 ESu9i0TlP8HSnsswe3z3NmPE0pRQyp4tcA6FU9n9k71gRDSMopIOg15smvGC/3KzonbT0
	 fsY6HoNmU1ORE4gQloFDt3t58r7qxQylxUcq9eN50uZ9MHyHIkVOgCojZMj+nlf/3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gb8+lyIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55650606A31D;
	Wed, 16 Dec 2026 15:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gb8+lyIE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04D91F00936;
	Wed, 16 Dec 2026 15:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433415;
	bh=+/ABAr4jUQG74OLopSySBp/k6C6QWNWEu6nofhlwPH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gb8+lyIEdeqrxiYQXjdn67q7nAph2SRnyLE5SuoFYXNwOIe7sfKAhM2jc+kgk3MmL
	 XQTLJgGUsDbCagmtQhrBFSWjESqo/hsXilEecjl2bfPzPT3UgoNURuFT2A/OnDMftb
	 ouw8RHsEum3J28ONevuSV05Sh5XHV4Mgukghvgqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0195/1124] RDMA/irdma: Do not allow rereg_mr to revive defunct MRs
Date: Wed, 16 Dec 2026 15:38:56 +0100
Message-ID: <20261216145347.423963719@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index b149c9bf384b1..a81ac1b252562 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3944,6 +3944,9 @@ static struct ib_mr *irdma_rereg_user_mr(struct ib_mr *ib_mr, int flags,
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



