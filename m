Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910466;
	b=jry+V7FP/I5pShh52UKZTmC/2Ee53+oe7APZTZ4ODW/S7eHUzGH1yDBZWW7H41suJYvL
	 ItyHh89V+MTNaCOAd5+hvf4FAQS8F0WWGXbQaEqPn7p/peTBnhYE98JSnQssccoAnGaYC
	 dZYtcXkIW85EmeZ7H8RxX/04bBIvIrPuiOOgFpDiWhCa4fvQGoh6XmwsgorZU4x1HBxdE
	 G16zyGMnM0xyvl1SOdfVf6fI6GgaVaADwhH9k3pqE4Kf6X6f0mciBXzWgyx6KP2XrEGPQ
	 RQ/JgcYiV+Pw38hAzjD4S8mzUhvTfglBzy8M6qMDlJVoAs8wtbVgp2vnn1idjB3E9RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zmHwCjziD+pUwIdkreawtPDxFSTdt8m4NxwjpIzg6OU=;
	b=GUcsS4we2vGF4/TlBlVTGdLet+p8Zd3erej64TUMtOs0Nzdq3wGUWL6UPi+WEU7y0Y9i
	 BADF6QV8cs/AIYqIOVq5I1Wu5/fHoajYU6S0BfWjS0yfGKoXvt0IvJWh3y7ovBVzzmxAi
	 heVbxWq0jBoh1K7elsgrRem3c9AWbQGPr0b4MiaGfhrMZrNXH3wiwqYQuHOQmONNuv2JZ
	 H36L+1/AZ3kU+0ZfL21IpHYUQ8Q4AMbzZEiREpX6UzON6/Y7YK2lhwFMsyhU54aim2Pec
	 UCQKg3G9WVOr9Eop3noOfM5QjpHHRiLCfk0XcpnC1J26uZv360pRvj/zMjwOsslcYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B5AalNQK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFA5606A325;
	Thu, 10 Dec 2026 13:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B5AalNQK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63891F00A10;
	Thu, 10 Dec 2026 13:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910466;
	bh=zmHwCjziD+pUwIdkreawtPDxFSTdt8m4NxwjpIzg6OU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B5AalNQKbQ9RSMbL7hB/qtm5wRXCsqfvZ284a1aFw0DblwbssuVCwC4hhlORy5iKJ
	 mK77MgQOrQSWc/Xg4koTrCq9ScBIJv9r07Eua0Wy0fungf++E+mEWEU2ASJPpDZw95
	 VVGYGD6SlmRbVNiuMbwlkRPUv9ZURBMgbT3LM+2c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 124/509] kernfs: recheck of->released after acquiring the active reference
Date: Thu, 10 Dec 2026 14:34:31 +0100
Message-ID: <20261210134026.656056452@linuxfoundation.org>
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

From: Fan Wu <fanwu01@zju.edu.cn>

commit 8996b7c8174a28ea4a490833c04b99bb08c3f84f upstream.

kernfs_get_active_of(), added by commit 3c9ba2777d6c ("kernfs: Fix UAF
in polling when open file is released"), tests @of->released before
acquiring the active reference on @of->kn. A hide/drain/show cycle can
run between the two steps: the drain path releases the open file, and
the reactivation lets kernfs_get_active() succeed again, so a file
operation can run on an already released open file. On the cgroup
pressure files, the poll callback dereferences of->priv while forming
&ctx->psi.trigger and can hit either stale, freed memory or NULL.

Re-check @of->released after the successful acquisition and drop the
active reference again if it has been set. No lock is needed:
@of->released is only ever set to true, the drain which sets it
precedes the reactivation under kernfs_rwsem, and the fully-ordered
RMW on @kn->active in kernfs_get_active() then orders the read after
that reactivation.

To allow the lockless reads to use READ_ONCE(), drop the :1 storage
from @released and store it with WRITE_ONCE() to match.

This issue was found by an in-house static analysis tool.

Fixes: 3c9ba2777d6c ("kernfs: Fix UAF in polling when open file is released")
Cc: stable@vger.kernel.org
Suggested-by: Tejun Heo <tj@kernel.org>
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://patch.msgid.link/20260828040348.1809278-1-fanwu01@zju.edu.cn
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/kernfs/file.c       |   10 ++++++++--
 include/linux/kernfs.h |    2 +-
 2 files changed, 9 insertions(+), 3 deletions(-)

--- a/fs/kernfs/file.c
+++ b/fs/kernfs/file.c
@@ -67,12 +67,18 @@ static struct kernfs_open_node *of_on(st
 static struct kernfs_open_file *kernfs_get_active_of(struct kernfs_open_file *of)
 {
 	/* Skip if file was already released */
-	if (unlikely(of->released))
+	if (unlikely(READ_ONCE(of->released)))
 		return NULL;
 
 	if (!kernfs_get_active(of->kn))
 		return NULL;
 
+	/* @of may have been drained in between: recheck. */
+	if (unlikely(READ_ONCE(of->released))) {
+		kernfs_put_active(of->kn);
+		return NULL;
+	}
+
 	return of;
 }
 
@@ -755,7 +761,7 @@ static void kernfs_release_file(struct k
 		 * and being drained.  Don't use kernfs_ops().
 		 */
 		kn->attr.ops->release(of);
-		of->released = true;
+		WRITE_ONCE(of->released, true);
 		of_on(of)->nr_to_release--;
 	}
 }
--- a/include/linux/kernfs.h
+++ b/include/linux/kernfs.h
@@ -273,7 +273,7 @@ struct kernfs_open_file {
 
 	size_t			atomic_write_len;
 	bool			mmapped:1;
-	bool			released:1;
+	bool			released;
 	const struct vm_operations_struct *vm_ops;
 };
 


