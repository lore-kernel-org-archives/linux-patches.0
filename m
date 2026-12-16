Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444091;
	b=OuJgkYzvxGhdArlt1QMhVetmPenzVHmuESWpj3brKdLGB/w/DtDtmGX5oQInu517TVmu
	 6mWRMyEOuy31NrC3HAzI/AVzoEicu1xlW/gXkFUVVNiNMrVUuBAUQgHnzq57eEMZ9uc9W
	 klmEeA6l+MDI5BYxH0LJrHOzO36Ztpvx7XjWcegtP6A1XnKwyRuZ74AmQstz1L08QeOWh
	 u2YrRGokmx5hYiVvSfFMuXi8TEv/ZzV8jOBqVkWNUmbmfsm/GoJRiLkMPqNkEsb0adRYB
	 VOsp5te7Ri1qsh0/AN+61Jb3J8W1nPe4WLBW1BBdfnsXzk8wk80C/vifn+0nzorcTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j2c8lFungqafNswGe6UgA4qM7o2bdIEEa+WXOUdYStY=;
	b=ZzEyqfD9KAAWPr98ovZ2PeIhud4cN01IARC4hzPvq5cGW7nlRSdh/P0udS0lpiVQbUyH
	 kvqcVC2/1S7xYVb8NbXYT2YoBNwecOwOzyv55XlBx0ALU5NkGG2xSEoUbaFAPI230ZltK
	 oWwZGUmS7cKGLcc9oxl/sJLPCMA8qdiUy6PMZoqu/QpRTxHhF9udseM8OD1BxRaEHwQKV
	 mgfZu2Ay1hRfRZIPZMxE5C1c++Jwxd/tNiRpTKGMEBKgo8sfn/KDSuNx+DMEBhHdkvVyg
	 7gQbJVCqzxtMzjIYdb1V6WCHm6gcYfmWiwMYeXMwt4RhSd7a8j+zn8qUQqcesbTlauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=abaxsqHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC36606A324;
	Wed, 16 Dec 2026 18:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=abaxsqHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCD351F01565;
	Wed, 16 Dec 2026 18:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444091;
	bh=j2c8lFungqafNswGe6UgA4qM7o2bdIEEa+WXOUdYStY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=abaxsqHzwVXIaSubA3gdaGY2YxQ4WZQNb2upE4HxHkZQFPW7nxdAmp/Fn+BNszcAb
	 rarf7EC7QYNhu+sf69rr2PJ8v5H4tR5FigU4D5KzyiyGXbNbAmQbUFALEs9XEw3DWW
	 51bDuAZCHvHOhUpYDZ59lP+whwaZJ8Ck1nfH2uYU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.6 619/631] selinux: prevent stale AVC insertions after policy changes
Date: Wed, 16 Dec 2026 15:53:15 +0100
Message-ID: <20261216145310.739544389@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1004,8 +1004,15 @@ static noinline void avc_compute_av(u32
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
 
 static noinline int avc_denied(u32 ssid, u32 tsid,
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -2222,7 +2222,10 @@ void selinux_policy_commit(struct selinu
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
@@ -3080,7 +3083,9 @@ int security_set_bools(u32 len, int *val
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


