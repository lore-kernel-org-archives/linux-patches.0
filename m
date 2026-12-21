Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869151;
	b=T3WWDZF9kx0CvjH12tMqCADaapByYk9Qaaf5B37TsRrnk+1OPU4J1mrWstf2aatjLhgw
	 Ts8XPEsGEtDtXkuu5vnS5mZq9Dl3xhyEHUFjr7HD/OpDyLTBgCXiaWJhuMPxvc74rNlGC
	 HRd/n3tomAk5JNuBIkOMfBHx/n875AwoJNvsIGSinWWltORJXLmXux3LLMGwIzVfSiIMs
	 7JUJ83mHdS2b1UFRPoC+v6eU5HxE1DJQDop33ty4RLZrsRAbg/cPK1B7XoYnrrZViH5rp
	 sKqEy7+i5N1BT+aKNDBWRn8gBBuT7gNZHKx9wLuMvlHp8UOJeB5I1Z/ZCKpM/4jV9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XYKXR45IkW7NZP6rnwjtH0EPeTXOnnkDOCAjlAyTPtU=;
	b=ozD61CML3b48YweidBEr5Mla1fXNa+yGUeSGuc2ZOoQReG+YEdyop76aizRP6tA0r2sY
	 KQq74XSh7MwtLBfoVU77MPtOD8oGGaoXeJbDqiJrSRNta9H8fdyslPymsRgd9rybtzSTR
	 dUhKeJPODfTOYOnrdJ6LNvbqQZOMKMonICfbFI4byWEExLGgzS+8tujgjezaYdzJL3qAe
	 0v7803GvHbbzaqBJQfBv8ZDwUImlCRSpy/9YbPhXbJ/iH/K1HJ5i2ZXFMYXkKSsWssE0+
	 KL8MhuI9RqFY1jgXeYxCOYDEzYLkyOnitfMaZqRN6TIc9hxcqKnEdkek5bAE0ylIlcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UVggmt2s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB433606A31A;
	Mon, 21 Dec 2026 16:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UVggmt2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014CC1F000D9;
	Mon, 21 Dec 2026 16:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869151;
	bh=XYKXR45IkW7NZP6rnwjtH0EPeTXOnnkDOCAjlAyTPtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UVggmt2s/sdnDDIT0dAwu7eF99yFyB+BZ6uOG+EDjP2kYF8dnvrCkruyTFi+vMC7G
	 AyYLY1N5Qw06h8VXP3mTcn8GrrcSASzjmyu30KHhM7lsvqUylONwQd/dcXL/LSYvDE
	 DZ29e6zdkgEQD2x/QWYTfFCDq8MOSkSeD+hT5lVk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 283/359] libeth: xsk: Count each XDP_TX buffer on its own
Date: Mon, 21 Dec 2026 16:53:03 +0100
Message-ID: <20261221155112.622726254@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit c6bbbc54589a95ba9991c2bf8f1a3fdb66237430 ]

libeth counts the completed buffers of an XSk XDP_TX frame from its
shared info, which it reads at the bulk flush, not when it queues the
frame. A zero-copy buffer keeps its shared info in the UMEM, which
userspace may write at any time. Once the last patch of this series
moves it into the buffer pool, the next multi-buffer frame of the poll
can overwrite it first.

It also goes wrong without userspace. When the XDPSQ fills up inside a
multi-buffer frame, libeth sends the first buffers, drops the rest, and
still reports the whole frame.

Make libeth count each buffer on its own SQE, and the packet on the
head. A partly sent frame now counts the bytes of the buffers sent.
Stats stay the same for frames sent in full. It does not fix the
in-flight XDP_TX count that idpf keeps on its XSk queues.

Found by an AI agent while reviewing this code. Not triggered at
runtime.

Fixes: b3ad8450b4dc ("libeth: xsk: add XSk XDP_TX sending helpers")
Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261210075229.2611142-2-bjorn@kernel.org
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/libeth/tx.h  | 8 +++++---
 include/net/libeth/xdp.h | 9 ++++++++-
 include/net/libeth/xsk.h | 6 ++++--
 3 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/include/net/libeth/tx.h b/include/net/libeth/tx.h
index c3db5c6f16410..a8cf03c8be718 100644
--- a/include/net/libeth/tx.h
+++ b/include/net/libeth/tx.h
@@ -22,7 +22,8 @@
  * @LIBETH_SQE_XDP_XMIT: &xdp_frame, unmap and xdp_return_frame_bulk(), stats
  * @LIBETH_SQE_XDP_XMIT_FRAG: &xdp_frame frag, only unmap DMA
  * @LIBETH_SQE_XSK_TX: &libeth_xdp_buff on XSk queue, xsk_buff_free(), stats
- * @LIBETH_SQE_XSK_TX_FRAG: &libeth_xdp_buff frag on XSk queue, xsk_buff_free()
+ * @LIBETH_SQE_XSK_TX_FRAG: &libeth_xdp_buff frag on XSk queue, xsk_buff_free(),
+ *			    stats
  */
 enum libeth_sqe_type {
 	LIBETH_SQE_EMPTY		= 0U,
@@ -50,9 +51,10 @@ enum libeth_sqe_type {
  * @xsk: XSk Rx frame from XDP_TX action
  * @dma: DMA address to unmap
  * @len: length of the mapped region to unmap
- * @nr_frags: number of frags in the frame this buffer belongs to
+ * @nr_frags: number of frags in the frame this buffer belongs to, not for XSk
  * @packets: number of physical packets sent for this frame
- * @bytes: number of physical bytes sent for this frame
+ * @bytes: number of physical bytes sent for this frame, or for this buffer
+ *	   on XSk
  * @priv: driver-private scratchpad
  */
 struct libeth_sqe {
diff --git a/include/net/libeth/xdp.h b/include/net/libeth/xdp.h
index 898723ab62e81..66a3c4ec9967e 100644
--- a/include/net/libeth/xdp.h
+++ b/include/net/libeth/xdp.h
@@ -1794,12 +1794,19 @@ __libeth_xdp_complete_tx(struct libeth_sqe *sqe, struct libeth_cq_pp *cp,
 	switch (type) {
 	case LIBETH_SQE_XDP_TX:
 	case LIBETH_SQE_XDP_XMIT:
-	case LIBETH_SQE_XSK_TX:
 		cp->xdp_tx -= sqe->nr_frags;
 
 		cp->xss->packets++;
 		cp->xss->bytes += sqe->bytes;
 		break;
+	case LIBETH_SQE_XSK_TX:
+		cp->xss->packets++;
+		fallthrough;
+	case LIBETH_SQE_XSK_TX_FRAG:
+		/* One buffer per SQE, see libeth_xsk_tx_fill_buf() */
+		cp->xdp_tx--;
+		cp->xss->bytes += sqe->bytes;
+		break;
 	default:
 		break;
 	}
diff --git a/include/net/libeth/xsk.h b/include/net/libeth/xsk.h
index 249b1c7407881..2cd4252a3445f 100644
--- a/include/net/libeth/xsk.h
+++ b/include/net/libeth/xsk.h
@@ -129,6 +129,10 @@ libeth_xsk_tx_fill_buf(struct libeth_xdp_tx_frame frm, u32 i,
 
 	sqe = &sq->sqes[i];
 	sqe->xsk = xdp;
+	/* Count each buffer on its own SQE. The shared info of the frame
+	 * may change before the bulk is flushed.
+	 */
+	sqe->bytes = desc.len;
 
 	if (!(desc.flags & LIBETH_XDP_TX_FIRST)) {
 		sqe->type = LIBETH_SQE_XSK_TX_FRAG;
@@ -136,8 +140,6 @@ libeth_xsk_tx_fill_buf(struct libeth_xdp_tx_frame frm, u32 i,
 	}
 
 	sqe->type = LIBETH_SQE_XSK_TX;
-	libeth_xdp_tx_fill_stats(sqe, &desc,
-				 xdp_get_shared_info_from_buff(&xdp->base));
 
 	return desc;
 }
-- 
2.53.0



