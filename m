Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439872;
	b=JmQVqS2Va93Mem8J3mKrc1sZC3xe6dpygSsNOvJrtMGVrQEvvF0BIOLIGjnNk2Pk/npo
	 twshMBW0v67rS+eqnSVELfb2gpwayMturjNIlXwuibbTKhxgWvrQ0xGEs0NvjFFGQ1ceq
	 0HaSU3P7Ws5ruvGVOTbkJxcScktjefb3aZvS69HEKv4txLLWq/ijfWaOk9PQmeXrIeAbu
	 KATilcTjXVCtlapRnv3lgsoKHtMkcDG91P6DqW6lzMj1+52VwOZCITX5ULM8paOik2blb
	 jBNYT2s28KqUZNqoy3F+y2NEID0VJWPrrEzPn3uMWw/AqeEZvMEWdQBn0pfbJ85jHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s+eheQIzqRIG5JPFzJyi8GPbIxFvrlQLALClIrn6ZgQ=;
	b=AA9M/4TgMid2bSb5OJe0uriEQKl4IKHCWXtudOMkdshfaf3Ps5Wwle/ODnDxYd1QmjQX
	 dzleoq2crEcTdzaKzxQMR2+t2g2jGWW7355ZNX3WgOHPA+CjqhmFhr5DH7RwzYtm/L9dI
	 GNBAd0WOVIdaKHSMBuM8gHJTF9SZGHF7RGDkN0QKrccSsJRfBPv5RrtSwKlcjHRQZcXax
	 6oXaZDCfG6pvTvWZ2AyoxexJwZslKl9tQpTXkIpL+be+1PNXi8Tp+q2wMaHig2G8PATKt
	 UsJO4qJ4p5h9M86xtgnK7z4NdkprEZo3hS5cZyhmmc9p0MXG+L9HaQvHCjoxl/M0WHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J1NuwOq6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14938606A31D;
	Wed, 16 Dec 2026 16:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J1NuwOq6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699BA1F01562;
	Wed, 16 Dec 2026 16:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439871;
	bh=s+eheQIzqRIG5JPFzJyi8GPbIxFvrlQLALClIrn6ZgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J1NuwOq6PzKLW4zSw/c2P2yD3XtPHPspe6pJRSlWg9jdhnNwEzBzJFh6v91nj1UYk
	 duoh5WIaVLzDzywGnVY0XVcRuW5Lpw2L9g/m/0Zy2uvF7U6mo0mvQgpPZH4Wtx095V
	 SkPFICQoImToFaHFUTO/T0pXpW40Qv8DzRfMM8qs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 852/986] selinux: prevent stale AVC insertions after policy changes
Date: Wed, 16 Dec 2026 15:51:51 +0100
Message-ID: <20261216145349.345436433@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Göttsche <cgzones@googlemail.com>

commit de870d5d7396362b521d790cf4c0c70ba4c43d08 upstream.

A cache miss can compute a decision under the old policy and pass the
latest_notif check in avc_insert(), then be delayed until after a policy
change has flushed the AVC and updated latest_notif.  Inserting the old
decision at that point allows subsequent cache hits to keep using the
old permissions, including permissions revoked by the new policy.

Keep security_compute_av() and avc_insert() in one RCU read-side
critical section.  Both selinux_policy_commit() and security_set_bools()
publish the new policy and wait for an RCU grace period before flushing
the AVC.  This ensures that insertions based on the old policy finish
before the flush.  The sequence-number check alone cannot provide that
guarantee, even when it takes the notification lock.

The insertion path uses nonblocking allocations and already runs under
RCU when called from avc_has_extended_perms(), where the new read-side
critical section simply nests within the existing one.

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/avc.c         |    7 +++++++
 security/selinux/ss/services.c |    9 +++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -1001,8 +1001,15 @@ static noinline void avc_compute_av(u32
 				    struct avc_xperms_node *xp_node)
 {
 	INIT_LIST_HEAD(&xp_node->xpd_head);
+	/*
+	 * Compute and insert under one RCU read lock: policy changes wait
+	 * for a grace period before flushing the AVC, so a decision based
+	 * on the old policy cannot be inserted after the flush.
+	 */
+	rcu_read_lock();
 	security_compute_av(ssid, tsid, tclass, avd, &xp_node->xp);
 	avc_insert(ssid, tsid, tclass, avd, xp_node);
+	rcu_read_unlock();
 }
 
 static noinline int avc_denied(u32 ssid, u32 tsid, u16 tclass, u32 requested,
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -2283,7 +2283,10 @@ void selinux_policy_commit(struct selinu
 		selinux_complete_init();
 	}
 
-	/* Free the old policy */
+	/*
+	 * Free the old policy.  The grace period must also precede the AVC
+	 * flush (see avc_compute_av()); do not convert to call_rcu().
+	 */
 	synchronize_rcu();
 	selinux_policy_free(oldpolicy);
 	kfree(load_state->convert_data);
@@ -3032,7 +3035,9 @@ int security_set_bools(u32 len, const in
 	/*
 	 * Free the conditional portions of the old policydb
 	 * that were copied for the new policy, and the oldpolicy
-	 * structure itself but not what it references.
+	 * structure itself but not what it references.  The grace
+	 * period must also precede the AVC flush (see avc_compute_av());
+	 * do not convert to call_rcu().
 	 */
 	synchronize_rcu();
 	selinux_policy_cond_free(oldpolicy);


