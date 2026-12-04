Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386705;
	b=xFa7UwBbVKwJ9HlyGmi7A46MyFOP+ME3gVmmqXJLBQOSyQt5fRv3BWEQBU+T0HBUrqRz
	 nsEvrxWV5ezgwgVclYjKkEpF8kEhBhntZ3NlZVMgCOhi39N4btqPobrgbUlXs9VfbvPdi
	 pFdzzMQojbr+KDOldqzQsNPDPUDfhpAoBNWW17x9KDxVGyucNhB1GwCTkqaVn5wQ3n20/
	 a92XQpfKMfh8cRI+EdnZzS6iQvcK6aOKvcZH3MtfbKr64NO8BK3AxV/oskBD0Asdg9yQD
	 4OWPD2DS2rMOgqg+2df4NrhukxrGqPDTAtVJbZsKi3JuLANcKQnY0Y+Nlz8cYERp5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cpjVcZj1LX5fkUbuMOvYS0psEaN5npLRtYMUPjfAXdM=;
	b=UntZx/6IdQmxl/sbwtbHV5uZHYYmiiZWeCr8Qenw5KCb85LS9klXaIqfvVL9JWwhz4IV
	 R8K1uehdq09jaJC8pbcMhfM0DrkW5gbxDqag5WV8fUEXUAWXkHzqtUG81LkSbzdpZwDLZ
	 hi+HhxZ8BLP6D1OP+8X6HZf4H0GcxRYRCRZ7mTLiGdOEmfwoX/HEXdUQELR7OdUQI3Cew
	 UZ2zzOqxPrnbkuXUs07NxqAcTOVgWApKtXEkHLeoAtIt+ron/zf9aq//tNJyCHFghICI0
	 u72D+Bt5B3CeRfW6qQI/MzrStBc400+9bah8hLd8waeAPwleBYOOW7GBz5S8jOwuRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LzlAHylI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11023606A322;
	Fri,  4 Dec 2026 12:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LzlAHylI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A99A1F000CE;
	Fri,  4 Dec 2026 12:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386704;
	bh=cpjVcZj1LX5fkUbuMOvYS0psEaN5npLRtYMUPjfAXdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LzlAHylIOyZCuXqtIhct+p/w08sNczJtwqC4okYBcNJP2S2eJE+6h7h6eK34xxmp0
	 iq+LvALBJoxoAT3iIKgYtiO83g0JkKftXMyGuk2byt1EZAmsnQQi8SDnSgg8tdHig4
	 R/FY9+tsgyobwVf6dBHQkgaDnqp6ArdKkC8TcY74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bradley Morgan <brads@mainlining.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1079/1167] powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller
Date: Fri,  4 Dec 2026 19:08:26 +0900
Message-ID: <20261204100730.297970905@linuxfoundation.org>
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


