Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389543;
	b=4fl9QLYAdWAKqi35nFzwBqXwvYDFIyYxjDzbCiF12+wwGpKWyMlf6RiUZcGrr2f3nuvT
	 /E2UTbUIcSdpaMt+3hoSzII1j8nYM80K4jdtOP/fS45VxMSR+ebq4FL6LWF23zObnrcfv
	 LX6UpBdVF+otVHIC/eyn+bRrxeLh/yiRYxGuXyYYLpNPMZzEqkF9nCthds49H9jVNOybd
	 Aes+Pxfr65wZvaXYh23EDpA8Cuu0Cl4pah1ileA9RMBGr7QmgwnLLz54+lBaNG+vR6hLw
	 HKCukm5aBEVeICIJeq8gfnEds9yK81mfs5Sf54dnzfzPufyNycmEg8h2N/Ze38j143Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=muf/YXuvIZefLlQ6QmNs0vDyu3spU4UUxoR81c8hh68=;
	b=ds6ThJX/X6su5cdpyDYsefSQdNRj/wDdL1cpu7LvaxIYcNyTM1ZKIYZ1Z5ANihgm0HVL
	 FRJmf1FOdbwXWDLZcbf+zxJ3uaFGt4Mp9d0UuHetn0pqbESBHpqi/7wfk5t25r5MQv7WF
	 Kyw3QGSSjfD9VqiUWrmN7HFaO+To9f+y41nDuHdJcSe4om8JKajcfzBWK6pvFqJryAUWf
	 Vi7ofcS/9SkuEQFCZxcbf+QQVFX+jJLCx3ymObG3aXR9nMy7mTd5STgNgX/COI+lDXi/v
	 CBjJpRT94blqv44vEez8tWvLQTywTzY41Ps1vCAuwzCkU9Ti/zjDh0plBEOp1oFOc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jSZb2tIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9876606A322;
	Fri,  4 Dec 2026 13:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jSZb2tIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C161F000C2;
	Fri,  4 Dec 2026 13:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389543;
	bh=muf/YXuvIZefLlQ6QmNs0vDyu3spU4UUxoR81c8hh68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jSZb2tIbJb7a+jFVdfacHWYT5h6REBzS7GRlLme/7n5acmPVNsS81Xq6ps6sTXeYS
	 Zh2NjiM6fvqhnoN2TERSlffT7OE8vuCYYXNqRbSwRksJyiElLf8siFZN3zoiqiD/d4
	 ELX58aJsPP40bR9dcY6aE6CHZC+43GHQxZMnbmTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dave Airlie <airlied@redhat.com>
Subject: [PATCH 6.1 1034/1059] i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period
Date: Fri,  4 Dec 2026 19:09:25 +0900
Message-ID: <20261204100710.750684898@linuxfoundation.org>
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

From: Dave Airlie <airlied@redhat.com>

commit 4cd3c5bdf16789fc8c8736ed1a1a645b8cecb3b6 upstream.

There is a race in the vma lookup and the vma freeing that can race
object close against object execbuffer vma lookups.

execbuffer2 and close on two threads can be raced, so the radix tree
lookup and tryget in eb_lookup_vma can be raced against a freed vma.

The rcu protection in the eb lookup doesn't help because we don't
use rcu around the free path.

This patch adds rcu protection around the vma destruction path.

We could also probably use SLAB_TYPESAFE_BY_RCU but there may be
other submarined vma races in other code that this might not fix,
so let's just force the rcu on free.

Cc: stable@vger.kernel.org
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/i915_vma.c       |    2 +-
 drivers/gpu/drm/i915/i915_vma_types.h |    3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/i915/i915_vma.c
+++ b/drivers/gpu/drm/i915/i915_vma.c
@@ -62,7 +62,7 @@ static struct i915_vma *i915_vma_alloc(v
 
 static void i915_vma_free(struct i915_vma *vma)
 {
-	return kmem_cache_free(slab_vmas, vma);
+	kfree_rcu(vma, rcu);
 }
 
 #if IS_ENABLED(CONFIG_DRM_I915_ERRLOG_GEM) && IS_ENABLED(CONFIG_DRM_DEBUG_MM)
--- a/drivers/gpu/drm/i915/i915_vma_types.h
+++ b/drivers/gpu/drm/i915/i915_vma_types.h
@@ -298,6 +298,9 @@ struct i915_vma {
 
 	struct list_head closed_link;
 
+	/** rcu head for kfree_rcu */
+	struct rcu_head rcu;
+
 	/** The async vma resource. Protected by the vm_mutex */
 	struct i915_vma_resource *resource;
 };


