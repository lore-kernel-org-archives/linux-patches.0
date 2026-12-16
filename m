Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439076;
	b=r2YFQyTuKFxF+0zHbcTsGnkghkApadHa52UUXqvxsjKzLSNf7x1CyMnGNhSM7v05+lzF
	 5wTX7TPlxFFu3RyYDqTCmuFJxHv1SFq2Pl+yx8vQ6WM1RFx12G/k5dut4Rgzf6EGUxK2E
	 JvZC/ToyjEuqTdivxOJ8F4nfLnGTlL0Vpyk3zYFe6hbofiLm8BNmrIGTC706pTBOPJPjX
	 zsDTaaCl0XLfBId+z2Fw3lO9SVP7Ed+2cCCvJcx4XVHgcSuiBLAb+ufwlzYPgKwg8BRSc
	 eSgfcr5azifXxTlHFXRJob0K1mTpWgSQu7s48108yH7MtR1jK7N6gN8G+RQ67MRN4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRnayiOYvG3xS0nz7/JrjpBL/PuXj/KXjoKKZzcM2fE=;
	b=YnmBZHhxE/ko2YfYjnqXZGH2dJapPKct/bGfvStdAZsiWbVJtytBrCOXz16GPqKFV8DB
	 42uBYpIrT+7CyDKLks70isyiz8rn4sXJm+8q9yH12Byh8DDl2V1oJXI60X4xj6WubkFcT
	 PCh1KShSbYUZztnPVA0qBhYL4eUZ3cv3L3sICJOmVO11NtJBUQHbya4ShKlI8SVbTr72U
	 4Q13y+rkXfm2eS100DGIfIuYX8Ocypj8IuAptIMpPXJkSHb2qO97VJeHWMjZwr9x8O+5U
	 /zUWddJgdPzayXId7UUAZYU+0T9+Df6KdaqSXYdQ/Yh/maopzz1okmoc31+Wl3MwRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FRtM9Ks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9575F606A320;
	Wed, 16 Dec 2026 16:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FRtM9Ks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43C81F01573;
	Wed, 16 Dec 2026 16:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439076;
	bh=XRnayiOYvG3xS0nz7/JrjpBL/PuXj/KXjoKKZzcM2fE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1FRtM9KsahG7g4L/3AjJ66QMm99eTgJCDNzFN8WGI6hUxr/LScJ7GBxfgg+QkFOvP
	 cTawaWIQ77H6WNNlGDe9XcD1pWWjmdp18emawZFUY7x40bVDrg5yqmPwn5O4N07lXX
	 F7IE/rzhA3wx2Me3vkIuufs0ZO+zDpCpQvPU9/Nc=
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
Subject: [PATCH 6.18 570/986] drm/i915: Reject relocation writes to RO userptr
Date: Wed, 16 Dec 2026 15:47:09 +0100
Message-ID: <20261216145342.575803558@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


