Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916631;
	b=jquYs0rLw4JVpo/4ub/f1jrAAq17yO6j+rzeL3ne1R+DW/Ie46Up20Fhzj+NgtD21VjO
	 bfmD2CIhdMA/lcXVVedNqEnq7kQ2SoTMsAH9/qt8K8VlNyCZ+azXr/PLYtiZ+EEr3avD4
	 cw7ff7Dom3rC38dkjYoS8C55lchO3xTXwrdfSlMlOlESC8z8kN5/CCZFl41Fg8gT8aOvV
	 sO7MbchwzFeY16Dc3YRyD3JoGqMgLrKHtXGDFwKaxBul7PrAty5ZtEEGnRFhHoympCxWp
	 wfYZyWLquYGuNJMcp/JniYaLwRwnyJxmxrJj/0NryyDsNKg84LynF+JZTAO2Hb5FM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuWmMN6oHtqyxFiGw7du2PqyD8/OqIlUq/pfDeFxIvk=;
	b=wCJFFk8kvetbnMrJZxSCOWJ/AMkaax8aKPhegLoh3wAc3x+OMYZarQiyGAbT5FVx433O
	 yJdVe4rCbdJ9VqCmN0CY7GVdD/rLfzIsa+si5JztNhZa0mTiJpt9KchTUBvej67bHSinV
	 S0EvhePlJBFSxU9QHxt/VGtek/N7Ujc8hHQrIMZyfMP08EXxE8ycoslTSfMADHHStLASG
	 k3Uhk8rdx/qcNfuYhfOU1bBvHY0m/Xbn4EXJIkTolSzYxv3cVZiXqDitcx5I1xtls+xZ7
	 6TVCcLboFoJkAmHL25CXbcJny3MpCZ/2eh71LB+XjwSInWb8E3/ir73IH6VWKPuIZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T9baVcqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD9A606A33F;
	Thu, 10 Dec 2026 15:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T9baVcqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E422E1F0092B;
	Thu, 10 Dec 2026 15:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916631;
	bh=yuWmMN6oHtqyxFiGw7du2PqyD8/OqIlUq/pfDeFxIvk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T9baVcqNM5u9J51hYyBznrETDLFbAq6mQFl8LdJavmqrPKuIpWXiOKQzkelGEXoEk
	 Z7o91xenOnAxU71UN03jmn1xBLP9eouF//spOYZQj7E1n3fjbPhp3YX5X3HAhTp85u
	 sXB6QP6FQka/QcYkUHo2iyde/SAIKPBMoswyGckc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 445/502] nfsd: clear CALLBACK_RUNNING on failed delegation recall queue
Date: Thu, 10 Dec 2026 14:39:53 +0100
Message-ID: <20261210134034.922594898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jeff Layton <jlayton@kernel.org>

[ Upstream commit b036727d334b1b7cd4c1f1fba3b59ba93a6bbe96 ]

nfsd_break_one_deleg() sets NFSD4_CALLBACK_RUNNING via test_and_set_bit
at entry to serialize recall work, then calls nfsd4_run_cb() to queue
the recall.  When the queue attempt fails the refcount bump is undone,
but the RUNNING bit is left set.  The only site that clears the bit is
nfsd41_destroy_cb() (fs/nfsd/nfs4callback.c), which runs from the
workqueue and is therefore unreachable when nothing was queued.

The bit becomes a permanent latch on dp->dl_recall.cb_flags: every
subsequent break_lease() on the same delegation hits the early-return
guard in nfsd_break_one_deleg() and silently skips the recall, so the
delegation is never broken and the conflicting open or lock stalls.

Fix by clearing NFSD4_CALLBACK_RUNNING on the !queued branch alongside
the refcount_dec.

Fixes: 1054e8ffc5c4 ("nfsd: prevent callback tasks running concurrently")
Cc: stable@vger.kernel.org
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260526-cb_recall_any_callback_running_stuck-v1-2-310011a028f3@kernel.org
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4state.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index d1edd3200daa0..a7e531eca7610 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -5075,8 +5075,10 @@ static void nfsd_break_one_deleg(struct nfs4_delegation *dp)
 	refcount_inc(&dp->dl_stid.sc_count);
 	queued = nfsd4_run_cb(&dp->dl_recall);
 	WARN_ON_ONCE(!queued);
-	if (!queued)
+	if (!queued) {
 		refcount_dec(&dp->dl_stid.sc_count);
+		clear_bit(NFSD4_CALLBACK_RUNNING, &dp->dl_recall.cb_flags);
+	}
 }
 
 /* Called from break_lease() with flc_lock held. */
-- 
2.53.0



