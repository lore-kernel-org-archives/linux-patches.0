Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385536;
	b=iT2IhyooRQVdoMVgehoP0ijxB4Z5qtmpO9YHZQmGSIBI7rKPfUQ1pb+GpgYZMs6lnUQI
	 iYMkbncKHLjUY+fx38g4pfL6NGBmbG0/poSVPzUk2ZWTO81nb9/cOqjUEBwwvxY2Bm63k
	 A1Oc04BXRgTyMkrI+CNvbErmiPzO35C9aAMe4nWkzz1eH7oIoH8sOzAdxugZQC1vsaWeV
	 R+gSO0Jo+eeL/rQawRc+gfsNdBw8iUDiv0jG000naaWDf1K1N1wn7AqKb3e/k56lyWLiA
	 Nj9KNUiNsNWND+PDuyScRKv+rEtajVrTmXSU43yFb43lNC2Fm22TvPsoEsoC7trM+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=56WWOAlzCWMh08xbH3fF20U7VA5zJKfG2lbKdMBFs50=;
	b=PaUrELPhnn7wEhsDkc403SeERaRF6CHX9vWD8xHrtB2i/6Q2sOfNQWgpH1VEZ9gKPkLL
	 g/3YoVWhoRKVY/j0GdlY2p88rIbprImw1EolPzq1poKLWIqpDALcfVIK9pk3K9cTbF0ze
	 PHC9hCCgl9jFw25wIpzC17DZavFpEO7NiVXzxcG5leHUzF2pTcFTjykOKBP7dN3NSgUwB
	 AvDTEeodAHatWAXte2Rc6wRWVM3AAJ7cS3v3xCQ+BF/6MNB0Vap8AJd1gQvyCdm37+roM
	 4y86jpDIFl8j8IPyQrzMGDkWZ3ZAYD/aOB0Q2zkb47FYfg8b2JllgavBar34d4qkObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VLVivbgq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1A4606A322;
	Fri,  4 Dec 2026 11:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VLVivbgq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A1D1F000C2;
	Fri,  4 Dec 2026 11:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385535;
	bh=56WWOAlzCWMh08xbH3fF20U7VA5zJKfG2lbKdMBFs50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VLVivbgqSa7JPVnUPlkpxsoNUmD7QPZRHolbHn75y7D3cT/upd/Krin4Qsglfa7Ft
	 x3PN1946sXa+ocMWRMCpFMtFivd8PnVJHUe4ddqG/+MbXOkzNpW26WkSdVc6TIhcrC
	 kX29Li+J7rp3SDJJZ13mR1M40hg/Q3/+9lATGmDw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyoung Chung <jjy600901@snu.ac.kr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@kernel.org>,
	Linus Torvalds <torvalds@linuxfoundation.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.6 0551/1167] x86/mm: Ensure write visibility during LDT installation
Date: Fri,  4 Dec 2026 18:59:38 +0900
Message-ID: <20261204100716.407955460@linuxfoundation.org>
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

From: Dave Hansen <dave.hansen@linux.intel.com>

commit 0dc2a4dac3d04e9e4479aeb0b46172feab1cca0a upstream.

During LDT installation, the intent is to overwrite the old per-mm
LDT value, then send an IPI to the mm user CPUs to have each load
the new value.

But there is an ordering problem: a new mm user CPU sets itself in
mm_cpumask() and then reads mm->context.ldt. The LDT-installing CPU
writes mm->context.ldt and then reads mm_cpumask(). But, there is
nothing which orders the LDT installation side actions. The CPU
can read mm_cpumask() before its write becomes visible.

Ensure that new mm user CPUs see the new mm->context.ldt. Make
mm->context.ldt visible before reading mm_cpumask().

Also convert the smp_store_release() over to a WRITE_ONCE().
smp_store_release() has an internal barrier which is weaker than
the new smp_mb(). Avoid an extra barrier by converting it to
WRITE_ONCE().

Also refresh/correct misleading comments. READ/WRITE_ONCE() do not
"synchronize" anything themselves.

Reported-by: Jaeyoung Chung <jjy600901@snu.ac.kr>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Tested-by: Jaeyoung Chung <jjy600901@snu.ac.kr>
Acked-by: Linus Torvalds <torvalds@linuxfoundation.org>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kernel/ldt.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/arch/x86/kernel/ldt.c
+++ b/arch/x86/kernel/ldt.c
@@ -43,7 +43,7 @@ void load_mm_ldt(struct mm_struct *mm)
 {
 	struct ldt_struct *ldt;
 
-	/* READ_ONCE synchronizes with smp_store_release */
+	/* Pairs with WRITE_ONCE() in install_ldt() */
 	ldt = READ_ONCE(mm->context.ldt);
 
 	/*
@@ -422,8 +422,14 @@ static void install_ldt(struct mm_struct
 {
 	mutex_lock(&mm->context.lock);
 
-	/* Synchronizes with READ_ONCE in load_mm_ldt. */
-	smp_store_release(&mm->context.ldt, ldt);
+	/*
+	 * Ensure that new mm user CPUs either see the new LDT value
+	 * or get an IPI. Make the store visible before reading
+	 * mm_cpumask(). New mm users make their mm_cpumask() writes
+	 * visible before reading mm->context.ldt.
+	 */
+	WRITE_ONCE(mm->context.ldt, ldt);
+	smp_mb();
 
 	/* Activate the LDT for all CPUs using currents mm. */
 	on_each_cpu_mask(mm_cpumask(mm), flush_ldt, mm, true);


