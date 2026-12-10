Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911339;
	b=wAgP0+ExLJ5jyZ56EZKyMSJVUlW23wrE0pBgYXWOqCuOV/Unueg4NokLlgotkHpQwmVN
	 5uiIbpB6iP69NfiLg9qZXUqNaxjV2bM4xEQf/Qa5MMC4aDH33vzxmpbgW2Z0eX0L2mNK3
	 THJNt69uOBXg3sV+6+Qhm5XUVaVp9umc1xKFcfTc9q9nhSnPybe7ewjtsjMufcs/QhmmQ
	 Njtg52GwiiVgRqkHN9M3iTYH8FpCXjiRmp11CgzTM6HMli71Y+yJHeMzKRbftKaucrIsU
	 oXi3PuzIjHTT6u+JJt4HYtMf3cif7Yz+yWYUtpCiM1J8hRN5/dWZccAeg6jyF0labmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d2B687PngbHBkxh8f2e5O5/VceH1M7xkbkT4bDvoMPQ=;
	b=asBzWgZnDbtXCD1G9guVQp7dy2JYos/B2t8YWLnPq0CSQGuhLz/bLF470ZOrqM6zWxPq
	 sck+5mLbK29bUBFNOQuQOBgR0KkqhikDPEo3aG0v+w6C3GVaDWQ8FNUaF6ujWPmfasnu1
	 G2xJ5GqMNHBoBdGRwuENmX5XDGSXPJcAyUeJdQAQuD5p83RuB+QhbuaHu1YqlbEtHlaH5
	 YupYZoi8c4XcM0iAEFsXVTD7zWjGpQ9dxIoQ4KyiX6B3Z2uenJb1dRLECdkMfcTjNTQmi
	 usZGSmmDqf98pvkpUAAwmJtfTcZz9lmru71/HrwJbo4B+N4E0149tJSBKdCnvNRYWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j5mQxI2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AE2606A31A;
	Thu, 10 Dec 2026 14:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j5mQxI2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165F71F00936;
	Thu, 10 Dec 2026 14:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911339;
	bh=d2B687PngbHBkxh8f2e5O5/VceH1M7xkbkT4bDvoMPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5mQxI2qz9KJdSpI5HdFL7sdUBUlNPw1XKLTnMy3ZsMSL6NTN0SImxXIRkT4PaGbk
	 LZ6qVRqJa4XrpfO6tAk+gYSGenjvnKqSfssSXhXDU/HhX0k1lhXDQ+o8ILD3gsv521
	 syg4bmfpgwJjlHLNZrnIapf6IbQrJ2SkzMVvJmVw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiran Qiu <eritque-arcus@ikuyo.dev>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 7.3 431/509] netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack
Date: Thu, 10 Dec 2026 14:39:38 +0100
Message-ID: <20261210134034.791033743@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -314,6 +314,9 @@ static int ct_seq_show(struct seq_file *
 	/* load ->status after refcount increase */
 	smp_acquire__after_ctrl_dep();
 
+	if (!nf_ct_is_confirmed(ct))
+		goto release;
+
 	if (nf_ct_should_gc(ct)) {
 		struct ct_iter_state *st = s->private;
 


