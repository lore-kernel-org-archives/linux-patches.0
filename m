Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445236;
	b=ehVJ52qxVN9QMOVE/k8/wWriqAtTCNCFGOhYiFie7H8GOoroC+QuB8yXX83Bl3dZswrn
	 2PmBb8riN4t1/3YloXheKrVZ2JSRBlS4kA3lJThG9H4M2vdJIPqkNlrm8XyMbk9Oir7cO
	 Taumc28zzBNmadwIy6jIIauT4v7w7ACKY7NVc6QY9R4koq9lyL93vr20f7MS17hZhQdRL
	 NEQ/PTvrkaaLYbz+KPrFji0MknjQbbl4zcTCLZovJlbZhRQMC8xulKnuBWO+LJIHh+C+9
	 n0FxkqjgdVuN35zXOyzSxoxiIdWx9A9/iV3fdJ9aP5cPnDHXecTJwDRDkacQFNYjNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a92HQyu3e3pNV4rDuwfA+fiO+yFCzKX+8WzLNe3GIrs=;
	b=nF9e1P5OOxaitvTDG2zb4K5d817IwsVAsvbqOJugxvOSAOL2d/+Z5crz5TBrDHK/n0hY
	 HTY11cdCz2YZjMKDY8orHzSxtxM3ck24ovNGTJd1HW7nnfpxI1FX/EV7/uxJ2MprKbeJz
	 knnqGrkTUDBPrlB0DdG8n+CgNmjtk3nDORUPt3tUYy9cf2xECxhyc2uh4MGQgu/lASsDh
	 FXbjtN7U9MdX1nuRI37Pq/NIAMAU/GcB6Ttc1ViRYhLVgNRsxnqEieLDjuggC1gGCtLpj
	 fVSlzFQ8MvkJaB7NtdjONVxzKJ5t8VtVxq5cQR3UKNP+aDUZOLUXzrjBSOayP9/8nsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eiy2zXvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3201C606A31D;
	Wed, 16 Dec 2026 18:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eiy2zXvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B2511F00936;
	Wed, 16 Dec 2026 18:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445236;
	bh=a92HQyu3e3pNV4rDuwfA+fiO+yFCzKX+8WzLNe3GIrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eiy2zXvcuf352fpp09ykX8I2Ya/xn2+CfRLEXAVc4a8ytYdP5zqvaqUbDRoIwobX5
	 TeGTf8qFhJOoFvg4+NIllBasEi4Bf2yLrw4TSd4skUHCT0SDGrJo6wOhWX4ZQJR0K1
	 BBs1rStnjrEwn6fXIq7fnQJflfE6k+RBO8wnlB6Q=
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
Subject: [PATCH 6.1 388/540] drm/i915: Reject relocation writes to RO userptr
Date: Wed, 16 Dec 2026 15:50:45 +0100
Message-ID: <20261216145257.018401382@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -506,6 +506,10 @@ eb_validate_vma(struct i915_execbuffer *
 	if (unlikely(entry->flags & eb->invalid_flags))
 		return -EINVAL;
 
+	if (unlikely(i915_gem_object_is_readonly(vma->obj) &&
+		     entry->relocation_count))
+		return -EFAULT;
+
 	if (unlikely(entry->alignment &&
 		     !is_power_of_2_u64(entry->alignment)))
 		return -EINVAL;


