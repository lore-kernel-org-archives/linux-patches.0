Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444012;
	b=UMz7iIB/GTBuAXURUY4jpqkviKtCyp3KGXLrUFWI7wVZlwRG1wjbMN5Mr0tr5cVpx58H
	 aSYN/+jlQEBFe0/qcVgNf7OFOhJsIwVfEVt67OmTax+lgY6SRLWWKbG0bDkf5Q9t1TNNK
	 4GYdkcu48V60YtP/D18LmvZHFeNKTqs653jaIp4P5b1CJ/FKWTsh68UpeMnvG8TmwiQpZ
	 lHnXLU/ZrLy+osnLrU9kSmbPcMZbg+D9hEAjb1ECyW1B+i/dgqw2HFJBTI4Msuu7DZWOu
	 4354dGRY9rV/QK7VFoCC6+28Qc9frNO+M6238SdMlArNHLYyPy8FCW4YVUAcraES1oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eOilhFd9WleEFx2eIBdyDcEXtK5qJ1zV0h+sCng4YLM=;
	b=g8p736rOo+S6NQSaDxa9YwS9AXTzszU5JbzJjxcH4j71MS5/HrxBJ5zSIDcMvwQqF1iv
	 y2yGqgo4It8ODqchzNm7fOebZdwtD4rsAImcrK+TxchhaxaECqkMHUNQhiDoidoFLKm+8
	 /vBmOoz6NkSG3rKW6SpXYPTjmGdfPzqriI+i06OxAdo0KIzYLk6v168G6gubb6aedlCjL
	 lDe/wno2R2ndrQdOMuJuN3hPckRSJ2mdJ8aJoNtdxGjGyeXbr/wQG/1zLhy9alFlTaAY1
	 itKT8vmGu9JBTtAT7cJtYXnf9srYWWykSF9d5uO4u1XnhFCf8TPcjOLGKc+uylXQxTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fBrDQkfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEA1606A682;
	Wed, 16 Dec 2026 18:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fBrDQkfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D191F00936;
	Wed, 16 Dec 2026 18:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444012;
	bh=eOilhFd9WleEFx2eIBdyDcEXtK5qJ1zV0h+sCng4YLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fBrDQkfCZ3fxvbOWhKrnDmhC/yksHw8US4qawFE6ojvLZoFbMW29fl696+3m72zC5
	 9/BpU8aBuYgMWnKme6/3KiBwj0HjL80/EpCSXlWyZx6N5lX1JrRVugUbrlzlgwPl25
	 0PeUnpL8hOgEsqEjNibCvBU8U1miyuBN3Mofrci0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John David Anglin <dave.anglin@bell.net>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 590/631] parisc: uaccess: Avoid double evaluation of ptr in __get_user()
Date: Wed, 16 Dec 2026 15:52:46 +0100
Message-ID: <20261216145309.917910119@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


