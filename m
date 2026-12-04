Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387928;
	b=TzifeQSw8qM+27i/4h0QbXCWodk86MMV+rY0IkT4d0VraXWL1xj1zfxhIBz7wHb3352I
	 vKHQfiphp7SzXY2cBNVKsiamGNRzTHd7Cy0Zl8tSF9k+0zVVVqNAo7z8Nnkj3rVt6948w
	 mS2xmYT969Aj/oACHwZzFoA51HMA+qw7UW+9unZGow/npk2W7X43RuciIdQgQTdXk2e9M
	 PlV192mglZzNAVKy3gS73RwTsybfPT0ziobnWNhGzxudYs4ue7CTh11rsE+fTuXIdP+X4
	 IgUJs773Q2YQzIVsRoTmmGVl6SSRjpZuIoOml5W81IWL06WgMTUFARW+664UEPsf+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k4qs9ssYBfwpMZZ7zMa1d14hg+8jQCUSsvrtes1ipnk=;
	b=LETOvHqbT28ipLwlLd494THDzQnWAnBaWw2EByb+kH8DVpXiq2tx3h+mMntUSc+/sEuA
	 A6fNOMBrA81w16Ol3hfBQXZ3ZMVPM0niC7ejLxdt5junF6NzS8YLAZcW+WwQ3KDJH2RyJ
	 v8rXjlHmJI05b5KVrNY0HWUVUsHJhL0Os+5y26OMjmdoYYHjSD5gVifJLsKLvrWwUV7LB
	 BThRb7oRVM4AMcl8psreXDoFy1L/B9YkpGVMIrOpBN2JpJuyN9ud9j3dSZp0v7LsYvl8k
	 lz0uMKqSJYx3+B1z/SjBWkrGIyRlIFojMxmc1hqKYKrzbJAfRH1dP0fCP0Y796Rdh7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXkQQC8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E63606A32C;
	Fri,  4 Dec 2026 12:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXkQQC8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC171F000C2;
	Fri,  4 Dec 2026 12:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387928;
	bh=k4qs9ssYBfwpMZZ7zMa1d14hg+8jQCUSsvrtes1ipnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oXkQQC8bDYXpcSQNGllMupV9NKsc9ln4ekdVNrDf+kQhmbTGyRjeSM9gJcAXNKRxy
	 UOAGso5kgCle7JYS466uF1e3OtR7GVvAfFTvftXtiE7bSeL2o+1hV9vR7ENKq9z2wK
	 ioCj/q6Gh482IIXcTQk4h5MbIt0nIe3YTRAVlB+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0416/1059] bpf: Dont let an extension reach further into the context than its target
Date: Fri,  4 Dec 2026 18:59:07 +0900
Message-ID: <20261204100655.114308129@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
[ sashal: dropped the missing kprobe_write_ctx context from the conflicting hunk, leaving only the commit's own 13-line max_ctx_offset check before bpf_link_prime() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 93d9326482245..2dd4290177808 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3187,6 +3187,19 @@ static int bpf_tracing_prog_attach(struct bpf_prog *prog,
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



