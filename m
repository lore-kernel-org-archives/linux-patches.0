Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914163;
	b=WF90usXGzCQomEDgkHb3pUkMTA8Vc3L9FyKON0mqknceRHdpkZCMmOVLCO7HGxVxOmsw
	 6Cjd482Pv4EpAWtcGfkikKYAUZnja/8kV934f+Y0fO9CudWuDthM3R3csp1lFnxYm8ly6
	 tMy80ixgvFhhan2XZUP6Yqf6hZsNoOHLcGH1c07dw8tsye0YZUxTFRDo0XI3H4GQwjXTz
	 5xlYON7pIQaXhxXqC/19MRhW03VSiJ69QA86Fi24ScAVFzRgt5tS99z7GHJy31TYoxCq0
	 hcCBwmVPgT2kpWDNXM6bORAvuMh6x+sdl95LQz6IMi62k3cpbn77SDCa3FG+yi2rQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rI2FNoO213P2U8ts0L5OLqt8RI/aBfQ/Rc2HBN5K44U=;
	b=V4hwyMgstiIAMj3u2VAu41VLddFZ6f3bWO/YICHMyIUw2U3bTGUTIfKD0sWDBfL0tbHN
	 442sSuR4PjDERkfNPVBfJipW7koVrqWK3KM2HpCLY3a01In6SX0UlxuxEMey83b8MoyEN
	 p4wUth/pUL7NF5Rknj/QA9Tuprza9JAGe/uMN6LNPE3jyipCzmbAAZbNvZdiLOZammQFM
	 5jScLTvyMgWR5mb3UdAjNCLpAZ/EbA/hfbO//hz4JQhZpO+Ma6db6NSkhLHN9FYDu6acc
	 7GafHjGymExX8YjxbApxtqYDaSPpW2oe9KyS9L07uV5lYL1pqxTOBbBnvwyRJQ0HL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MGrf6E+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B50606A684;
	Thu, 10 Dec 2026 14:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MGrf6E+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4A31F00A11;
	Thu, 10 Dec 2026 14:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914163;
	bh=rI2FNoO213P2U8ts0L5OLqt8RI/aBfQ/Rc2HBN5K44U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MGrf6E+RNBZqWfaiO9W8BBrxHXdseOWgZ3bBJHPpmxwVyXwOkmer71gS0D/KWwDzq
	 gq0doaR8zAq3sT1dkpKgCq0Dy+7B8Nt94Z3xU12R27uBguDMViTFBJh7FXAP8AT2U0
	 CtmM9ouELsqZDvlHPA6xMainR/lc+X3JrU+HxfOU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.12 169/592] kernfs: recheck of->released after acquiring the active reference
Date: Thu, 10 Dec 2026 14:34:00 +0100
Message-ID: <20261210134036.769662476@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
 
@@ -762,7 +768,7 @@ static void kernfs_release_file(struct k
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
@@ -264,7 +264,7 @@ struct kernfs_open_file {
 
 	size_t			atomic_write_len;
 	bool			mmapped:1;
-	bool			released:1;
+	bool			released;
 	const struct vm_operations_struct *vm_ops;
 };
 


