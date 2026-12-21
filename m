Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869917;
	b=0IIC/l+DYbtx7nGM1rG2e50k+JhnJ+IlZj6Vfs+v1occj2KmHFFrXaiQ39Bx9Y9gPSsb
	 4kcT8P9gYgk1+84nHOLHO26X2hZ/vAMIgdhRtGsh7jnJytykvmsK7lhBqpWhCsTlaTHQS
	 j4xYUoq9ObRZ5+ZJIJnGP045pGelxnz4Fh+ncvC3oGryrx1iM4IhKzyxtwTXIm38+Lj+h
	 Gv7QkOrKnmxt9j0SWcnvsEU662HlI5xyU3hbwl7afjMBmVgamhCk1Gs2JARlfPKMyOy2F
	 c9NA40jaFKW9OmCpSgnk076igC7l8hUNwAgHZX1W/TPLgWp3jmyFwmalAmhawwWK6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869917;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8lVVDSPaywiMa6DgSfYG6sldpVHD88QueAHcpCda1Us=;
	b=vXvSK2j9/14XcotfpJCkntKCcu6+J/QZgnqt8If0MLRR/0Sb7xIvKdo8SVNWSRlAsMH8
	 HCcmvfmfK9YZp2BLF+3GpzbwVq8bi79x6wdE78JPpsaHvup6t3nQj1HascujPX11l3X0n
	 SeDL43l88iWB6Cf+Xmu5vuLRQYCwhaSW9gUkd4x9/7DInbR4sxcV4ZXE9neFC516I8GF+
	 gG+u245++yNP4ywNZLXdOe0e/8VqN7PufItiKu7mCCYMpvGk4577Ne9WPtFjNN/8ndykp
	 sGf432Mjwv9HOXHfudFYa8r3U7bMUDD6CexHJ4rJ0TJGKKIN9fJiB4IRNZnD+1g3m+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tz3wYTa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E2F606A333;
	Mon, 21 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tz3wYTa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A9D1F000D9;
	Mon, 21 Dec 2026 16:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869917;
	bh=8lVVDSPaywiMa6DgSfYG6sldpVHD88QueAHcpCda1Us=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tz3wYTa5/OI0FBrWAInovOg/TTrcFLCDDJhcprMxTRjW61ncsf46da1b1d86vRY7U
	 seoF7QBIrH3oUXmZim5O8wmZ9cyCi6I+s5wJQT35JH56QtGtN1FbjPpqblS8uVmJTD
	 Wu6yDYzR0nQEPCCZp8SwzkfcOYF3d4k/GSVTk4R8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 172/336] LoongArch: Use larch_insn_read() for the step target instruction
Date: Mon, 21 Dec 2026 16:51:53 +0100
Message-ID: <20261221155107.333968025@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tao Cui <cuitao@kylinos.cn>

commit f5cfd92dbad894c16ca72c71e53da5029304e4a3 upstream.

Stepping to an address whose instruction page is not readable kills
the whole debugging session on LoongArch: the kernel faults on the
read, the fault re-enters the debugger, and the re-entry guard kills
all breakpoints and panics with "Recursive entry to debugger":

  KGDB: re-enter exception: ALL breakpoints killed
  CPU: 1 UID: 0 PID: 72 Comm: mount Not tainted 7.4.0-rc5-next-20261204
  Call Trace:
   [<90000000003dab14>] kgdb_reenter_check+0x138/0x144
   [<90000000003dabb8>] kgdb_handle_exception+0x98/0x104
   [<9000000000249a20>] kgdb_loongarch_notify+0x7c/0xf4

get_step_address() decodes the instruction at the step target by
dereferencing the instruction pointer directly, so an unreadable
target faults inside the debugger itself. Read the instruction with
the fault-tolerant larch_insn_read() instead and reject unreadable
targets: the same step is then answered with an error reply and the
session survives.

Tested on qemu-system-loongarch64 -M virt (TCG) with kgdboc=ttyS0:
breakpoints and single steps work normally, a step to an unmapped
address gets an error reply.

Cc: stable@vger.kernel.org
Fixes: e14dd076964e ("LoongArch: Add basic KGDB & KDB support")
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/kgdb.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/arch/loongarch/kernel/kgdb.c
+++ b/arch/loongarch/kernel/kgdb.c
@@ -298,13 +298,18 @@ static int get_step_address(struct pt_re
 	char cj_val;
 	unsigned int si, si_l, si_h, rd, rj, cj;
 	unsigned long pc = instruction_pointer(regs);
-	union loongarch_instruction *ip = (union loongarch_instruction *)pc;
+	union loongarch_instruction insn, *ip = &insn;
 
 	if (pc & 3) {
 		pr_warn("%s: invalid pc 0x%lx\n", __func__, pc);
 		return -EINVAL;
 	}
 
+	if (larch_insn_read((void *)pc, &insn.word)) {
+		pr_warn_ratelimited("%s: failed to read pc 0x%lx\n", __func__, pc);
+		return -EINVAL;
+	}
+
 	*next_addr = pc + LOONGARCH_INSN_SIZE;
 
 	si_h = ip->reg0i26_format.immediate_h;


