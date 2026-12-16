Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435509;
	b=hlzuib/3uzN0N51srCNDiDabe5YnvHcfHp18LCb+44h9KpDV3CijM9L+IiHzOtFvKDD2
	 n3HJorn9gRLAEuYmmb31TeAi1/1Wig98xSdOzLaYUip1CXiUV05LRb1lU86XKeieKC1bl
	 5O0c558SqDtRYaImksMiLI0dxKhXzJii7kU6J5kgXhVyJRgGv0ywfMzwSIxtjTpFtUHu5
	 QPEs0idNwxnVhR4bvJI9Rh2zTOSylShpVIrpbBt/nPmh0RX2BaEeQwk4Bp49bfrqKm2rD
	 qygaMIlDxEPhRRNHYlQPR1TOSnf9Up9BztycPjwalzIy82uMoN5+Ye+E6Urevxiw7XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YNYXYxb3I6LfmlgZOKoMxAeq1H15saFw2MaLij7znA=;
	b=ENA0HBr7uza/sTXhCXp6obgc3iNTf5Sk5WO1Gaj1aavg1LIeSGmZGRjZsD2KePNWXl1w
	 ilfYL6cH3FU72rP5Nbmamwh1gP5E0xocsHiBzC6jYb4cUHz6qnxuaip66xa1mfFMyHAfn
	 n8rA6cXSs2Z9wdR9bzB7IHj5V+T1K8gXf5mqowQ44abIKleCr3v38gpKzahjtgVw6b6if
	 Vy/kgUE6okwg23R7+ODQkI7Gzt+zSMWAO/xqfnm1EUSNLi9c7n1tkc467Lo7zkY4y0ZOy
	 MZn0du/PXE6CX6CCld1Ps5MaanIiLzSWzByc/czoqcNY0KGtXRhtJJTPOGpYhggGtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e2S09QVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59C0606A31D;
	Wed, 16 Dec 2026 15:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e2S09QVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEDF51F00936;
	Wed, 16 Dec 2026 15:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435509;
	bh=7YNYXYxb3I6LfmlgZOKoMxAeq1H15saFw2MaLij7znA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e2S09QVrw53raksgRHqi3HyiCLFsKxC5Nds/31UZdhPmjQ3n5TRQ3SeyyzFeDdxNK
	 2oi4JVPEMUPzR7HByu7Ss5HCAi+/wyX+07CJpNcG62Xd5QWkHG+ofkxychp+1OVTIX
	 Aw3TxxQzuJ51zH+EZeke9wiCPOw2qdCTlyy6cTzk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amaan Cheval <amaan.cheval@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0698/1124] xsk: initialize the struct netdev_bpf passed to ndo_bpf
Date: Wed, 16 Dec 2026 15:47:19 +0100
Message-ID: <20261216145400.243455136@linuxfoundation.org>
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

From: Amaan Cheval <amaan.cheval@gmail.com>

commit f973fc680174260d7338d6249b815bb4f088265a upstream.

xp_assign_dev() and xp_disable_drv_zc() declare a struct netdev_bpf on
the stack, set command, xsk.pool and xsk.queue_id, and pass it to the
driver's ndo_bpf. Nothing else in the struct is initialized. That
includes extack, which belongs to the XDP_SETUP_PROG member of the
union and lies past the end of the xsk member, so a driver that reads
xdp->extack on this path gets whatever was on the stack.

gve and idpf read it. Since commit 091a3b6ff2b9 ("gve: Use extack to
log xdp config verification errors") gve_xdp() passes xdp->extack to
gve_verify_xdp_configuration() on the pool path, and that function
stores an error message through it whenever the configuration is
refused, for example when a zero-copy socket is bound while the RX and
TX queue counts do not allow XDP. Since commit 3d57b2c00f09 ("idpf: add
XSk pool initialization") idpf_xsk_pool_setup() passes it to
NL_SET_ERR_MSG_FMT_MOD() on its error paths. With
CONFIG_INIT_STACK_ALL_ZERO the pointer is NULL and the message is
skipped; otherwise the driver writes to wherever the uninitialized
pointer points.

Initialize the struct in both functions, so that extack is NULL on this
path for every driver. dev_xdp_install() already clears the struct it
passes to ndo_bpf with memset(), and the BPF offload code uses an empty
initializer.

This was discovered by an AI code review agent reading gve_xdp() while
preparing "gve: do not verify the XDP configuration on program or pool
removal". It was reproduced on gve, with that fix applied, on gVNIC in
GQI-QPL mode (GCE n2-standard-4) on net at
commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
segments on IPv6 listeners"), built with
CONFIG_INIT_STACK_ALL_PATTERN, by binding a zero-copy AF_XDP socket at
the default queue counts and MTU 1460 with repro/xsk/xsk_trigger.c from
the Link below:

  # ./xsk_trigger eth0 0

  Oops: general protection fault, probably for non-canonical address 0xfefefefefefefefe: 0000 [#1] SMP NOPTI
  RIP: 0010:gve_verify_xdp_configuration.cold+0x1d/0x2e [gve]
  Call Trace:
   gve_xdp+0x47/0x4d0 [gve]
   xp_assign_dev+0x2c8/0x350
   xsk_bind+0x1ba/0x4e0

With this patch the same bind is refused with -EINVAL and no fault.
The idpf case was found by reading the code and was not run.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 3d57b2c00f09 ("idpf: add XSk pool initialization")
Fixes: 091a3b6ff2b9 ("gve: Use extack to log xdp config verification errors")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261204062857.730993-3-amaan.cheval@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xdp/xsk_buff_pool.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -144,7 +144,7 @@ EXPORT_SYMBOL(xp_fill_cb);
 
 static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
 {
-	struct netdev_bpf bpf;
+	struct netdev_bpf bpf = {};
 	int err;
 
 	ASSERT_RTNL();
@@ -169,7 +169,7 @@ int xp_assign_dev(struct xsk_buff_pool *
 	u8 umem_flags = pool->umem->flags;
 	bool mbuf = flags & XDP_USE_SG;
 	bool force_zc, force_copy;
-	struct netdev_bpf bpf;
+	struct netdev_bpf bpf = {};
 	u32 frame_size;
 	int err = 0;
 


