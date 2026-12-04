Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381145;
	b=yurSe2LdGpYa2bgCyJqt9pXkRjEtR+4jbwmFcX52YFkBpA/XOraIFb7niJhLaa70/JNz
	 gVrALrRczRrLm8AtGeKD0lUphoU4goIzZCX9Pj8EaLVm+JIzLR74ueCvtZbsLrx1jMZtr
	 coC84kOxEnKa41ZTNTs58MvEaqE1U2mUyHApxs4NbnRmwRgDach7daPeCSZysyMMdI3e1
	 s1dXC5719AtGn1chdQvd4kWMNWnWXQumbPQdpNn6s9nNK6pexmTFN4NtNjePagmb4qBmu
	 Bp9nU6lJiU+iQDcTvUo7z3xr+xaTFmW5qYU/6GVu8QAZ5Cm0uYMUoMvXijJXtisq7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gmHbscOpjnDU8fhJPPG7UO/8ik+/eJDxep+dL78qzXs=;
	b=NFxVSeixDYOEk+lCBTpcB2u9fGuQVwXCCzOkYoENd1S7Ep5+jqwD6mQtgeWtmnrr9kUT
	 tKaH5li/ynR1gosUoQ12bRmPJ2e6mojG/3QWyVMyeOqZH1HRweWmdBe032+LFKDN4/Myo
	 jtC5q0d48vQDlk2K4e5PuyJbKtQ0WynUmcwWuwoPEKf2vle91RhHLXY4NOLXmJimWeauI
	 ndWdR2TZZ5mlhbwVh78A0kR3DcbjlSsjVd1n/a5drPSy0Bizircnh02zr4fCfExaHCVUk
	 Pd3MifNXTJKX93Jj6MVrtCMTe+NY3B/iApfC+mHNGkrB0U22ZEAUG9KLnn1ZhIxtc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LJOdojhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDE4606A32F;
	Fri,  4 Dec 2026 10:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LJOdojhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9641F000CE;
	Fri,  4 Dec 2026 10:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381145;
	bh=gmHbscOpjnDU8fhJPPG7UO/8ik+/eJDxep+dL78qzXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LJOdojhQQH7W4mHTrdBMT9rc8o1JCnJAU6lwxUpkIjYw9NWZ7TmA+Qs+jdOtQu7jj
	 CXn9vtvhZX5N6QJ4GVLZakcqq/6Kpgol3pF6X0rTT7bwYS4Uk43+vFQU+/IkXOmPjw
	 jxv8siNXQ+vxzGUs5rXej3j/9uiBhI0zbPtQDwRE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bradley Morgan <brads@mainlining.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 7.3 571/742] powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller
Date: Fri,  4 Dec 2026 19:07:15 +0900
Message-ID: <20261204100650.308093581@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Bradley Morgan <brads@mainlining.org>

commit dc6eb6f08be536223e8289c7a8b1f515b1355721 upstream.

Commit 7dfbfb87c243 ("powerpc/ftrace: Activate
HAVE_DYNAMIC_FTRACE_WITH_REGS on PPC32") made count_relocs()
undercount the PLT entries the loader
consumes: module_finalize_ftrace() now creates two trampolines
(mod->arch.tramp for ftrace_caller() and mod->arch.tramp_regs for
ftrace_regs_caller()), while count_relocs() reserves only one entry
for ftrace.

So the core .plt ends up one ppc_plt_entry (16 bytes) short. The
walk in do_plt_call() scans for a free slot with
"while (entry->jump[0])" and has no bound check, so once the last
reserved slot is used up, the walk steps past the end of the section
and patch_instruction() writes the 4-instruction trampoline into
whatever module memory follows the .plt.

Count the second entry, mirroring what module_64.c does for the same
pair of stubs.

Signed-off-by: Bradley Morgan <brads@mainlining.org>
Fixes: 7dfbfb87c243 ("powerpc/ftrace: Activate HAVE_DYNAMIC_FTRACE_WITH_REGS on PPC32")
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20260923175631.235276-1-brads@mainlining.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/kernel/module_32.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -41,6 +41,9 @@ static unsigned int count_relocs(const E
 
 #ifdef CONFIG_DYNAMIC_FTRACE
 	_count_relocs++;	/* add one for ftrace_caller */
+#ifdef CONFIG_DYNAMIC_FTRACE_WITH_REGS
+	_count_relocs++;	/* add one for ftrace_regs_caller */
+#endif
 #endif
 	return _count_relocs;
 }


