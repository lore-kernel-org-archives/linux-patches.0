Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869315;
	b=U5uN5qFSt0teVBqWRAsUcjhOknvpITxTiEhUIwUQEjLUso0sVpaelz/g7HMH7TLeLjdB
	 UNG5z+kdYrftXL4Dchp8RYVGLuMLoWkNutWFPzqnukXmZmaCOn6iokv8xC7b4ZP5g4nJZ
	 oyAwv3GQ0tDpt+Z/apjzGr5k+g4rpf2lLJZfMP1b8KvJ9ES7yPkI/+Yc5xq/wT+h1ua5T
	 NOfqN9uUckXvu9UbfGNVqirKOjei39kQWdCS2t1++wMNpG6GofEJQXV7GaQlSx6imniVh
	 sM20FUAK2dN5R0Q3QJlpe0XmLquYrngdSMDTyMRhP/nms09d/eHHVy2hO1PtDEvuGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSSSrMyUlfE5evET4Cyx34u2EyhfHc1Tsb6kQpknLIY=;
	b=vlnEZglU4nVo9z+4i2q35aXyUSCXzcI6pekR7wzxJwaSEQ5qwOCCGCUdqs/7pmbV5rfe
	 IFqabNBBuXKFRbbC/XKVnq45HqRsiOQMgX91bvUIDqtn6TpW/wyvxg4KGhVBoD+I4X6Dr
	 qcXAb21SjTsByL7jp1pySh3FfM2eMu0b/3/tWhltCLLqgSI0Gq26pyBtCWQxI9M7n/G+f
	 gSQs1vnmhimx59++DO4L2JMbCTiU1KAUTaLt20pBSQU2ihJkBshHLbjii/wr+Nyy3WqaG
	 XCrSBdT14Do2rd3aTvhr17suZ5VR0nmYMhGdbjLjuvqLCarZoG8K5vjgNWnRNlsgq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wIOikd7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BF1606A31A;
	Mon, 21 Dec 2026 16:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wIOikd7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949321F000D9;
	Mon, 21 Dec 2026 16:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869315;
	bh=jSSSrMyUlfE5evET4Cyx34u2EyhfHc1Tsb6kQpknLIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wIOikd7v2yjX0JlTXs6x+rWkJnnf/aBrpQ1/uark8VuI7m+n129WNHIIPasU14mf6
	 uvI1hsfJ3+NIvNYNtPkIgsmPIlszTyNQx6Ew6mCOgk4PiVFJ6pQdWV7OcnvkXGhBhr
	 zVwOlxgQ8S7LggCnbq9U8bk6WtuWNYGFNSUGHK8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 346/359] nospec: hide the resulting array index mask from the compiler too
Date: Mon, 21 Dec 2026 16:54:06 +0100
Message-ID: <20261221155114.055562259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit d36794e015336c3d3a3778e05a34d58dc3a0ebf6 ]

This was another thing that Alexei reported for the new ternary_nospec
helpers: architectures using the generic version can turn the masking
into conditionals.

However, that isn't actually a new issue: it turns out that the generic
array_index_mask_nospec() helper has potentially had that problem from
the very beginning, because once the compiler sees a test of the result
of this function, it can realize that the games we play with shifting
down the sign bit will always result in either 0 or ~0.

Even our existing games with the array masking could potentially trigger
this on targets that use the generic code (like riscv64 or ppc64), see
__fget_files_rcu() and files_lookup_fd_raw().

So just hiding the incoming index from the compiler isn't sufficient:
the logic that generates the resulting mask should also be hidden from
the compiler so that it doesn't see that testing the end result can be
equivalent to comparing the pre-shifted result and turning it all into
an earlier conditional test rather than a masking operation.

In the case of the file accesses, this likely doesn't really matter
since the array access itself happened with the mask.  It was wrong, in
that it could speculatively end up using the wrong file pointer
(effectively using 'fd[0]'), but it was a file pointer that the process
*could* have accessed, so the speculative case was effectively harmless.

But that speculative case in the new ternary_nospec() would end up
breaking the logic entirely: the compiler could see that the conditional
was always equivalent to an all-ones mask (and not used for the all
zeroes case), and so for a rv64imac target the generic code might never
mask at all (made-up test-case):

	sub  a1, a1, a2        # f_op - &socket_file_ops
	neg  a2, a1
	or   a2, a2, a1
	li   a1, 0
	bltz a2, ...           # branch
	ld   s0, 8(a0)         # ->private_data, not masked

so now it could speculatively use that file->private_data pointer
despite the sock_from_file() ternary_nospec_eq() logic as the compiler
had (correctly) figured out that architecturally the mask did nothing.

Admittedly any architecture that really _cares_ about Spectre v1 issues
should probably always do its own architecture-specific version of this
generic function, but we should still fix this issue.

Reported-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Fixes: f3804203306e ("array_index_nospec: Sanitize speculative array de-references")
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/nospec.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/include/linux/nospec.h b/include/linux/nospec.h
index 9f0af4f116d98..995ff3cd64671 100644
--- a/include/linux/nospec.h
+++ b/include/linux/nospec.h
@@ -28,13 +28,19 @@ struct task_struct;
 static inline unsigned long array_index_mask_nospec(unsigned long index,
 						    unsigned long size)
 {
+	unsigned long mask;
+
 	/*
 	 * Always calculate and emit the mask even if the compiler
 	 * thinks the mask is not needed. The compiler does not take
 	 * into account the value of @index under speculation.
 	 */
 	OPTIMIZER_HIDE_VAR(index);
-	return ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+	mask = ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+
+	/* Knowing it's 0 or ~0, the compiler could turn uses into branches */
+	OPTIMIZER_HIDE_VAR(mask);
+	return mask;
 }
 #endif
 
-- 
2.53.0



