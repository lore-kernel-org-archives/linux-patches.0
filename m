Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917986;
	b=23OIUXeXKMzFUG11bUU/mCToau8Nb7gIl62RCFhlf9a92Js9m2BdZ9sAKqK7xwKjmuDd
	 vF4hTQxrOAQY946T63PXsS9gJNTooSFQOjlwDBL/sdqBQTyv3D3+MegklWE9U8w+n9BAr
	 1hQYuM3sDz2aNw9S4Tch+KoruEsMt8oB3BQutgD8K69KOSXKbyOl9e2KGe5AKU+h0EBoK
	 xB/e907T0pj1vd4q0+A2VRXQf4igJSOwwDzeTf0ETN2N3x287hz6C/oSIK5OBlDnwOY9V
	 O6PipjuHNhEh8ddDI4sbujxVJMC25tNuNjVkl76jAzlGQWOYZ/d/wk0XEIhceYR72nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nao4ztZ8VMKugH1aBCsVflq8XnEF6hqo6zUyClSdJ2w=;
	b=27Q1kAKjoGu4XEXR4UL5WkZg8R8of+oakn215JBOS1Y0VzmKlPvlqaUAQhLm22aFvRvx
	 wxzuikOfphV2LFKU8HURzM9R5yVxXB1wajTZ4dCJsPTl5cUBTyP/Q6HeIhN+xvyqrZREB
	 tN6pfdzAnXOuoQ1fx1l9P+iYTxSYXdB20BM0XozFC8WZ3EbNLJjOtiIVpfole61rPnMXF
	 ah8G4lL/lKBEXwnR9o9BxskEO4lirpbWCX3Rpdcau3Z8I6n+cRdswtJllwVSW1SE0+pZW
	 8VeLiNxlilLLH6Sr1Q0jmn63b2+Z+7VtASqNYRebm0oPmX66xJMcc6FasJ198fPMdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zYBDY5iq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37486606A325;
	Thu, 10 Dec 2026 15:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zYBDY5iq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899271F0092B;
	Thu, 10 Dec 2026 15:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917986;
	bh=nao4ztZ8VMKugH1aBCsVflq8XnEF6hqo6zUyClSdJ2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zYBDY5iq6mCFsfOYl4tyF3hP3Hkv7UuB0ePxd/A7vIBXqfj1+3FXIMTqGGgkrY7WV
	 ECOJXVxabHuxEiOJXJRMneAr4lACs42MX5HdUk2Gwoe2vSpFjbE23s6fqByG7Tr8o8
	 8uTZRuotXQoFnqDNWuDmg6gwHYhEogdzI/NgvpuE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 397/443] nfsd: clear CALLBACK_RUNNING on failed delegation recall queue
Date: Thu, 10 Dec 2026 14:40:00 +0100
Message-ID: <20261210134030.627048620@linuxfoundation.org>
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
index ef38ef7156957..9310b01053ea4 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -5083,8 +5083,10 @@ static void nfsd_break_one_deleg(struct nfs4_delegation *dp)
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



