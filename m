Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440596;
	b=0DfYi/3hvpKBDFXB0oAFJB1SFF9ORvnA4PiwxQyLYLkX/cHxcYVwi6YtK+TGEt1p+C1O
	 HDIIQ6IfHN/StuY+GAupyc4WNZ+ceQZLGZXH09o4jnGrM9+IUCF/FNbGuQ5lkE2+akQHk
	 6LOpBWUY76Xwp5rqCgVnIHVtUqxOx5A+U6Ngcfbv/LxoPB2SCiqS4TquH1u8KgjWrOWNq
	 FVMxkfzF8VL0bdozUoCqBnbXUW4gZRNwmee1GjGfp5vIapvgqYUEm1H1PCDhUX0DpArum
	 jz8czqwsD/CLXTkcRiuE1Sl/ktP9k9kE/3x4hP7DwXRZKXavkQvR85qb7IqBk/lQ7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GKhYtBC3Kbv1ZsFoK1jeWM1AeJK2FRndaSAi3QE595E=;
	b=GNYmPjEXe13wou24LPz7b1kHEtuK8PdOLnIVefgBSvzgyoUTNSgAFtdHb3iyjdK863VY
	 BgzKFlrVnIkuo3XGzTyUGLYtvJhEnSonuMkgyKrne5d15OSlOkSyJcvEoq/OUxgWmQBIJ
	 k6KLk6XBJJxXboln/CtxnBL6w6kuoWWwUDstcd+Mls/GRv+R0Cpzrwt3RaiXfL4aiwyct
	 9g9wlOSVBX/tfQFgqa5O/TgrB/a6nAXvABhXPSM8af+Ke0gaFypo7a1KqZV86JYhTIeew
	 y3hmSlrlRsMsa8wFwvVmgD2ORORt1/0D7nGwHq8nlUVnqhpxDuHIVT9dsxxUKOjuu+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FN4+eZR8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973EC606A320;
	Wed, 16 Dec 2026 17:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FN4+eZR8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4441F00936;
	Wed, 16 Dec 2026 17:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440596;
	bh=GKhYtBC3Kbv1ZsFoK1jeWM1AeJK2FRndaSAi3QE595E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FN4+eZR8DssUgqo7u6LCPmOTOEuiWR2VTdL6CQQdMtiZlQswrtvr7cXuMbWtXewmI
	 6ty0lzP4irmjglYIJXDYW5EV+fOZBJOU6OrVPqpZqlfKWRpIb29qoJmHRjAvdcg+mJ
	 tHGLvBFqYto9/hhq/OAGBNple8hBycYNTRCvQxaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 098/747] s390/kdump: Write protect the crash kernel memory by its virtual address
Date: Wed, 16 Dec 2026 15:42:48 +0100
Message-ID: <20261216145308.318436462@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 8f681ccfb83a1..cb11c6f6a0280 100644
--- a/arch/s390/kernel/machine_kexec.c
+++ b/arch/s390/kernel/machine_kexec.c
@@ -149,15 +149,16 @@ void crash_free_reserved_phys_range(unsigned long begin, unsigned long end)
 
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



