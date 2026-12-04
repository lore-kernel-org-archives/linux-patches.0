Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388160;
	b=1aOo7IuT6mYS4xk8EZqG24yL1slHcir+Fckd8w80RGROM0gpOw/C4P/9ze8eqU8XyLiL
	 hOgdauOJhhp8z+NJRMeyKvoDJg/f0Lwo1UYcAfE+Xx1Vxp0yA5Vs6+B77TWg4sEcYxbQd
	 3i/AB04ytisPTIF5JHU6vpN84W1ydLRube92/bNzjnGSvq/fxY7c+MvqyNTGtjMkqIfGy
	 aux/65VEQxRT3MJDfpKChKBrxEAtVW2vvfhzE1GhXy6M8PWLlZQsJEyW8yRRzNlR1kk+2
	 7fzL6ZL23p1DaR1K67mbHVEZB/xe0xmLQA24KTa68iRHTLCX6tijWhxgobcFTNqMBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KMHYRwe3d0bOzJR1QGQuw8cupLwwy43W8EFy5C3yxDo=;
	b=MrHeQkYrYSATn1umjlB2rcCLHhNfZf0ydxFEHg4sikW371GtkvbpHHcmRkz0nfdOGUaG
	 EVPRDh/sqqqBF5Jnq2pVXWSGiC+WgznPxQsbOp6nmTASim+4XaQBw1i+wdg3KgugRtyNz
	 VML8AqYm0ubY9aX94JevUM55uj4c0otiDVMwiEjQSfn3+cPFNAvcB9laqQ2Bbdomy9GA+
	 kgyHVf30KujdNFrYjOEZWEqBz9yTwNqc1wl70c2JrDwON3xAqbkIL3YwIbGTlZnbY2LnW
	 Wt7Xysn2xdLLTFZeNH6dNe0UkQaVP1086/V772OtUhmbi8scKUiWS/HQXTJ4qQjipcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=okUjCnZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFCA606A322;
	Fri,  4 Dec 2026 12:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=okUjCnZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4971F000C2;
	Fri,  4 Dec 2026 12:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388160;
	bh=KMHYRwe3d0bOzJR1QGQuw8cupLwwy43W8EFy5C3yxDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=okUjCnZ04sMzdpEC3FTTF9AD7fMrYNrsdIF0YbA+C734I7GRhANcyrIGSHtb6Znbu
	 ELaLrGMkp/u+3Czm4/hq9NZZ+fy7u+zgGkJo95HbhReweF270tIWixpRkLXJgf+F0r
	 03hgIVQjXD33IQSq8WfYTObIT/Nt05yHnV7AOPgY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tim Menninger <tmenninger@everpuredata.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>
Subject: [PATCH 6.1 0508/1059] NFSv4: Prevent indefinite waits for out-of-order OPEN stateids
Date: Fri,  4 Dec 2026 19:00:39 +0900
Message-ID: <20261204100657.410416185@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Tim Menninger <tmenninger@everpuredata.com>

commit 151d95a1e696979a7d54b23c96338754be2fcc1f upstream.

When processing an out-of-order OPEN stateid on an NFSv4.1 or later
mount, nfs_set_open_stateid_locked() waits for stateid updates to be
processed in order. A five-second timeout is intended to prevent
indefinite waits when preceding updates never arrive.

However, each iteration calls schedule_timeout() with a fresh
five-second timeout. An update to the shared open state can wake the
caller without satisfying its ordering check. The remaining timeout
is then discarded, and the next iteration starts another full wait.

Under sustained concurrent OPEN/CLOSE activity on the same open state,
repeated wakeups can prevent the timeout from ever expiring. Some
tasks can remain stuck in update_open_stateid() while others continue
making progress.

Compute a single deadline on entry and pass only the remaining time
to schedule_timeout(). Once the deadline expires, take the existing
timeout path rather than starting another wait. This prevents
wakeups from extending the wait indefinitely.

Observed on Linux 6.8.0 and reproduced on 7.3.0 with 96 concurrent
O_RDWR|O_TRUNC open/close loops on one NFSv4.1/TCP file (nconnect=16).
Ten workers made no progress for over 300 seconds while others ran.
With the fix, all workers resumed after transient stalls.

Fixes: c9399f21c215 ("NFSv4: Fix OPEN / CLOSE race")
Cc: stable@vger.kernel.org
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/nfs/nfs4proc.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -1695,6 +1695,8 @@ static void nfs_set_open_stateid_locked(
 {
 	DEFINE_WAIT(wait);
 	int status = 0;
+	unsigned long deadline = jiffies + 5 * HZ;
+	signed long remaining;
 	for (;;) {
 
 		if (nfs_stateid_is_sequential(state, stateid))
@@ -1729,7 +1731,8 @@ static void nfs_set_open_stateid_locked(
 
 		if (!fatal_signal_pending(current) &&
 		    !nfs_current_task_exiting()) {
-			if (schedule_timeout(5*HZ) == 0)
+			remaining = (long)(deadline - jiffies);
+			if (remaining <= 0 || schedule_timeout(remaining) == 0)
 				status = -EAGAIN;
 			else
 				status = 0;


