Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439849;
	b=eJC/C5KWH3i7WU1vdcMm/iH28OIKctoocj3fEiTIw/LpwZG7HOUlL86f1mASITVU5T+9
	 aUfQFqfcnEEg3snylFDnFDKx8jE236hA58ssTED5jHzAOuiBE5cX0nGA4fJF/fNPgLOWj
	 426RIuCj4OE6UA8M3Hto7FmNovE5SaNLIhYHniJJPlKOZi/X+6mEDhpvKkmPiyrsj8Aa+
	 iCJYyFWN/QFhNJZ8dt7KWYb8VCHFDRDdbPgFqJpRI1CjfAbHe/XYB/4oTRwnokgJTUIDI
	 1nNlSI51DKazGU7VTrTeZ8lXAZsZsqvznvj0rql0p5uY3F2z6i2aal26p29vTLjhFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+w381mht/QRJPnj/i4iwx6BuWRxOAc83NiK5CJye+pw=;
	b=cB31B8SSf/je6bV0bydQH2QrGDXVh5fJ6VVqidf5yriN2j/EgX/VHy0TpKBTI+8IEi8b
	 tqx/Bx7yuO32eTtfQcSW6nuF8TSHKuEQVv+VcPRolsI/RleIy1PgkpG+SWJqCfuSY05nz
	 Zi05RZkqjOi3aYjUwaR35m56eOj/i0/SKzCs5hcAGarhpShuKQAVKJlRVXrYAlcCNgN8R
	 F1nvCiy3FfvjMLPmsHqF2SC3VjNIJrPTU7gAwZ1q8Q67wPZ76aXqYcBq0ahhYkcEPSiJi
	 CNqe+7of+plJnzJBcITxtRKJfXioGH7bHiE1QEMYUqBp9id0LJu7j47ANWMFYHzoXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xwYXOKYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF08606A31D;
	Wed, 16 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xwYXOKYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7E71F00936;
	Wed, 16 Dec 2026 16:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439849;
	bh=+w381mht/QRJPnj/i4iwx6BuWRxOAc83NiK5CJye+pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xwYXOKYILTSQ7EGseVfy9Ehfh+BHTaT9/qBHm5jRY0RJxjflGiwzYkeb7yraFzfEG
	 10MVJ8LorU2+JV0U14VGwjtICcrA1h+91ojowTeeS+u+ymJrwk+EImFj0gl3+MoO2W
	 4yiEORzoq75qGGO+B9sHK9ELewuQXtE/bGkM35kk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John David Anglin <dave.anglin@bell.net>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 805/986] parisc: uaccess: Avoid double evaluation of ptr in __get_user()
Date: Wed, 16 Dec 2026 15:51:04 +0100
Message-ID: <20261216145348.218405142@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
 


