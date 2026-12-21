Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868589;
	b=nEA1pXzlCBTc5ZYaz2pIIkRqxb5MhiZoRLpC2/eDuGqMlpls7MXaKfc6vPp8icTD2vbE
	 Kq52U/OOnhivSEP+6nSD/RQvDV/82Vh7I7rFX+fU5rCfO0gIAX+yt/VBs0uFEKNnpx1al
	 jFWXeUpFAR4oGdoEpteW57RgxuauWjYh6H9CPJ2mR6MYhahwEjsbVdxUrKs35ZuzIGtGJ
	 3IejxLMiCG+0wbrQF8vm1BpMQ8crjyJAp13CmhJnasLSwQ+tPPW1cexdU23cFM1hE51yg
	 UrSvHmfg6m0H4LIGcUCF+mesY3zAP5Hqhi4YIwqdQ+T7bXU/XPt/aMZS34QemezU/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QnYt4c7lF1Oc0/uLfdmJ/80L4Bjo2/icHXHCtXAuck8=;
	b=alUb1cMiUcp8DQbsZvQEMZT1Ukj4xB6x+F3Z45l9F6v4wy8T898e6sj87KUKbfejRm5T
	 GoAab1esIYv+2LqPJaLlJKs65Eqm77NYypKYBu78rvmycxm8GA8KKh2c7Mne1jgSBSKkT
	 uVfTIwmy8HKwEP3jEZ+qYoqAPhcvDXNivja9BjC2aKzx5bkFSrcrFK3jrgYsud9DQvISm
	 qpY0Vm7H7TG4jsmbjq1vWWkZIFXNSA8D+k+CGpHqyzT3JGdymsNVkiyR4JKuliKhpgC0v
	 4wywnXWfSUCtyZxmuBRPl94a0Q+eZCZnQthydivIzVIreXAoIeKc2JuMSTtSoR2Vj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=thPg3xq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080D7606A31A;
	Mon, 21 Dec 2026 15:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=thPg3xq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A19A1F000D9;
	Mon, 21 Dec 2026 15:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868588;
	bh=QnYt4c7lF1Oc0/uLfdmJ/80L4Bjo2/icHXHCtXAuck8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=thPg3xq3RySGuCkucM6heG55kCN5Etq3qiPzMu/pow2BWbkZ3Srvalo0tDlP/ti7x
	 Wkkc45Mq/wx+MsIBNwd2uAyFbEEKlm6zniPULA0DRIgOovUcV4IJvgAwqiNAUxc3Uy
	 5vgRwnhDxSME2W5YXbsyjgD2yzc0jTX3ccgQaMQM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C3=96zg=C3=BCn=20K=C3=BCltekin?= <ozgunkultekin@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 056/359] ipmr: Fix use-after-free when resolving queued packets
Date: Mon, 21 Dec 2026 16:49:16 +0100
Message-ID: <20261221155107.313184027@linuxfoundation.org>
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

From: Ido Schimmel <idosch@nvidia.com>

commit 091fd658d7b2db6de0536e994f9ad76f1dc40731 upstream.

UDP early demux attaches the socket's cached dst to the skb without
taking a reference. Such a dst is only valid in the current RCU
read-side critical section.

When a multicast packet does not match an MFC entry, ip_mr_input()
queues it (or a clone of it) on the unresolved queue of the (S, G) until
user space installs a matching entry or the unresolved entry expires. If
the socket is closed in the meantime, the dst is freed and when the
entry is later resolved the queued packets are forwarded with a dangling
dst, resulting in a use-after-free [1].

Unlike in ip6mr, the dst cannot simply be dropped before queueing the
packet as ip_mr_forward() uses it to identify looped back packets.

Fix by taking a reference on the dst before queueing the packet and drop
the packet if this fails. Do it before taking the unresolved queue lock
since it is a global lock and we want to avoid doing unnecessary work
while holding it. This also avoids creating an unresolved entry and
notifying user space about a packet that is going to be dropped.

[1]
BUG: KASAN: slab-use-after-free in skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
Write of size 4 at addr ffff88800b852080 by task d5-ipmr-noref/328

Call Trace:
<TASK>
[...]
skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
__sock_queue_rcv_skb (net/core/sock.c:512)
sock_queue_rcv_skb_reason (net/core/sock.c:535 net/core/sock.c:526)
ipmr_cache_report (include/net/sock.h:2553 net/ipv4/ipmr.c:1154)
ipmr_prepare_xmit (net/ipv4/ipmr.c:1949)
ipmr_queue_fwd_xmit.isra.0 (net/ipv4/ipmr.c:2016)
ip_mr_forward (net/ipv4/ipmr.c:2182)
ipmr_cache_resolve (net/ipv4/ipmr.c:1063)
ipmr_mfc_add (net/ipv4/ipmr.c:1341)
ip_mroute_setsockopt (net/ipv4/ipmr.c:1550)
[...]

Freed by task 0:
[...]
kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
dst_destroy (net/core/dst.c:122)
rcu_do_batch (kernel/rcu/tree.c:2650)
rcu_core (kernel/rcu/tree.c:2919)
handle_softirqs (kernel/softirq.c:669)
[...]

Fixes: d24406c85d12 ("udp: call dst_hold_safe() in udp_sk_rx_set_dst()")
Cc: stable@vger.kernel.org
Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20261208070600.821420-1-idosch@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/ipmr.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1167,6 +1167,11 @@ static int ipmr_cache_unresolved(struct
 	bool found = false;
 	int err;
 
+	if (!skb_dst_force(skb)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	spin_lock_bh(&mfc_unres_lock);
 
 	if (!check_net(net)) {


