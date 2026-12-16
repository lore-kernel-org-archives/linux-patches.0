Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436909;
	b=dqQtXYMSqegGfBAsLrpfAg3KaBlCCcUJC6/mtEhtvysNPYi0htu7D7DMDlwuHw8AaOfZ
	 +puPTvIByfNahMkdo+rWWHZPqUiTlQ068LJlGyHte9VvQuV9Hoyx6svU3ANNSn6UKRyIk
	 ViLOTXkLGdqHV8eIO5w418Zfzy77z7bRaypvwpqC75XBWuUD8VmV0SENwmI/cMd8COc/O
	 Exz7Qa3Vhybt784em6Ub0ZlCHHv/G7PT1f97O+dXidPufsg5Oh7ZoGOP8c05ibrVloI0y
	 uy98/sugJEe61HYffK+az1KQqobH58tf1MwTv4qnV4UsixClfBOpWbDFnBxkIwFztMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ZchRC/P7txnoEB395kSXYsCObxN98Gl9AxJDuS6WJc=;
	b=xvFEmBWMydJ1ts1yqk5OQ55lDzHPWRce1khQDRZFCTN5CtYUCWtwzzwU9z6jpK1wZ4/R
	 Sx271HQPFCa6M6g9prWineV1gczjvIS5hPPbbLwV5jHWZyH5wqhw4uoRJfVTlcUeUz7Ei
	 a9p4L86+AA7j6teVRMKmeX+6J3NbnT8kpEW0n8OKYbJFp431Gg1+iFQGh2rAoilc6bSOW
	 C4LrhaFqQAIu2Yffpk7q8onIXWoxIDzUs7pcYFhv/Dd4fbXh67ibUaKh+feB/AXRiBRpL
	 v/MWQ0UU1OmteAeopxffPYl0dRsVWwndGrXOe3sNVh1qEVcOOhgmiMcudXqEz6m5R/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuaPS7LX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22A3606A32D;
	Wed, 16 Dec 2026 16:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuaPS7LX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B281F01562;
	Wed, 16 Dec 2026 16:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436909;
	bh=7ZchRC/P7txnoEB395kSXYsCObxN98Gl9AxJDuS6WJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BuaPS7LXssCKuE+QeLbnlmSM5oiwKC3k7fVs+ZDFUMr5wgYsBygU2yDzHTp36mD4g
	 neyqfN0FE/taUDqlLK9+xM2YoS6Vtu0DifU/IB+78hgk1oP1cNVkmfI9z2b8oKYuV1
	 M/Q4+/h9ZUGntKhukI2pr4j0WZtfDX6owY2uhH5U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 063/986] s390/kdump: Write protect the crash kernel memory by its virtual address
Date: Wed, 16 Dec 2026 15:38:42 +0100
Message-ID: <20261216145331.122209046@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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



