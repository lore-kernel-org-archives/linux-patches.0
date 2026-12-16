Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443590;
	b=cdwxAILQUGyQqLnti7PT9N/GxRAbroK6y9Zywwuq+5LuhXYFrsp24rqCFNyUAt34y5dU
	 zIujIOJq6Nah5QQru3snphz2EvrH3tyX6Yj0cBuBvOPH9QMFVpRM47fKRWe2VYrUoAfm4
	 9sOphysgiw+3fp1W9BYwoqnzR5e7+6iylL5vppDuKGzPTxf4XqPzWJcPMIlywxLPS/j2m
	 ccKXm/Jc51sigiQY81fOVR/TdnzaYKZt13cYjTtbrJHtwy+kkUb2GtIUNIaNyR5UKxKv5
	 8GIOcX2u6daQ+SdlzXpZKIjwScwKV9KfCac+hZaIVV/KP2QWH1L2FE5Df2lguaJuwFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rph3H+ImbMys8wkLPxO76Hq5JSaothWpSPjgPd9DxKE=;
	b=YWrJB6++S01hv4+85siYfSNjDmBwVL4yI+TZcE+pdYEVfa9p29exT/QMKMH09vwYho4G
	 dzgpgL6Wa6tO9QRdvqKhIsvaNjsL1uHoU36wjBEmjda16x5UNlgpB98LVjYbyCG+zCZ5n
	 F2U0+vvzGZLRMv/qQBqiVlnMsy6mcjoF2hS5o28EiKKwTN7b2UAJzW5zAJGdFv8IQ8U33
	 mI1uKpC/GTY9JXlpegZnpC+z1v40L86chZezUevTs+ZHcfx9N54ocG8os8aLR8seN5r8R
	 oF722DsY39qA5mXlIK29zDH2kei88bsY9iZSoin2tJbwIddDCj+giWO1iGLqn6yCxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oEgp7T9B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F36606A32C;
	Wed, 16 Dec 2026 17:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oEgp7T9B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC6D1F00936;
	Wed, 16 Dec 2026 17:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443590;
	bh=rph3H+ImbMys8wkLPxO76Hq5JSaothWpSPjgPd9DxKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oEgp7T9BjPwlWo8Mvz4Hy6f9w1tbUe0ycVOc5AEytNZzu9gjEKjDvuDlXSIYbdhYW
	 qdiDPaXcW2oQHpux0/pL1vX14IZJ9zLr8cXalKwTS9eEPVJGQFUy727VzxXFxA/ytQ
	 JEZQoPMVLZqLXcw6QW9vL8i0KPJftSjC7UKbSYsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Matthew Auld <matthew.william.auld@gmail.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 6.6 439/631] drm/i915: Reject relocation writes to RO userptr
Date: Wed, 16 Dec 2026 15:50:15 +0100
Message-ID: <20261216145305.660903451@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>

commit 236c9d89ca546c554ba19ee5b2caa66ec236b0b1 upstream.

Read-only userptr BOs shouldn't be allowed to have relocation
addresses written back to them. Enforce that.

The relocation slow path where this could have happened has been
in place, reverted and then re-introduced. GPU relocations path
protected against this via ppGTT flags was also reverted at point.

There's no legimate use-case for this, so instead of trying to track
which kernel versions were impacted and which not, just outright
reject with EFAULT on all kernels with RO userptr support.

Reported-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
Fixes: 0b100760e3e8 ("drm/i915/userptr: Enable read-only support on gen8+")
Cc: <stable@vger.kernel.org> # v4.19+
Cc: Matthew Auld <matthew.william.auld@gmail.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Tvrtko Ursulin <tursulin@ursulin.net>
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Tested-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
Link: https://patch.msgid.link/20261126094444.52858-1-joonas.lahtinen@linux.intel.com
(cherry picked from commit 52d8717d2afd46db583674b1743797f9ddfc5e95)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
@@ -510,6 +510,10 @@ eb_validate_vma(struct i915_execbuffer *
 	if (unlikely(entry->flags & eb->invalid_flags))
 		return -EINVAL;
 
+	if (unlikely(i915_gem_object_is_readonly(vma->obj) &&
+		     entry->relocation_count))
+		return -EFAULT;
+
 	if (unlikely(entry->alignment &&
 		     !is_power_of_2_u64(entry->alignment)))
 		return -EINVAL;


