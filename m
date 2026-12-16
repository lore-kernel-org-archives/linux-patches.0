Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439127;
	b=MBMwfBT4ORA3ttftqCJLf4r2Q5DvMKqqs4ELdFePeERTk0gBT3hX7axbQGOCIvcUkjyZ
	 1I0DldHD9NmHP0ClnCc0Qk3mOSDKA4dXbgS/3dm9AUT7nML6qLVXj4UOfFU0E1vJsJWtL
	 hCCKyV8lCMLpqXTb9Aq/Pf14C4WxRztdp8i05K2KR35gY4NyUlYNpCQh72iTrw2nIZXYX
	 gksrEDssH/qC20SzQloyz7xXW5TPMTDIRvsVbOVAVAt+UOcj0t+IBC+TuijjeBZwwd6vV
	 CvpTtSxFaHKTF9VCyYvxlJbTjas4EIfzGCP5ULdxtR3KLmOg5N+y5XHexR8TQ0mS7pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JZt05XtTjfUjVUYodIvNVijREpj1xMi86fXDmht2yWc=;
	b=AcVUV3LVHSsm53gR5FzWwU8SRaU4sKgnfEjI69Rbb/z0ccQ/2lBoYippnH7gGB5Yx0fM
	 Jj3kBF60T7gksDlMZGVxx5Bmkm1LyE49t6NAPsIv9yj/zWhvTRdjmWc7AquqFhUez88Dh
	 iayKCKOnwDW2C9Pajm4GUEwyH+Iw3VsyiI5Atx60tthp8RCnwjkVkQ5988ZmVrgYilyX+
	 T2dq2B8VOESrxev9T7t/RnY+ceK05PCpQ35SSDhqFcSg8LdclF4Wo5NbzMwRzbQ43QI4g
	 NuSJs1iTW2m+kfDbh/GkQJe+boIBEnP7ToFJjwc6lrwSWvtJDyTMkzqJnQq+rQn8CXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PNK7tqRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40810606A322;
	Wed, 16 Dec 2026 16:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PNK7tqRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CE81F01570;
	Wed, 16 Dec 2026 16:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439127;
	bh=JZt05XtTjfUjVUYodIvNVijREpj1xMi86fXDmht2yWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PNK7tqRZnccXML5uFn9mYdJ15adD8CxNfEVC9cjU9r7b46pUlmn/sUy8aUw24S+Wg
	 glrRgsM2Zw0fZvstZiG1dv2alSByyNKWXCDZLrrucnb8yout9sGR6q6JnZxjKmSlf7
	 Kw0zKPr0mrnHM+/kTYk6n7ePxGwHq64veGhqOkNU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amaan Cheval <amaan.cheval@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 586/986] xsk: initialize the struct netdev_bpf passed to ndo_bpf
Date: Wed, 16 Dec 2026 15:47:25 +0100
Message-ID: <20261216145342.949822972@linuxfoundation.org>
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
@@ -149,7 +149,7 @@ EXPORT_SYMBOL(xp_fill_cb);
 
 static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
 {
-	struct netdev_bpf bpf;
+	struct netdev_bpf bpf = {};
 	int err;
 
 	ASSERT_RTNL();
@@ -178,7 +178,7 @@ int xp_assign_dev(struct xsk_buff_pool *
 	u8 umem_flags = pool->umem->flags;
 	bool mbuf = flags & XDP_USE_SG;
 	bool force_zc, force_copy;
-	struct netdev_bpf bpf;
+	struct netdev_bpf bpf = {};
 	u32 frame_size;
 	int err = 0;
 


