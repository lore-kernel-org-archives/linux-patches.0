Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435357;
	b=ZPuy9SKY52H83yUSau8daWyL9545TICe4pRIGznravaCw8uacQh2cEWJ9S2D/ch4m8f9
	 Kk1LMxn1YBr4gaaD5G0hisIUJop5nz93b4XW+3c3CKN+M5wisiysG4q755mok4Z3ttF7F
	 7ilnaObtOjxSje3vczQSPPYXPMjmbO/sirpHf7Cy+nC9bHH5koPfF2LwfLqc0KcUgNGSq
	 A4rvlJSQw+zQGJkbDy6BG+282lLnRqtvrWRVQNsLpJmv9wVFoZdbbMHY0BdwHWXp2Y2NK
	 j71Ax7XvFdgnPXWpu2WbIcYynF44LPVkAh3X0wtdF1mwFKe/d7hTUto5w81SSESWMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBn2w3oVeKySko75PTw9lBmPNsXWkBMzwpdKFz+vaio=;
	b=ax3IhTN3wWXe62O5APUo94NAcdu4M7eHbc9aAFbiTim81snQGKoHlHGoMRIiMvQT84HR
	 IO6auwKECz/lEtbtzNLoLHo5LzHUdTc67a+Qqz6tDk7bp9AilvLlZacx7PTS+OtfYB34W
	 j1WOfPFjzIpGpuD39Um6OjK8wDKdz7942KE2akXmGj4vIjxNrfZdHIR0H8NprEwrFvDWX
	 PRoU82eRDXOXoG+GuP2psqF7pMBfccWZtr9kL72Sk8gWw6450Z4L9HOLAxUpUo8cQXKmR
	 y9Y4Uxrp9SNVGkYkAmf9mapAai67n1aYjBMKfuJ0jzQm4Czm49y4yAkczdoztG6pO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xg3ErOpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCAA606A31D;
	Wed, 16 Dec 2026 15:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xg3ErOpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BACBD1F00936;
	Wed, 16 Dec 2026 15:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435357;
	bh=BBn2w3oVeKySko75PTw9lBmPNsXWkBMzwpdKFz+vaio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xg3ErOpgwS0RZ2H7NiMm8h5vPbSUu8nQF+Q9WXlmL+777lfnD87xD4CFTI10UTGse
	 Cijswrg1ejGoCcjKr5L0fqIRr7ACmc71ZshiqBsKySKrtJ3lhJXNWMJn3YDmWh1A9X
	 9WnXeaA63rnkvl8yBEEeeBbdRBz9jRus0MzmVWuc=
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
Subject: [PATCH 7.3 0672/1124] drm/i915: Reject relocation writes to RO userptr
Date: Wed, 16 Dec 2026 15:46:53 +0100
Message-ID: <20261216145359.539473880@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -511,6 +511,10 @@ eb_validate_vma(struct i915_execbuffer *
 	if (unlikely(entry->flags & eb->invalid_flags))
 		return -EINVAL;
 
+	if (unlikely(i915_gem_object_is_readonly(vma->obj) &&
+		     entry->relocation_count))
+		return -EFAULT;
+
 	if (unlikely(entry->alignment &&
 		     !is_power_of_2_u64(entry->alignment)))
 		return -EINVAL;


