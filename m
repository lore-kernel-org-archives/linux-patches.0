Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917952;
	b=D7uFLk6yPt8cxwB3GjtFKK9LpkEIdMbuXa+yKZgO+FtGuayGUeKDLv+2cbYkRSk+whuW
	 DCL9Rs/9YIQ6lrUruMizJySc00fKx633E/duHJUpeLoh3T7xW1UJmpYC8A4XJECfZDqBu
	 7cWegdt3vtx/upvtGyzwS8RV/Qwq+MFa98+8sM7/1HHqKPjRwX3yEmXjoOh7MJsNFyofJ
	 7ya8VVpiajUHsdl2m4FeFD6ulxAs7FXwjnE0XemxYdw1Nb55Vb1EGyBZyzyjeJtFFV3cy
	 67lhM2+gHCH8mUG/P2OOBQVoYWI8+MyD5SPZXNA7DDsHG069Y0i1qwGWZt2fEqhYjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zii0r79wNECbeprnF7O+X3bODDGUYpuOMl/kCsDifNY=;
	b=hfEHLd4MdUSMhFuHRvDKHj3uck5ksCJETOJQ6y7jBTgNG7QugMn+tw7A89W7P9iOZzPa
	 Do2EMRvM7UoJP7j8n9P3EkAo2MLQYtd2Js7nmCNvvP7uV//WLt2D76GDm5wluPKIos1Az
	 XRU7esqMh79yCDcBjt0BjBEAT8YbUayJl0Zga8ozU7KT8XIzRO/RV46YUEG3pKhifC6fY
	 Tun4+FrjElTGHqFTY29b+VyNKbZ7mPVV7DLoDry1/yR04mmNMDuanPFSPhwqGhv+pkteH
	 VrNxm9SWi03ym13M1fobI94K5i9djSFHxGl9aHMar1mqKxVLWc5LfpSax/xK4Q5x4MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDsUSWAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B5D606A31D;
	Thu, 10 Dec 2026 15:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDsUSWAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159DB1F0092B;
	Thu, 10 Dec 2026 15:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917952;
	bh=Zii0r79wNECbeprnF7O+X3bODDGUYpuOMl/kCsDifNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDsUSWAML/2z5cS+8R3WL7ewZcpX9S8+ZvgE7o0MNEP8IkDe6byrmJpf+hCvxIbVB
	 UIEZeYFRlc6HnikjkIIYgpLldOju4BMLc03HqlU1txDtopOPqXTDKKQjqZt8z17LD+
	 ZCGAtAFon/qkFG8kI0DlQrxgRZVZmKyM7pqtWEUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiran Qiu <eritque-arcus@ikuyo.dev>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.1 413/443] netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack
Date: Thu, 10 Dec 2026 14:40:16 +0100
Message-ID: <20261210134031.046261720@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Yiran Qiu <eritque-arcus@ikuyo.dev>

commit 09ef4f3696ff1ef50ff5fcf521ac33a7d4317246 upstream.

ct_seq_show() takes a reference on a conntrack it found by a lockless
walk of the hash table, but never checks that the conntrack is
confirmed.  nf_conntrack is SLAB_TYPESAFE_BY_RCU, so between
ct_get_next() and refcount_inc_not_zero() the entry can be freed and
its slot reused by init_conntrack() for a new, unconfirmed conntrack.
The increment then succeeds and the dump prints a conntrack that is not
in any table.  nf_ct_key_equal(), gc_worker_skip_ct() and early_drop()
reject unconfirmed entries for this reason.

Since commit 2ad9d7747c10 ("netfilter: conntrack: free extension area
immediately") this is also a use-after-free.  An unconfirmed conntrack
can still grow its extension area, for example when an nft ct helper
object attaches a helper, and nf_ct_ext_add() then frees the old
ct->ext through krealloc().  seq_print_acct() and ct_show_delta_time()
read ct->ext without a lock, so the dump can read the freed buffer and
print what it finds there as counters or a time delta.

Skip entries that are not confirmed.

Found with afb-afl, an LLM-driven kernel audit/repro pipeline; the fix
and this changelog were also drafted with LLM assistance.  Reproduced
on a KASAN build of mainline (v7.4-rc3+) that carried timing counters
in ct_seq_show() (two ktime_get() per entry) but no added delay: an
unprivileged user in its own user and network namespace churns UDP
flows through an nft ct helper object while reading
/proc/net/nf_conntrack, and KASAN reported a slab-use-after-free in
ct_seq_show() after 9 and 41 minutes in two runs.  The same build with
this patch ran the reproducer for 60 minutes with no report.  With only
this patch applied to a KASAN build, the conntrack_resize.sh selftest,
which compares /proc/net/nf_conntrack with ctnetlink dumps, passed in
three runs.

Fixes: ea781f197d6a ("netfilter: nf_conntrack: use SLAB_DESTROY_BY_RCU and get rid of call_rcu()")
Cc: stable@vger.kernel.org
Signed-off-by: Yiran Qiu <eritque-arcus@ikuyo.dev>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/nf_conntrack_standalone.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/netfilter/nf_conntrack_standalone.c
+++ b/net/netfilter/nf_conntrack_standalone.c
@@ -309,6 +309,9 @@ static int ct_seq_show(struct seq_file *
 	/* load ->status after refcount increase */
 	smp_acquire__after_ctrl_dep();
 
+	if (!nf_ct_is_confirmed(ct))
+		goto release;
+
 	if (nf_ct_should_gc(ct)) {
 		nf_ct_kill(ct);
 		goto release;


