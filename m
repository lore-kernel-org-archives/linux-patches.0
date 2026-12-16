Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436329;
	b=VxYdwyhq+ucyn/qedPHYE7mWR61AOZbKnm0vER3HozNpgQSTod8vbVt7mhZxcSBPZj4D
	 T3iMkTLEUpSle5WlpGlz6eg/LA3kwtsZ+8tawMZ2KGDtbJzdibPcsA1EzDeXCMF6jg7Qz
	 afMOLKaDZMG50UjQB+/DEENIGMtkhU7hRdpAZ1VWU9CRH/4GMO2Jfj4zu6nBVSXjDZfxb
	 xiohKWlgdQi6mmrdvvTslCntjKY07TU3GylxRNNIDt/qTL+T3/dspM0WPQ5hbn+jDWiGs
	 I7GxGyQzOPSv9VPZ00NB55MlLHV6nQ2wJGyu96Jjsid1hZutL10OAduVinuffDMIfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kTQiVyxI2OaU1esbxC7E51rPb35c5GYkMdhBpJaj680=;
	b=VhpNY1zp2fw7/OlPsp8/ko+odG8dYgCFXKv5rJ22lAMgwI2E/E0toPA1xwgtV0sjqDQB
	 m+cWEBH3wfZxfS2quoEJOHOaQi+GayBbpQfJY26Lx2AYGFhSqRyzZdms5UGsCtIFmQ04Y
	 aE7EbkBj+2SgX3nZwl7pWNzFoaIBAjR+tYRTVY17cfvPzwC8ox3ic2KHi+geWyAjHEex7
	 mZGN2XlyULNlgcWes9aplVAu5g4PkRIjA/aktrKG14yQZKcs3NSY1ayHBeoYxvpD19Qtk
	 mLlbE6BCDqz6ygMYdIbp8wnVfiBr6UBXJw9P1RnOvpYHyhvZsgDJX81RV+rPTRNs6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZwXwReXj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42119606A31D;
	Wed, 16 Dec 2026 15:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZwXwReXj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927AF1F00936;
	Wed, 16 Dec 2026 15:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436329;
	bh=kTQiVyxI2OaU1esbxC7E51rPb35c5GYkMdhBpJaj680=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwXwReXja8AMcx+xwizYMnes+cH4Rwlp4MUKzYO/r3E3W59tBCcAD5VYtUV/lj04R
	 QknwezM47NofT1xFxs2kc1QXZyIXAV8aFlPJNTQXIZcrMLEQUnM/NgAvbKYvuH9KyB
	 JgdsSn+pTUaOVQkPXDvKWMF8hw57W4aOI6Ml8PIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 1016/1124] selinux: prevent stale AVC insertions after policy changes
Date: Wed, 16 Dec 2026 15:52:37 +0100
Message-ID: <20261216145408.215886046@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -2286,7 +2286,10 @@ void selinux_policy_commit(struct selinu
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
@@ -3035,7 +3038,9 @@ int security_set_bools(u32 len, const in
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


