Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445594;
	b=KB/DlZf8S1TvqCQtXhHhk8LGVGr+mBPJc11HhjUS7DvrCK3uxxTziEqyp2yOYqGcRjfG
	 XZfsLj+0DMNcCa0v/qK8Ej1pyeJpjESGVYLk3os2N04cuR+6JKphD1t0C+yqWWB4/PR27
	 HW40IJVzxNDFzyD0ymO2I9IbR1ET59xYK/MszIkZ9qwC2nTgZUTqo+3zbIRqUM2DPEpE6
	 wrlNGRBN2C0pA/WVPCd6U1IrWVtRPu7aMVVXXl65oMytsPgZL43RMxSU4ZUuQUmtBowYo
	 Pvm+YtQLr25pyxY/Pj6Sq0gO5hviMvwE0I+eXXQVfxLzlVFhcWibP42q+FgLe7z3r7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FCM5WW2e6mWmPeAkCUmt2mJKjdQ4NFAYLAXrkU+KVdI=;
	b=ZxV3ye+b79qaopOw8iPUut0/n0vpVe7Q06V5o+CbABRa9P1jTRym1/A71wRNwNyX4N4A
	 ScBnkj+xMSzO6CtfY6qLpJFOZMVargo8bbWpkgvKwWa8uYX2MC0xOlc3PXwrZAveShjFW
	 u02VeLBm+tzf9DPTf32r9unngWX1K07byV05hOZbFJAFA5wEmj3XkE7ON/XShoVUc36Q6
	 PAYw1X1FwYzbJ6/Ya6LYPHf4fNRlt96Lt1U+3yO9uFZJN+QpQ+1f1hQUGG0Vj1haMT0p6
	 egjJ7MC1qd68DtLDTYRnMHS7j00yC4522qf9I2t/MNuCi7vZloBpT8help9uMGOS9rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DQAumPP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B075C606A333;
	Wed, 16 Dec 2026 18:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DQAumPP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73661F01565;
	Wed, 16 Dec 2026 18:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445594;
	bh=FCM5WW2e6mWmPeAkCUmt2mJKjdQ4NFAYLAXrkU+KVdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DQAumPP7v8aujRwFrDJBn2F+xRLCe8OA3p7ygSY6zeoNjarQYo0Hv3M61X+4UT4OO
	 S+HhdVIE3sth5nW6YIX4XsSQNuoqx8Y9DQU7LJ7BsG/7nYdXKII/RaedpPEoeo5Cfh
	 ujnOjw8X94xg+kJgZTO3uHtD7rU2LnYKI19dYOks=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John David Anglin <dave.anglin@bell.net>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 516/540] parisc: uaccess: Avoid double evaluation of ptr in __get_user()
Date: Wed, 16 Dec 2026 15:52:53 +0100
Message-ID: <20261216145300.455262462@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: John David Anglin <dave.anglin@bell.net>

commit f2bec61d798b56168af6d1ffdeec6eee7abcf181 upstream.

In __get_user(val, ptr), the pointer argument `ptr` is passed directly to
both __get_user_internal() and __probe_user_internal(). When callers pass
an expression with side effects (such as a post-increment), `ptr` is
evaluated twice: once during the load and a second time during the
subsequent `proberi` check.

This causes callers such as compat_get_bitmap()—which invokes
`unsafe_get_user(l1, umask++, Efault)` inside its loop when copying
bitmaps larger than 32 bits—to advance the source pointer by two words
per read and skip every other word. On 64-bit parisc kernels running a
32-bit userspace, this breaks select()/pselect6() whenever any monitored
file descriptor is >= 32, causing pselect6() to poll an empty fd_set and
hang until timeout (manifesting as cascading DejaGnu timeouts in the GCC
testsuite when Expect spawn_ids are not immediately closed).

Additionally, probing the incremented pointer can spuriously fail with
-EFAULT if the original read occurred at the end of a mapped page.

Cache `ptr` in a local `__ptr` variable in __get_user(), matching how
__put_user() is already implemented.

Fixes: 89f686a0fb6e ("parisc: Revise __get_user() to probe user read access")
Cc: stable@vger.kernel.org # v5.12+
Signed-off-by: John David Anglin <dave.anglin@bell.net>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/include/asm/uaccess.h |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/arch/parisc/include/asm/uaccess.h
+++ b/arch/parisc/include/asm/uaccess.h
@@ -55,10 +55,11 @@
 #define __get_user(val, ptr)					\
 ({								\
 	register long __gu_err;					\
+	__typeof__(&*(ptr)) __ptr = (ptr);			\
 								\
-	__gu_err = __get_user_internal(SR_USER, val, ptr);	\
+	__gu_err = __get_user_internal(SR_USER, val, __ptr);	\
 	if (likely(!__gu_err))					\
-		__probe_user_internal(SR_USER, __gu_err, ptr);	\
+		__probe_user_internal(SR_USER, __gu_err, __ptr);\
 	__gu_err;						\
 })
 


