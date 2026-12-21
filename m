Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868866;
	b=2hogc4CfJGkB+mQLt0YTHD0cm3Kye51ZncqX32/TtdEa0HPgx6VWoAOgPed9hkk0jqfm
	 3bbPjNtNQsvEc29uobx7HJ0PECXwAT0vAgGoCC9y9uFTQeMkmtxHF8nAkDulL9NM8Z64d
	 jl3B44ACQOzFHxloRTYJt75aJDwN5EFYDTYF8nCxOxZSOQ/DC3fT7/djc42meaG9HielQ
	 9+Y3gLt3UoKlQHaA+x38wjOpaWj4U6oEwmteJItFYmWxiBbHoJ97URJV1UvixToPPB82p
	 DGHpeyNpV9BMOvub9sNmOva6ezP8nhc6FucCpwDtG+NhfbTD+xQvfiaVs/u9aIXJaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uH2XnWMU0TlLrS+eETgO/TOsej2tEs/fv6iakam530s=;
	b=G9HBq9weoCFU3XAppN+tKGKasq9ltC30Xitp0stA//ifwvjQk8DOzlE219nTrzMZ4Mop
	 tOK7B17ON2DczU0Drbw/LuKgnMoh6C/VdGslzd621gy/QTMKiR+SF247K6Gl4rhYNy1Fy
	 3yqh6TQl6QpfhNCdrptDSk++Z1CvMIJjJC0ps+kkekGgLiCfgksFMys/OIcxlS3PmDUCV
	 HMut8T9k5W+bYfEkSEiHRiTHJCbEHwH1913uId5WZyOmA0BXRqh9SyC4Nkd41iUZaTIGV
	 NXEVmifQ23PXHXYdiWSio2keDqUY6hHBn1+dak0rKUia1wzl/8iGXw4vWzduA1+se0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KAGb6mRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7064C606A31A;
	Mon, 21 Dec 2026 16:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KAGb6mRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A3D1F000D9;
	Mon, 21 Dec 2026 16:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868866;
	bh=uH2XnWMU0TlLrS+eETgO/TOsej2tEs/fv6iakam530s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KAGb6mRkW6w7Wuje9hKl0V3mOGcokOmT1BfN2FFvjo1jOEKuhSat195HrxodmGlra
	 DWO9Kybve8ZLgTYkyQtXwLbdnZrM1K+ToeWrvaxh8RWMUM8VFVvYDosgQfXVhzOd8B
	 a8QmCa5hU/iuAeSFe9Pn/lxAgfblgUO3FnNHe7Wk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 166/359] LoongArch: Use larch_insn_read() for the step target instruction
Date: Mon, 21 Dec 2026 16:51:06 +0100
Message-ID: <20261221155109.931237595@linuxfoundation.org>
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


