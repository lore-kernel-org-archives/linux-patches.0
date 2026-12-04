Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387992;
	b=xa0VmIlGouRGyUUop8LACNfgnjIv0s8rDObMsl/iRnKpyq/xI8CACy3mNR4gB0Uqb70W
	 5Y90bjhn6KrT2NFkIi/DeeNJwgcy5YN2BbQTPIiSBQkKExxWE1/y/PyIVL3ZniOEFDLhp
	 B3EtV+xdp2SrRbGiPhPBcJCcZj4GOcqNs16fU5PbZx1CBQV1jmjZHj7DsDPyx68W6rQIF
	 ezUHdZ4PxZftsIMaEkB1aZ9v2ssr+lFmJEyHL6PkHpuqwDFZeN7rZxNH/59ZXI7D1Qjje
	 q4mRULNBGIkxDFSS7TxxzQGIl3INR9bhMC8IWtvsEj7E8l6u8sUsVjbyvl1F6CBmXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CEcQxR1tmvecgvEH/27wkfsShPclRMPr2D+5Ndpwnco=;
	b=vKh8U2A8oNleNs3nboBTjoxKJOpRwOmPiYnbbGCYjTz9Yc+FUwpPFmWdJvUy+KWdbbkl
	 38QB6iRhFEcMihhuxbGT9LQ+oj6xVQdx3lSxODXhnZvCA6McWhgUwSPy7D4jdymfHZ4+p
	 ISDvDPwlPLy2qzdXTG9RbzG7zSmfxNX9UqPIJmFkcSXf4fE1vPHMUfteq5ZsDu//7sA/8
	 rm3b8NlZcj0SA0G6JCllJ+bPOysV+JQDau02CwZFVIL3k+M/93C2025H6NBUJHbEF1jIv
	 xuUSrkGv5nrdhSWn5HTLOh4OXhy7I2xKfYNohCVaVA0x0xRg5zaPeApJIwMKF3m5rSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zk3JAhnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26655606A32C;
	Fri,  4 Dec 2026 12:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zk3JAhnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447DB1F000CE;
	Fri,  4 Dec 2026 12:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387991;
	bh=CEcQxR1tmvecgvEH/27wkfsShPclRMPr2D+5Ndpwnco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zk3JAhnH/XUIq6uF/UyAS0cRnUT5xW01oycCDltd99HbD+w+l7/oUBuV99zbSlwGe
	 Ts4L/MKsWqXd2ldAyoTAk9JYy1Qm88J7ZP+YoZNGqF9jDbhU0a/9H9oOJIdJjb4Xx4
	 4IJ8/HEDgCld4WoX7MUDDXuLtxkycZvuKLgaPfnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <yi1.lai@intel.com>,
	Joel Granados <joel.granados@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0441/1059] net/rds: do not fail init when CONFIG_SYSCTL=n
Date: Fri,  4 Dec 2026 18:59:32 +0900
Message-ID: <20261204100655.734781601@linuxfoundation.org>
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

From: Allison Henderson <achender@kernel.org>

[ Upstream commit fbea154a86641d2543a871aa19f7c77a366de542 ]

With CONFIG_SYSCTL=n, register_net_sysctl() and register_net_sysctl_sz()
are inline stubs that return NULL.  rds_sysctl_init(),
rds_ib_sysctl_init() and rds_tcp_init_net() all treat that NULL as
-ENOMEM, so RDS refuses to initialize at all even though every tunable
has a sane compiled-in default.

When RDS is built in, that is worse than a missing feature: the failed
rds_init() destroys rds_wq, but the rds_rdma initcall still runs, and
when rds_ib_sysctl_init() fails the same way, the error path in
rds_ib_init() flushes the already freed workqueue:

  BUG: KASAN: slab-use-after-free in touch_wq_lockdep_map
  ...
   __flush_workqueue
   rds_ib_init
   rds_rdma_init
  ...
  Allocated by task 1:
   alloc_workqueue_noprof
   rds_threads_init
   rds_init
  ...
  Freed by task 0:
   kfree
   rcu_do_batch

Only treat the NULL return as a failure when sysctl support is actually
compiled in.  The exit paths need no change: unregister_net_sysctl_table()
is an empty stub with CONFIG_SYSCTL=n and already tolerates a NULL header
otherwise.

The underlying problem of built-in transports initializing after
rds_init() has failed is independent of sysctl and is addressed
separately.

Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202610190310.9737b2e3-lkp@intel.com
Fixes: 3e5048495c85 ("RDS: sysctls")
Fixes: e6babe4cc4ce ("RDS/IB: Stats and sysctls")
Fixes: c6a58ffed536 ("RDS: TCP: Add sysctl tunables for sndbuf/rcvbuf on rds-tcp socket")
Suggested-by: Joel Granados <joel.granados@kernel.org>
Signed-off-by: Allison Henderson <achender@kernel.org>
Reviewed-by: Joel Granados <joel.granados@kernel.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Link: https://patch.msgid.link/20261021195837.142802-2-achender@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Kept the existing register_net_sysctl() call in tcp.c context, since register_net_sysctl_sz() doesn't exist here, and changed only the if condition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rds/ib_sysctl.c | 2 +-
 net/rds/sysctl.c    | 2 +-
 net/rds/tcp.c       | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/rds/ib_sysctl.c b/net/rds/ib_sysctl.c
index e4e41b3afce71..e957c4317df97 100644
--- a/net/rds/ib_sysctl.c
+++ b/net/rds/ib_sysctl.c
@@ -115,7 +115,7 @@ void rds_ib_sysctl_exit(void)
 int rds_ib_sysctl_init(void)
 {
 	rds_ib_sysctl_hdr = register_net_sysctl(&init_net, "net/rds/ib", rds_ib_sysctl_table);
-	if (!rds_ib_sysctl_hdr)
+	if (!rds_ib_sysctl_hdr && IS_ENABLED(CONFIG_SYSCTL))
 		return -ENOMEM;
 	return 0;
 }
diff --git a/net/rds/sysctl.c b/net/rds/sysctl.c
index e381bbcd9cc1c..271113373bad1 100644
--- a/net/rds/sysctl.c
+++ b/net/rds/sysctl.c
@@ -104,7 +104,7 @@ int rds_sysctl_init(void)
 
 	rds_sysctl_reg_table =
 		register_net_sysctl(&init_net, "net/rds", rds_sysctl_rds_table);
-	if (!rds_sysctl_reg_table)
+	if (!rds_sysctl_reg_table && IS_ENABLED(CONFIG_SYSCTL))
 		return -ENOMEM;
 	return 0;
 }
diff --git a/net/rds/tcp.c b/net/rds/tcp.c
index 495fce3f7e459..fa04f71c9050c 100644
--- a/net/rds/tcp.c
+++ b/net/rds/tcp.c
@@ -644,7 +644,7 @@ static __net_init int rds_tcp_init_net(struct net *net)
 	tbl[RDS_TCP_SNDBUF].data = &rtn->sndbuf_size;
 	tbl[RDS_TCP_RCVBUF].data = &rtn->rcvbuf_size;
 	rtn->rds_tcp_sysctl = register_net_sysctl(net, "net/rds/tcp", tbl);
-	if (!rtn->rds_tcp_sysctl) {
+	if (!rtn->rds_tcp_sysctl && IS_ENABLED(CONFIG_SYSCTL)) {
 		pr_warn("could not register sysctl\n");
 		err = -ENOMEM;
 		goto fail;
-- 
2.53.0



