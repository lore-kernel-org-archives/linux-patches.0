Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439119;
	b=3gpDhsghKQXSB0mCGNhEwFmm7J40jfaBiG6ughrGUCcfIoWBFpmEOoOwFCokIlQ4N3Ok
	 nH44pS5WvNA40mu9Z2xqmukK9AJa+9GIxEQXGNPX9ZQKomYnAIIsbXmI7530vY3X5Mr+f
	 VCKXGQNGJ8mv60wufpVXuvzX8PCQJKBszvFbJlepJwSuuHVylrj6KyfJd0Ulu3GH+7tCq
	 xslp3SsPUhUazghJdJk3uwCzJbZho1vKaz7GsFx0ZLKeoXeZPD+ReTUzdVXN7EKCQUiyl
	 7Rb+9iryXl1gaCu8SHQUK/vJYgkX9vUNBMTZ+Aae2WpUsiCy6E+sX9NCNWmsHjloGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T8uMZt3xWGwKK09l0Jmgld8Y4gyQPJ+oDe0su2v/sTU=;
	b=2eOB6EJ+cNyzOMMDnUu55aj7oqiSGn7uwUBNnENuW9avCAdj9Pc1rpmPykuikqyRAr20
	 iMHlCSy1tpc/jYTbkXTxs6kg1CPvnq2g178TLLFMUya3x0TseAxuVFlrJQl0JU/Fk0xpN
	 UxWhE6rXAXgrKWOtZR2eDUhAt/Du6eES9IhkG1vTEFCibYA2U29DElqpK0NBFbR1FeeU2
	 9uBvhdpGAPYvfyH2DcSJm7lYK7iUMg/LQXwGmIYGAZ+2YfPQO+oaO6142eTwd2/KDSPB3
	 XDM3weRUK1qp6r4/jrxjGXkdLWsasUBLQF2KCTDR2iZTOULBUQcGIj+enaBJwTKBABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JNPWVX6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFD3606A326;
	Wed, 16 Dec 2026 16:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JNPWVX6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5061F01569;
	Wed, 16 Dec 2026 16:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439118;
	bh=T8uMZt3xWGwKK09l0Jmgld8Y4gyQPJ+oDe0su2v/sTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JNPWVX6LxOY87Ew+ZJfIQijislyCnaXsGFfi17YiCF52+yckfeNU0DcRdZqGvc74S
	 5sZoHPQJH6YqwwY9c4HgvjTvmhB5M6lblOaag+3l3jIzblUuuJIB0imODbr7CXIEmv
	 t3n9gE+EoOWKqdaGmtIMOpU8+PoEwDjR+VdJEPcQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH 6.18 583/986] drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
Date: Wed, 16 Dec 2026 15:47:22 +0100
Message-ID: <20261216145342.873111120@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

commit 9b0cdb88f0fc82a4ea1da2793b45b7001f6e2233 upstream.

A device that stopped responding, e.g. during PCI error recovery or
after a surprise removal, returns all ones for the OA tail pointer, and
a reset device returns 0. Subtracting the GGTT address of the OA buffer
then leaves a tail offset way past the end of the OA buffer.

Since xe_oa_circ_diff() replaced the masked OA_TAKEN(), nothing brings
such an offset back into the OA buffer. xe_oa_buffer_check_unlocked()
walks backward from it, reading report ids and timestamps out of bounds
of the OA buffer mapping, from the poll hrtimer in hardirq context and
with the OA buffer lock held.

Ignore a HW tail outside the OA buffer, as if no new reports landed.

Fixes: cffd77865f47 ("drm/xe/oa: Enable Xe2+ overrun mode")
Cc: stable@vger.kernel.org
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
Link: https://patch.msgid.link/20261124201150.405479-10-umesh.nerlige.ramappa@intel.com
(cherry picked from commit 47dc94bf41179e3115aea7b363635e87680b7cd2)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_oa.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -255,6 +255,15 @@ static bool xe_oa_buffer_check_unlocked(
 	hw_tail -= gtt_offset;
 
 	/*
+	 * A device that stopped responding, or was reset, returns a tail outside the OA
+	 * buffer. Don't walk the buffer from there.
+	 */
+	if (hw_tail >= stream->oa_buffer.circ_size) {
+		spin_unlock_irqrestore(&stream->oa_buffer.ptr_lock, flags);
+		return false;
+	}
+
+	/*
 	 * The tail pointer increases in 64 byte (cacheline size), not in report_size
 	 * increments. Also report size may not be a power of 2. Compute potential
 	 * partially landed report in OA buffer.


