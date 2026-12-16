Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441096;
	b=Nl3fJ0AjXRHmkrcj7BrFw1530A+KckXBzpXULd21KTP0UT7zhidXNHUoACPMsQ7CtbDA
	 MYTC5GCjAdEhYLMeE/pDxunYdbuEKcdGD7VDmXmRTSwZWaD6/CV3IaPOwH6XXkKTc1uyS
	 NgHZkrNSxqsuRuGWwBBuAH0UdZQ/XCBYzXe5i5he7Uz252HWi/1Qg9ZphFpi3Zry2/B/F
	 OZ7/yPdDhjnogU4t54szlBK+X7tdAQ3FDFlKU4xTnF3tn6w92OVMinHCeGmpHIVysoUoR
	 lDPd2heqizwg5MIp8Xd5Vz8XUob9tHoWpU91co2BReDfK7bwBk0ZAqwwzFhc1qpYwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ab0JjUvpWNeMq/we0GKsgPuGHBtvGN3I0aSIo+AJO1Q=;
	b=3anECgVc+BfulzA+9S9myn6hx0YNq5+wBZXrNAhlZLa5/YIzOx1YAbwjssKY4ibao5eK
	 sIhm/P425Getg/kZ0Jj4qB8o8GspvdENAW1XSMCbuz5Z+yStKrI7re6cimWEo7So3MhPG
	 troxUnL+552pd2OVdyQMNRQy2QM+SeH5fp/FioFyn/tVg8nV1drRMz/SoQFB5oIGA8TjV
	 r7RBvIUZq3rCgoOn16nkrhF078SXWYXhSPKGSQA6eDqO24zyhr8XQQOqQfEoZuRV3R5Q8
	 RxPlFuQk6Cie8VZX4xb2QLYDTdV6ooBHYcTQ/zRKibUStAdBscth/vrO4gh9BHB+XUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CTvj/qK5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD5C606A31D;
	Wed, 16 Dec 2026 17:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CTvj/qK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BAA51F00936;
	Wed, 16 Dec 2026 17:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441095;
	bh=ab0JjUvpWNeMq/we0GKsgPuGHBtvGN3I0aSIo+AJO1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CTvj/qK5U82qlzdz86UmtlOoAnV2CXPiTfE47y4FfUVjXg1nr/NzEEWgoWZ9Wglb7
	 zeG44gJWSKPkqphfnZ81jmHmmkBO4v1FfYN3nu3jzOcPnZdTSMOZURtDrHKo2MRLek
	 63AnqjobITEFtCZ/CTq0d+eKYECXJVzP9Y4MQmvk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 265/747] Bluetooth: L2CAP: clear the SDU before the receive callback
Date: Wed, 16 Dec 2026 15:45:35 +0100
Message-ID: <20261216145313.029036095@linuxfoundation.org>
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

From: Piyus Kedia <piyus@iiitd.ac.in>

[ Upstream commit 76248359ac32e97cd7d1bd55a4c94a2ad4009871 ]

l2cap_ecred_data_rcv() completes a reassembled SDU by calling
l2cap_ecred_recv() with chan->sdu still set, and only clears the
reassembly state after it returns:

	if (chan->sdu->len == chan->sdu_len) {
		err = l2cap_ecred_recv(chan, chan->sdu);
		if (!err) {
			chan->sdu = NULL;
			...

l2cap_ecred_recv() hands the SDU to the channel's receive callback,
which takes ownership of it on success, and then updates the credits:

	err = chan->ops->recv(chan, skb);
	...
	l2cap_chan_le_send_credits(chan);

l2cap_chan_le_send_credits() calls l2cap_le_rx_credits(), which reads

	size_t sdu_len = chan->sdu ? chan->sdu->len : 0;

so between the callback consuming the skb and the assignment above,
chan->sdu is a dangling pointer that is dereferenced.

For the 6LoWPAN channel the callback frees the skb outright -
chan_recv_cb() -> recv_pkt() ends in consume_skb(skb) and returns
NET_RX_SUCCESS - so the read is a straightforward use-after-free that
KASAN reports:

  BUG: KASAN: slab-use-after-free in l2cap_le_rx_credits
       net/bluetooth/l2cap_core.c:576 [inline]
  BUG: KASAN: slab-use-after-free in l2cap_chan_le_send_credits+0xa8/0x3e0
       net/bluetooth/l2cap_core.c:6811
  Read of size 4 at addr ffff88800e134070 by task kworker/u21:2/11352
  Workqueue: hci0 hci_rx_work
   l2cap_le_rx_credits net/bluetooth/l2cap_core.c:576 [inline]
   l2cap_chan_le_send_credits+0xa8/0x3e0 net/bluetooth/l2cap_core.c:6811
   l2cap_ecred_recv+0x63/0x120 net/bluetooth/l2cap_core.c:6873
   l2cap_ecred_data_rcv net/bluetooth/l2cap_core.c:6976 [inline]
   l2cap_data_channel net/bluetooth/l2cap_core.c:7028 [inline]
   l2cap_recv_frame+0x6c3c/0x9650 net/bluetooth/l2cap_core.c:7162
   l2cap_recv_acldata+0x6fd/0xe60 net/bluetooth/l2cap_core.c:7902
   hci_acldata_packet net/bluetooth/hci_core.c:3865 [inline]
   hci_rx_work+0x3c0/0xbe0 net/bluetooth/hci_core.c:4092
  Freed by task 11352:
   recv_pkt net/bluetooth/6lowpan.c
   chan_recv_cb+0x88/0x150 net/bluetooth/6lowpan.c:367
   l2cap_ecred_recv+0x61/0x160 net/bluetooth/l2cap_core.c:6864
  The buggy address belongs to the object at ffff88800e134000
   which belongs to the cache skbuff_head_cache of size 240
  The buggy address is located 112 bytes inside of
   freed 240-byte region

Offset 112 is sk_buff.len.

Only a multi-frame SDU is affected: the single-frame path already calls
l2cap_ecred_recv() with chan->sdu NULL, so l2cap_le_rx_credits() reads a
zero sdu_len there.

l2cap_reassemble_sdu() completes a segmented SDU the same way and has the
same defect.  On an ERTM or streaming channel l2cap_sock_recv_cb() calls
l2cap_publish_rx_avail(), which reaches l2cap_chan_le_send_credits()
through l2cap_chan_rx_avail(), and that function evaluates

	u16 return_credits = l2cap_le_rx_credits(chan);

in its initializer - before the mode test that makes the rest of it a
no-op for a non-LE channel.  So chan->sdu is dereferenced on that path
too, and the result is discarded.  What makes it a use-after-free rather
than a stale read is a consumer that frees the skb from another thread:
BNEP's session kthread takes it off the socket with a lockless
skb_dequeue() (net/bluetooth/bnep/core.c:530, freed at :533) and never
takes the socket lock, so lock_sock() is no defence.

Fix both sites.

Clear the reassembly state before handing the SDU to the callback, which
makes the fragmented path behave like the single-frame one, and free the
SDU on the spot if the callback refused it - the error path's
kfree_skb(chan->sdu) used to do that, and the callbacks leave the skb to
the caller when they fail.

Clearing it first is also the arithmetically correct input, not merely a
safe one.  l2cap_le_rx_credits() subtracts sdu_len from chan->rx_avail
because a partially reassembled SDU will claim that much receive buffer
once it completes:

	if (chan->rx_avail <= sdu_len)
		return 0;

	return DIV_ROUND_UP(chan->rx_avail - sdu_len, chan->mps);

A completed SDU is no longer waiting for that space.  If the callback
queued it, l2cap_sock_recv_cb() has already called
l2cap_publish_rx_avail(), which recomputes rx_avail from
sk_rcvbuf - sk_rmem_alloc with that skb included in sk_rmem_alloc; if the
callback consumed it, as the 6LoWPAN one does, it occupies nothing at
all.  Either way the reassembly buffer is empty, so zero is the right
sdu_len, and a NULL chan->sdu is how l2cap_le_rx_credits() expresses
that - the same value l2cap_le_flowctl_init() depends on when it seeds
chan->rx_credits on an idle channel.  Carrying the old length into the
calculation instead would subtract the SDU a second time and under-grant
credits on every delivery, and once rx_avail fell to the size of one SDU
the channel would be granted none at all.

Per Documentation/process/generated-content.rst: the use-after-free was
found by an AI-driven fuzzing harness built on syzkaller, developed
jointly by Kapil Vaswani and myself, which drove a virtual HCI
controller and a 6LoWPAN channel under KASAN on x86_64.  The root-cause
analysis, this changelog and the patch were written with the assistance
of a large language model over an extended session, and reviewed by
hand; the before/after testing below the --- was run by us.

Fixes: ce60b9231b66 ("Bluetooth: compute LE flow credits based on recvbuf space")
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_core.c | 53 ++++++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index d1ef60d4a2bc0..a575c28cd38c2 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5989,6 +5989,7 @@ static void append_skb_frag(struct sk_buff *skb, struct sk_buff *new_frag,
 static int l2cap_reassemble_sdu(struct l2cap_chan *chan, struct sk_buff *skb,
 				struct l2cap_ctrl *control)
 {
+	struct sk_buff *sdu;
 	int err = -EINVAL;
 
 	switch (control->sar) {
@@ -6049,15 +6050,25 @@ static int l2cap_reassemble_sdu(struct l2cap_chan *chan, struct sk_buff *skb,
 		if (chan->sdu->len != chan->sdu_len)
 			break;
 
-		err = chan->ops->recv(chan, chan->sdu);
+		/* Reassembly complete.  Hand the SDU over before the
+		 * callback, for the reason given in l2cap_ecred_data_rcv():
+		 * the callback takes ownership and may free it, while
+		 * l2cap_chan_rx_avail() -> l2cap_chan_le_send_credits() reads
+		 * chan->sdu->len on the way out - it does so before the mode
+		 * test that makes the rest of that function a no-op here.
+		 * Return directly, since the state this leaves is what the
+		 * trailing error block would otherwise set again.
+		 */
+		sdu = chan->sdu;
+		chan->sdu = NULL;
+		chan->sdu_last_frag = NULL;
+		chan->sdu_len = 0;
 
-		if (!err) {
-			/* Reassembly complete */
-			chan->sdu = NULL;
-			chan->sdu_last_frag = NULL;
-			chan->sdu_len = 0;
-		}
-		break;
+		err = chan->ops->recv(chan, sdu);
+		if (err)
+			kfree_skb(sdu);
+
+		return err;
 	}
 
 	if (err) {
@@ -7036,12 +7047,26 @@ static int l2cap_ecred_data_rcv(struct l2cap_chan *chan, struct sk_buff *skb)
 	skb = NULL;
 
 	if (chan->sdu->len == chan->sdu_len) {
-		err = l2cap_ecred_recv(chan, chan->sdu);
-		if (!err) {
-			chan->sdu = NULL;
-			chan->sdu_last_frag = NULL;
-			chan->sdu_len = 0;
-		}
+		struct sk_buff *sdu = chan->sdu;
+
+		/* The receive callback takes ownership of a reassembled SDU and
+		 * may free it, while l2cap_ecred_recv() goes on to update the
+		 * credits - which reads chan->sdu->len.  Drop the reassembly
+		 * state before handing the SDU over, and release it here if the
+		 * callback refused it, so that it is still freed exactly once.
+		 * The reassembly state is already clear at that point, so
+		 * return instead of falling into the failed: block, whose
+		 * kfree_skb(chan->sdu) would have nothing left to free.
+		 */
+		chan->sdu = NULL;
+		chan->sdu_last_frag = NULL;
+		chan->sdu_len = 0;
+
+		err = l2cap_ecred_recv(chan, sdu);
+		if (err)
+			kfree_skb(sdu);
+
+		return 0;
 	}
 
 failed:
-- 
2.53.0



