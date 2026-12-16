Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434855;
	b=2Q8qjvX8K5HzoVV93jGdltx4SlGU+NsdnPLK9WytfUr4CkcnuGUQ91oHy0FI00K+xoSY
	 qO+vY1h36sZO89nazcxYVxL3UxLEhGEurS6eL0naR9B9QNBn9AXmjpDf3sBlBLpeMO9mC
	 J67+6FS3ZtPbtN2Y+6vbWRr8B9W8OP2KiBvjagVUBjV0KzbUgBkfBL8sjSiPUugwrXOrY
	 oPqoxLYvtoIzd0w6Jd0TS7K9P78nmzFq18yw+f+nHPC2Nd0QdVmx92m+jmYsNQ1F8Wu5i
	 A8Phj00pMJ4DP9EBLbLHzQyCSFGMyj6lx13szdiKyTwg3TiLwE/eCdUTHy2qqF9CQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUmP7pknoXchYGXDAFJKBStEk2OCKEzncZ8zJdw0JIA=;
	b=My9WGMDbnXxb4SeNrKdfRUbInXXtdcNN7VncNGd+K64yZkVvT9u+Ttw9NrovPLoyLjCl
	 YDqzhLtaKzJIf4F2d24G3+MlNy6Wzk2814SW5H1Et21nOHykYsXf3yrT1i3aP8cC0V1EG
	 af/TNDE4GUwHcVnywCbwkqqq9navBVHQ8iO0KK5gIZ+jKfOiC5qVsv2T2EZYWX3PUNqf1
	 kXsFpx/owtBIgfwc3iSwY4Si4QHb4GziZG8IkB61I5l/8NL/ZNYCMwO7gFwV2AcPy6CAi
	 biZV3MTiLExLtAf1cWkjypyWfrITeDai1VC8uDeihVmSQ0FWxLS1rlzo1xphaW8E3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrO+dPL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E660606A31D;
	Wed, 16 Dec 2026 15:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrO+dPL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935291F00936;
	Wed, 16 Dec 2026 15:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434855;
	bh=NUmP7pknoXchYGXDAFJKBStEk2OCKEzncZ8zJdw0JIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrO+dPL0l/HqbjVsiJ0i37Dt8uqqAHO8AAdgQF8e7E7pCJZ+MuLiuV6Uu2GvUPDHH
	 R0WFYbtuCT1D2vJeQV+DlprtaM/QbnsEDlRwYTSAgI6+bLw1AT71X5rOvwUcGVEMc5
	 XDztwwemrvsz0niZGBhJx60CS7688cwzDnCzh5J4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jules Mercier <jules@les-mercier.fr>,
	Peder Bergan <peder.bergan@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>
Subject: [PATCH 7.3 0455/1124] rust: bindgen: Preserve sched_statistics alignment
Date: Wed, 16 Dec 2026 15:43:16 +0100
Message-ID: <20261216145353.845857021@linuxfoundation.org>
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

From: Peder Bergan <peder.bergan@gmail.com>

commit db75368a8696a63ba83b56ad8420f1e2fe3b32a3 upstream.

With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
still cache-line aligned. Bindgen omits the alignment of the empty
type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
fields, so fields following stats can be misplaced in the generated
task_struct. On the reported arm64 build, Rust Binder reads the wrong
pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.

Make sched_statistics opaque so bindgen uses the C size and alignment.
Rust has no callers that access the fields of this type.

Reported-by: Jules Mercier <jules@les-mercier.fr>
Closes: https://github.com/Rust-for-Linux/linux/issues/1269
Link: https://github.com/rust-lang/rust-bindgen/issues/3549
Tested-by: Jules Mercier <jules@les-mercier.fr>
Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
Link: https://patch.msgid.link/20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 rust/bindgen_parameters |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/rust/bindgen_parameters
+++ b/rust/bindgen_parameters
@@ -26,6 +26,12 @@
 # warning. We don't need to peek into it anyway.
 --opaque-type spinlock
 
+# Bindgen omits the alignment of empty structs. Bindgen 0.73.2 also stopped
+# forcing padding before over-aligned fields, so following fields can be
+# misplaced. Making the types below opaque preserves their C alignment.
+# https://github.com/rust-lang/rust-bindgen/issues/3549
+--opaque-type sched_statistics
+
 # enums that appear in indirect function calls should specify a cfi type
 --newtype-enum fwctl_rpc_scope
 --with-attribute-custom-enum=fwctl_rpc_scope='#[cfi_encoding="15fwctl_rpc_scope"]'


