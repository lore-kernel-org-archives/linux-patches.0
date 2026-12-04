Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385133;
	b=u4uanx4HYdL0WxIo5d+LYdPuZodg4Ke0zVWDdAKs1jWcbYVehGAQGzOuV2iwYHeHkT1u
	 8wAGpcd5h0PaBIw4PUf3QaNo1dSY3q54URBDusO6x17pOk9t3sTFeG5vy48gYeevhj69c
	 AcZN3z0RNNZAc1Wm5ef4VTjrXxMro1n1r6Z8e0rEho39BZ4K6mnoCcFAQvkYg9ndsUaNS
	 JXCwQzhqj6BfPtsUsTLkEDBxdRkHsJ/DOzUSxB7q74dyxzX8G5u4RSLdF1hqgjaKre6A9
	 89fPfBdPuCJXL7hS6c9Y2VkQVeioGIN6STVfAWv8L/mPK9ZJCob+QZjpraWXkCvUkww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FkPyQSWKzPoPF/Ew6Wh5H/yd8QlyHBNL6z29Gt1p0Uk=;
	b=uCTTZZJjG5UkdygzGhKvd1ibUfufJfeVu78HbTQAL4Art8a8qLm4+Jlrc92wi0nNPA1v
	 xuoi1dhscHWVP2Fdz9w+6LvOLQR7jHaXehOfW8rJALPSCFThOPm6KPfJ0dVVIVQdBYynM
	 sAJ+CHsDQrIalwxsxgu+X5ghDdH+O4b52ZdAXafqfldn7KWYen++kpBw6il5CMn2Ix8Jn
	 Du23ErxUj3gcsGY6BvdDTeFHApp4Tk2lV8tR2gnjOEVK4qY288AWdAB8VFqvRFYaHqBZb
	 mjOsfg4yAYDN1ZzUXmOaOhZ1WocsKa0de4XtWuUmtTv5pJHGHy6xho7kAnb7ROGnE+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BQeSzs3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EED606A322;
	Fri,  4 Dec 2026 11:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BQeSzs3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4FF1F00897;
	Fri,  4 Dec 2026 11:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385133;
	bh=FkPyQSWKzPoPF/Ew6Wh5H/yd8QlyHBNL6z29Gt1p0Uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BQeSzs3jBILwKap4LOiirNEFyFF44CpuFhCM6/21DU95Wzq/Xsiz38FzTHYupzKDb
	 GxZB6C2afyf7w3xJtOZb2dDAv2cBrOrhg3u8gN+zvZwBQrFTSPnZvdzHMxJ5U6QVWt
	 RiwPCH0MFFO025p9MlNbOiiHtCbXfeKQ4NIZCFXA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0432/1167] bpf: Dont let an extension reach further into the context than its target
Date: Fri,  4 Dec 2026 18:57:39 +0900
Message-ID: <20261204100713.268888149@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit fcbfa99aa657627528b75e7dc1023bcb0b84e558 ]

How large the context of a raw tracepoint, tracepoint or syscall program
is depends on what the program is attached to, or is run with.
bpf_probe_register(), perf_event_set_bpf_prog() and the test runs compare
that with max_ctx_offset of the program.

An extension of the program, or of one of its global functions, gets the
same context.  How far it reaches is noted in its own max_ctx_offset, which
nobody looks at.  On a tracepoint with one argument it reads the stack
behind the arguments, in a test run the memory behind the context, or
from NULL if there is none:

  BUG: KASAN: stack-out-of-bounds in bpf_prog_954b5d2051843629_ts28_ext_far+0x7e/0x113
  Read of size 8 at addr ffffc90000def7b8 by task ts28/104

  BUG: KASAN: slab-out-of-bounds in bpf_prog_954b5d2051843629_ts28_ext_far+0x7e/0x113
  Read of size 8 at addr ffff88810712c3e8 by task ts28/104

Refuse to attach an extension that reaches further than the program which
it extends.  A program that leaves the context to its extensions has to
touch as much of it as they do.

Fixes: be8704ff07d2 ("bpf: Introduce dynamic program extensions")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261017230950.802052-3-alexei.starovoitov@gmail.com
[ sashal: Dropped the unrelated kprobe_write_ctx context block from the conflict and kept only the patch's own hunk, since that block's feature isn't present in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 5c530940d212b..9cf95263a0213 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3331,6 +3331,19 @@ static int bpf_tracing_prog_attach(struct bpf_prog *prog,
 		tr = prog->aux->dst_trampoline;
 		tgt_prog = prog->aux->dst_prog;
 	}
+	/*
+	 * The size of these contexts depends on what the program is attached
+	 * to, or run with. That is compared with max_ctx_offset of the program,
+	 * and nobody looks at the one of its extensions.
+	 */
+	if (prog->type == BPF_PROG_TYPE_EXT &&
+	    (tgt_prog->type == BPF_PROG_TYPE_RAW_TRACEPOINT ||
+	     tgt_prog->type == BPF_PROG_TYPE_TRACEPOINT ||
+	     tgt_prog->type == BPF_PROG_TYPE_SYSCALL) &&
+	    prog->aux->max_ctx_offset > tgt_prog->aux->max_ctx_offset) {
+		err = -EINVAL;
+		goto out_unlock;
+	}
 
 	err = bpf_link_prime(&link->link.link, &link_primer);
 	if (err)
-- 
2.53.0



