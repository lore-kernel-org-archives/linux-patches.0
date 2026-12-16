Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442346;
	b=sr7yzTv3a16JiD493QcPjy+BtU6RowOIq9gzT/1c03xrwMZtWKMDbyI4dy+Y2BsRpZOT
	 50CBStJzwFaljy/iwhk4BOREvh0g8eZ2GsvmxdDaXYRyqUaYFcP51isuU1FDCailwmThj
	 qjI8UqtnWRGqiwOTd9csNDxBibn0H0ynUYOFcgRAxSkFwJTzhXmN0pVbMykFVbLQYhCaO
	 deAzMMqPu8GCEl18jugNl7Lq6n5zluKd5Yq3ph6JV8XYC7ZSb/mMp3wQlbQhoE+G/JlrH
	 Kjm15TlxrLCsteAMA8sOjjHH50uHRnYMH4hrrd2tqDlwzVsYN34XJhG/zdRNUw9B9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q0Br0JzKW/343vqTpJuRdb82uI9hi3yjmNg0qF+iyZM=;
	b=F8LDPwLfLEgNdRTqQKi0nnbFNgPNHqOR333PfEjC1MWy0pXRauZisK5BLSfUDA77zVAQ
	 qdnoEeRxRLhbvb7fpq1or3V9Bqe6EmyFTi6X1se4HDL3eobgoPVeYtJSiFQwtu4ZKVgSu
	 yLdWdQ945GgR/V5sNeNNwC3amPDdXxMIBYj5bw4dozK6tNF2gnOrUTg9+8QOHZCnS9fAn
	 I8Vi8968uk+WPvZlYZ5Su8lKUxlNHwoKBJtPVRST8SH2GnerTUl621Ir8/mtuslqDOZmU
	 b3TdUIz7Gx3PKyZP923PIP+h/eMcjsUOBiFx7k35u051CIV3Kpv2aSmk/vLZFHCBeWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lk8FbU4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED58606A31D;
	Wed, 16 Dec 2026 17:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lk8FbU4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B58E1F00936;
	Wed, 16 Dec 2026 17:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442345;
	bh=Q0Br0JzKW/343vqTpJuRdb82uI9hi3yjmNg0qF+iyZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lk8FbU4Bzeya/2E9gV9XJfw4dFMpXlV/vtJ027/TsKZ2JShXLwbltaxHFpqqI7mrm
	 4zF/tutNHiahx3AjmV4foyxGajfoitrThlo2xYCBVpcjR01ZsG8OTSyfyW43JHgSeh
	 cc4LBXySRcv9KzTBq4DO3DapccMy19ZBobZilaaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amaan Cheval <amaan.cheval@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 747/747] gve: do not verify the XDP configuration on program or pool removal
Date: Wed, 16 Dec 2026 15:53:37 +0100
Message-ID: <20261216145325.265175056@linuxfoundation.org>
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

From: Amaan Cheval <amaan.cheval@gmail.com>

commit e6df06398b2c6f5ceff6c825bcf3b79794575af7 upstream.

gve_xdp() runs gve_verify_xdp_configuration() before it looks at the
command, so the check also applies when a program is removed or an
AF_XDP zero-copy pool is disabled. gve has no ndo_change_mtu, so the
MTU can be raised past the XDP limit while a program is attached. From
then on every removal fails with -EOPNOTSUPP.

The core does not expect a removal to fail. With a netlink attach the
program cannot be removed until the MTU is lowered again:

  # ethtool -L eth0 rx 1 tx 1
  # ip link set dev eth0 mtu 1460
  # ip link set dev eth0 xdp obj xdp_pass.o sec xdp
  # ip link set dev eth0 mtu 4000
  # ip link set dev eth0 xdp off
  Error: gve: XDP is not supported for mtu 4000.

With a bpf_link the release path ignores the error. The core warns and
drops its reference while the driver keeps running the program:

  WARNING: net/core/dev.c:10824 at bpf_xdp_link_release+0x194/0x1a0, CPU#0: xdp-hold/1293

After that no program is listed on the device, but the driver still
runs it on received packets and it stays loaded.

Only run the check when a program is installed or a pool is enabled.
Installing at an unsupported MTU is still refused.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net at
commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
segments on IPv6 listeners") with reproduce.sh at the Link below, on an
unmodified kernel and without error injection; the output above is from
that kernel. The script runs the equivalent of the commands above with
its own XDP program, and the bpf_link case with a small loader. On the
patched kernel both removals succeed, there is no warning, the program
stops processing packets, and a new attach at MTU 4000 is still refused.
gve_xdp() and the check are shared by the two queue formats that support
XDP. On DQO-RDA (c3-standard-4, HW-GRO off, 2K RX buffers) the
unmodified kernel fails in the same way and the patched kernel does not.
Unloading gve there with the program attached at MTU 4000 hits the
WARN_ON() in dev_xdp_uninstall() on the unmodified kernel and gives no
warning on the patched kernel.

drivers/net/queues.py passes on the patched kernel; drivers/net/xdp.py
was not run, it needs a second host.

The AF_XDP pool disable path was tested on a second n2-standard-4 VM
(GQI-QPL, network MTU 3000), because gve only enables a zero-copy
pool when one UMEM frame holds the device's maximum MTU. A zero-copy
socket was bound at MTU 1460 with no program attached, the MTU raised
to 3000 and the socket closed. The unmodified kernel logs:

  Failed to disable zero-copy!
  WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0xa7/0xd0, CPU#3: kworker/3:1/64

After the warning the core frees the pool anyway, while gve still has
it DMA-mapped and, if a program is attached, its queues still point at
it. That last case was found by reading the code and not reproduced.

On the patched kernel the pool is disabled and there is no warning.
The same warning appears at an unchanged MTU when the queue counts are
raised while the pool is bound, which gve allows when no program is
attached; on the patched kernel it does not.

This bug was found and fixed with the help of an AI coding assistant
over an interactive session; it read the driver and the XDP core, and
ran the tests above.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 75eaae158b1b ("gve: Add XDP DROP and TX support for GQI-QPL format")
Fixes: fd8e40321a12 ("gve: Add AF_XDP zero-copy support for GQI-QPL format")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Link: https://patch.msgid.link/20261204062857.730993-2-amaan.cheval@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Amaan: Backport to 6.12.y: this tree does not have
  commit 091a3b6ff2b9 ("gve: Use extack to log xdp config verification
  errors"), so the check is still verify_xdp_configuration(dev) and takes
  no extack. The two added calls use that. ]
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/google/gve/gve_main.c |   22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1833,17 +1833,27 @@ static int gve_xdp(struct net_device *de
 	struct gve_priv *priv = netdev_priv(dev);
 	int err;
 
-	err = verify_xdp_configuration(dev);
-	if (err)
-		return err;
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		/* Removing a program must not depend on the configuration
+		 * still being valid for XDP: the core does not expect an
+		 * uninstall to fail.
+		 */
+		if (xdp->prog) {
+			err = verify_xdp_configuration(dev);
+			if (err)
+				return err;
+		}
 		return gve_set_xdp(priv, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
-		if (xdp->xsk.pool)
-			return gve_xsk_pool_enable(dev, xdp->xsk.pool, xdp->xsk.queue_id);
-		else
+		if (!xdp->xsk.pool)
 			return gve_xsk_pool_disable(dev, xdp->xsk.queue_id);
+
+		err = verify_xdp_configuration(dev);
+		if (err)
+			return err;
+		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
+					   xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}


