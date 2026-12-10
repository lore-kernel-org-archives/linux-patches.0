Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917097;
	b=pHsQLGiYjrpXK7UvNO8OFbIE4Uir5y5vxZQXemb77qfm6qUb73pCSCF2Z9yLkrKdAAbE
	 1G6BeAs2YBnplvUuvQovJrnMFpqEYLpSbuDJJjNoHfPXjel+tJu8hSqGZnp50BcjYt4uG
	 MBRY8gsNhclPKfMh/J5D9YSRgtchFe6Orb+jhZnqlKOKcsn4taN6GD4hDcJt7O3HNVoyA
	 jqB+7d6FagP+Z/Ux03JNFgJyug88s2AffBAw7YblKMkYMQ0GHtdSfv6W8UEXmqoZTVFNJ
	 VP6JuOr8w7pKFTkc5Pq+3QrbsGJsBjIu3IN1pjXSNmpKlSlFEVxUbXljEK2jBklnZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+3B0zRGG3HjOx0uKCDvDR4BxdA7qgA2uPCtPcrtZEkk=;
	b=FhUgPGPDJc6UT4u5lumsyIcq5YF97ib9bZV+pHyiCtbLg6LF7RsNash3JIh++sOv1ZBa
	 lUou8JGFHsKFtkt8TAZNSiBwK8OJBH3rCqKkCRjzTvpbQB9KDwWQJScL4EEBzhuomUpie
	 tuNlPJp8E5TWPCkI3fWd/EOdzlbDYMgqJNjbNJpsYPixPuBTeOWDLFeilF/QSPj9VeDE8
	 yt37vgT4xiBbRHmEM8X2EkYqwpljmEBAGNvmZ1l0IMn/i9L/jCGBjJUZORiqDjnOR46RC
	 lieIPWAyqC4nd/ngl5JC6MsbSxI4c4bSvucUMXcBq04Gzic8wFa6rZNknem0+GEqJUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sn7trous;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AE5606A32F;
	Thu, 10 Dec 2026 15:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sn7trous
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C0E1F00A04;
	Thu, 10 Dec 2026 15:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917097;
	bh=+3B0zRGG3HjOx0uKCDvDR4BxdA7qgA2uPCtPcrtZEkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sn7trousre4LUTUEkM1RzFB3dbuzzMCk22CNOIKM81F9EBsXPthBIjwHdfJT0j7XB
	 2iOrZwDXPPi3aZYy4c9u9z0bkA3iu8G19bqr/vrUfQdMmkOqc3HjJbXa/Yu5K2Hdig
	 QoVbZ+xEb1JMf+xmmLq5hfI17lnKMgj5JTWPGifA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.1 110/443] kernfs: recheck of->released after acquiring the active reference
Date: Thu, 10 Dec 2026 14:35:13 +0100
Message-ID: <20261210134022.954637230@linuxfoundation.org>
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
@@ -74,12 +74,18 @@ static struct kernfs_open_node *of_on(st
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
 
@@ -804,7 +810,7 @@ static void kernfs_release_file(struct k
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
@@ -262,7 +262,7 @@ struct kernfs_open_file {
 
 	size_t			atomic_write_len;
 	bool			mmapped:1;
-	bool			released:1;
+	bool			released;
 	const struct vm_operations_struct *vm_ops;
 };
 


