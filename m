Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387944;
	b=QtI4guekxV7uUj6DllT1WcooPTqF9dAU1Abt2IfFjytp719lrJJijVVoWAH155AbdWXL
	 ngWrtJ7TskI3U/iakEfqh27Om9m3WEJYUfgA9kZ609wrYmMElu/STbJWjPeiqiqAPjr/w
	 2RSaxm5sv9lqq0mhUp41Xj/wWV7uCS+QE8NFiakwAY3ekd2cJx8U5qW9W98tvQBJlyMnv
	 jSDCr4E7X1deo2+1RyaiKZzuQZR20l2o1S0uqDyoug+3JBEEaYY2uBn2/WzDniM6H/ET+
	 L6TS+s9kC+4oJPiHWNJ+/BUu4AA5EtDWoilyH5Rhegfdrfy85yiLMOnfWHwkSkNEN3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PfhWDP2exPr5fn+4BR/U59esCixbPPlLN0n1FM1AgAE=;
	b=bElX73J8T4BLNTcHYGWTGTQ4FuCEuWxTFSy3tnV7thBUtoYFsDp3KjqRuPekfFjm0Jd3
	 MQlDxxo9k7LFnelYrAYrg/+UM6C+59SvtNnwtHHEqZrCwATA2UYY4bsHXYiQp4NHuTb+K
	 qUW/qov9iq+kRKpGLEtCCigO/C1vU9vJ2q0dyzuLFhDUCfo1ukgKG/eOhM2D/Sxynbpzd
	 bAK89Lcob24Nh395OJUyFUSU2k5xLgzKL6PHlvuURLWvL5VASZg9N7NxJtjcdMBK927Yx
	 uHj1oU3/V+J/8m0OksVtdYsN6ye+RTtWDNteqZLwarIhOS/wFo6UN0opD98d8SrF1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QdWLmd9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783BD606A32C;
	Fri,  4 Dec 2026 12:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QdWLmd9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66DF1F00933;
	Fri,  4 Dec 2026 12:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387944;
	bh=PfhWDP2exPr5fn+4BR/U59esCixbPPlLN0n1FM1AgAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QdWLmd9/WQHiFfqAZ+MBtepyb57uhPnBDThoE+Z+/UfgIXMPjltNhMhjsxo2fCZHk
	 i9wVokQ5ymqlGcEw6glzNOKfhI4UKPFcEK8nqG8GATVTOMWDl4KhardTZFsf0Z+nZh
	 RIUCawW9pjPTrROCDFi/ERGe0iZkxN3OSLvM5aag=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0423/1059] nfsv4/pnfs: use the MDS authflavor for data server connections
Date: Fri,  4 Dec 2026 18:59:14 +0900
Message-ID: <20261204100655.291700999@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>

[ Upstream commit 4b27670ea25b955b710021151471cb252240b1e0 ]

When a pNFS client connects to an NFSv4.1 data server, the EXCHANGE_ID
is always attempted with RPCSEC_GSS krb5i first, even if the auth flavor
with the MDS is AUTH_SYS. On a host that runs rpc.gssd but has no usable
machine credential, every first contact with a data server therefore
upcalls to rpc.gssd before falling back to AUTH_SYS.

As nfs4_discover_server_trunking is serialized by nfs_clid_init_mutex
such an extra upcall creates a backlog of DS connections when many files
accessed in parallel.

Pass the authflavor of the MDS lease to nfs4_alloc_client() and skip
the krb5i attempt if the MDS already ended up with AUTH_SYS. Nothing
changes for the MDS itself, or for data servers of an MDS whose lease
was established with krb5i.

Fixes: 4edaa308888b ("NFS: Use "krb5i" to establish NFSv4 state whenever possible")
Signed-off-by: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
[ sashal: Context-only adaptation: dropped the xprtsec/timeout context lines in internal.h and the TLS xprtsec block in nfs4_set_ds_client(), so the authflavor line follows .cred. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/internal.h   | 1 +
 fs/nfs/nfs4client.c | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index d71098bb69e17..456629ba3e7ff 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -81,6 +81,7 @@ struct nfs_client_initdata {
 	struct net *net;
 	const struct rpc_timeout *timeparms;
 	const struct cred *cred;
+	rpc_authflavor_t authflavor;		/* Auth flavor to use for DS connection */
 };
 
 /*
diff --git a/fs/nfs/nfs4client.c b/fs/nfs/nfs4client.c
index fb5b8f2d1dcca..fa1decf3a225e 100644
--- a/fs/nfs/nfs4client.c
+++ b/fs/nfs/nfs4client.c
@@ -236,8 +236,12 @@ struct nfs_client *nfs4_alloc_client(const struct nfs_client_initdata *cl_init)
 	/*
 	 * Set up the connection to the server before we add add to the
 	 * global list.
+	 *
+	 * Prefer krb5i unless the caller already knows AUTH_UNIX is required.
 	 */
-	err = nfs_create_rpc_client(clp, cl_init, RPC_AUTH_GSS_KRB5I);
+	err = -EINVAL;
+	if (cl_init->authflavor != RPC_AUTH_UNIX)
+		err = nfs_create_rpc_client(clp, cl_init, RPC_AUTH_GSS_KRB5I);
 	if (err == -EINVAL)
 		err = nfs_create_rpc_client(clp, cl_init, RPC_AUTH_UNIX);
 	if (err < 0)
@@ -983,6 +987,7 @@ struct nfs_client *nfs4_set_ds_client(struct nfs_server *mds_srv,
 		.net = mds_clp->cl_net,
 		.timeparms = &ds_timeout,
 		.cred = mds_srv->cred,
+		.authflavor = mds_clp->cl_rpcclient->cl_auth->au_flavor,
 	};
 	char buf[INET6_ADDRSTRLEN + 1];
 
-- 
2.53.0



