Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433085;
	b=r9GhIJFeDb0iOfMim1+k2h/H6CwmLxq01XWgd+P6uGasQarK3/7zye8E7FOybCh+OVCJ
	 tfAX8XIsyVQD2znEVjGHzATiVbjfkRhvvUmYPVl/3oA6n8OrgaABwlKBYZbtNQDdOCUPs
	 iwLRycrQVpz/gS1cRl8GPPO+GiLh8zgHfY6ptmC2oHHQvdPSmTpj9v3qfRF4R/SkoB9qV
	 rs9zT8bi6RnPJ7fWapmLbRenDWpxvBYfNlQqqP2DplDZReKNAmtpUPWpArklL63yHc8uE
	 sH3PZ0ecM0gVOlpjUB7qciGdVK/XkEjx3E40uAW0f2R+CjC09Dtg6ydUNkfBXIBZp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c7V2IG/SYRl7gi3cpiYycHI+BJ0NNMih107pWR8Je8A=;
	b=vZnD/lAz0AGKl0B0qe5+HiOHOPwYSY3gFE/rWK7AEvt42Pjac1PC5t4WTOPikfrqJ9CZ
	 RNQID7OYkTVprnIAg9GQhMSIo3ke+JPTXZ0S36n3yhACRwe4AecAEDhGbzGdfvRq+w5kg
	 9PPIHch31J6kGlMw31VWT42s0XhKvsezKZDmtBGLYvCHYIJSIE/kejL3jA54nHuas3jd2
	 wr3h7dBaH0mzHebXFzEQ6gSdsw6vi6p7HDGiCV3+r3mLYPn+ePAnkcI23B/hgzann7Tn/
	 94jiy9P3wRI/r5nt02c0zck7Ye+3V1LWz8T3UbXuwcThNfnYU87WzWgFFTNCQ2R562w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gkf2QR1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944B5606A333;
	Wed, 16 Dec 2026 14:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gkf2QR1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46041F01565;
	Wed, 16 Dec 2026 14:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433085;
	bh=c7V2IG/SYRl7gi3cpiYycHI+BJ0NNMih107pWR8Je8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gkf2QR1L/dsVuoIeen7l7mlf8DXLeDmNVlnrd41xcP5htYblhOb5h9+tGwTClOwN+
	 6B4tcC9pVc2abibQZCzdTFxcmOt3KuVDXwykx58k7TAZv0JhIxd+UkRJEfxD+ciWKJ
	 MOwezsUld05JMQnL5ayQKwQ6csV9pzMS5o57MH0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0040/1124] s390/kdump: Write protect the crash kernel memory by its virtual address
Date: Wed, 16 Dec 2026 15:36:21 +0100
Message-ID: <20261216145343.695552663@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

[ Upstream commit a07bc01bec2337151166442b15047b8861c4b23e ]

crash_protect_pages() passes crashk_res.start to set_memory_ro() and
set_memory_rw(). That is a physical address. Since the identity mapping
may start above zero, it is not the address of the crash kernel memory
in the kernel page tables.

With CONFIG_RANDOMIZE_IDENTITY_BASE the page table walk finds no mapping
at that address and fails. The error is ignored, and the crash kernel
memory stays writable after "kexec -p" loads it.

Use the identity mapping address of the crash kernel memory.

Fixes: c98d2ecae08f ("s390/mm: Uncouple physical vs virtual address spaces")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/machine_kexec.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kernel/machine_kexec.c b/arch/s390/kernel/machine_kexec.c
index baeb3dcfc1c8b..20ea3018462fa 100644
--- a/arch/s390/kernel/machine_kexec.c
+++ b/arch/s390/kernel/machine_kexec.c
@@ -151,15 +151,16 @@ void crash_free_reserved_phys_range(unsigned long begin, unsigned long end)
 
 static void crash_protect_pages(int protect)
 {
-	unsigned long size;
+	unsigned long addr, size;
 
 	if (!crashk_res.end)
 		return;
+	addr = (unsigned long)__va(crashk_res.start);
 	size = resource_size(&crashk_res);
 	if (protect)
-		set_memory_ro(crashk_res.start, size >> PAGE_SHIFT);
+		set_memory_ro(addr, size >> PAGE_SHIFT);
 	else
-		set_memory_rw(crashk_res.start, size >> PAGE_SHIFT);
+		set_memory_rw(addr, size >> PAGE_SHIFT);
 }
 
 void arch_kexec_protect_crashkres(void)
-- 
2.53.0



