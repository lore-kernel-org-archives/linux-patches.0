Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439370;
	b=qGudQQcIUh765nxQyJmfdmTElua7ZM2PyyrS24sNJbNPt1weLq+5nOyhWzT6mFHpZwbJ
	 e9HAkGG6AoMw2VKw6dPH6rtS8FWno67u7lkuDqdyCxLq532+krQ7U8dvorCUQTRwEd0XR
	 1R/HTdRI8GGwVWR/0u257hgEWyUXVpYeBrpdvTHK8K8fahimlXwrvFaENN0PW1yDeZH0C
	 jQlBv0OOWGFG9Ie+KD0zy6YZZQ7IESBJsJ1wAF6ub82T8KUbcOIdwmn/b7r52rNENFtYB
	 ypPCZV1cC4a3reKbjza1onTToiHTzC/WaJcH8fANp4JrhmCK4XXWmrY3BSNf+79LuoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bj9I9r8VuZHUpekEkMlmNkhs2dwxJuyfHKvif4ASj3U=;
	b=J9O1aqnSB9ZHFmfbHhmPSmyk/EWh7EB2nz3U7KmT4pXCzHYPcSjk1ax36jU92PR7SSG3
	 P23YlgXZUcKG+PhEUUxOY2wN6KNDMf8NbsBWrxc0YgJxhQrDunJ7xUJ0h57wky7NdZ8J1
	 XO/lMVZPOgy8A7yfAzf3t8Faty4A3tWOvoDPkwzGriIUDsDohogLAZ/XoSfJSnDhGJXGx
	 C4aqhXQQ9oTCaPNnuG7eLxFYCZIieI2pb7KsQoeGYF4cVdvApuAJDWy03AQnpdxyd51dM
	 pFutgSnS8cQnlx8PpAyK1jKq8NZRyD+LBS+0WdLclukOIqIcZtAaBohQ8ekunQk/vQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7+Uq2Rd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5D8606A31D;
	Wed, 16 Dec 2026 16:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7+Uq2Rd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8D51F00936;
	Wed, 16 Dec 2026 16:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439370;
	bh=Bj9I9r8VuZHUpekEkMlmNkhs2dwxJuyfHKvif4ASj3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y7+Uq2RdPjRrRVgO6qnylJUZKdm3+dwrrq/AJLtJFdPzipOpg/qsePlVojo/LXk7i
	 46OVv0/Ryz3QRFAPUAQzMWw79PzlO0/fYq16OY4ov1zsapah+dwASKoOITCHrM4dGo
	 NsT9kZlmr6pNPjgY/uUkCWCF6yFc05zUf1v16O6Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frederick Lawler <fred@cloudflare.com>,
	Jacob Keller <Jacob.e.keller@intel.com>,
	Francisco Javier Felix Belmonte <ffelix@inode64.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 672/986] ice: Fix page fault on XDP_PASS skb allocation failure
Date: Wed, 16 Dec 2026 15:48:51 +0100
Message-ID: <20261216145345.012296565@linuxfoundation.org>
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

From: Frederick Lawler <fred@cloudflare.com>

commit 8edd5216eb40e8d41035933dd1be3d5aab5ef8ba upstream.

In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
NULL when it cannot allocate an skb head. ICE currently clears
xdp->data before checking for that failure, then passes the buffer to
libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
find and recycle the page-pool buffer, so the NULL pointer can cause
a page fault instead.

Leave xdp->data intact on the failure path so the helper can recycle
the buffer; it clears the pointer afterward. On success, clear the
pointer only after the skb has taken ownership of the buffer.

Observed on a real machine. Patch not yet tested on a real machine.

BUG: unable to handle page fault for address: ffc0e085fa000010
PGD 0
Oops: Oops: 0000 [#1] SMP NOPTI
RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
PKRU: 55555554
Call Trace:
 <TASK>
 ice_napi_poll+0xd6f/0xf10 [ice]
 __napi_poll+0xbf/0x200
 bpf_trampoline_6442499332+0x79/0x123
 __napi_poll+0x5/0x200
 net_rx_action+0x325/0x7c0
 handle_softirqs+0xd3/0x270
 run_ksoftirqd+0x25/0x30
 smpboot_thread_fn+0xf3/0x220
 kthread+0xfd/0x240
 ret_from_fork+0x12e/0x190
 ret_from_fork_asm+0x1a/0x30
 </TASK>

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Frederick Lawler <fred@cloudflare.com>
Reviewed-by: Jacob Keller <Jacob.e.keller@intel.com>
Tested-by: Francisco Javier Felix Belmonte <ffelix@inode64.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Jesper Dangaard Brouer <hawk@kernel.org>
Link: https://patch.msgid.link/20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/ice/ice_txrx.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -990,7 +990,6 @@ static int ice_clean_rx_irq(struct ice_r
 
 construct_skb:
 		skb = xdp_build_skb_from_buff(&xdp->base);
-		xdp->data = NULL;
 
 		/* exit if we failed to retrieve a buffer */
 		if (!skb) {
@@ -999,6 +998,8 @@ construct_skb:
 			continue;
 		}
 
+		xdp->data = NULL;
+
 		vlan_tci = ice_get_vlan_tci(rx_desc);
 
 		/* probably a little skewed due to removing CRC */


