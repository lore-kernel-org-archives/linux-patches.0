Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386725;
	b=aSlHhreE49j0v0wIAllt03RWT967Ii8bgNatZJYZ4iXjAqxAJ+gUnwf04JVeKaHG+lcQ
	 +YeLpq0YoySDPcjbvXXmcVz9dRtxZ7girLanMIwegy9cMyYE1Rie2zGhPJxLLMU0l/yJc
	 dmJ/X5Ha5eSMWcmNEViDvVQf1fefFySDpt6mneMIfHunZfLta265kPODQR21x1wT5CAZ+
	 W7WjbHWoNs53brY6faIpJFOgdlWutHDlAFE6pXYP6Ej8b9zRdwaW0vvzZnd8aqmUUZDjr
	 ooRiB02xW4ZZBmm4iKociZzFTYhJ6e7EwTqI0iywH01CvQYcc0KF1SZ8JHmQJTAw4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yCbVRz5xkb6bArZEeA3xB3pr6Ym0sAqmz5WqsVOtxnE=;
	b=TUQnvoWe5YA+0nRjreRFH29OeZKoWuMvlGX6qA5jDMeqbYJkNsg6gUmeM0aMbZzZwgI0
	 lr4Y3kuFFN4wlAE+xu0rbGB79tfqUBhpUNTDvRrR0k7jU7CpvexIRUflBaeMfvZXtJd4M
	 9wVEKP7NHdROEcQsxEfnCdXLKJj84i61l5cNBmjaDNyixJilUchzLI31+UDOzeVV+AIEi
	 mDHyFpPkbWk+VdMx+uyFLp11CghtpfF1390dO5lza7hI5WQalsTPSIV+ztdQlIbdxDHjc
	 pBYFjlWIZFrJtkhSsf8pqQWJKsRhbCkp+4/QpTt4WBUpfTWdGZMnxlTNaC/fmep5cnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVA3BRG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85489606A322;
	Fri,  4 Dec 2026 12:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVA3BRG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73361F000C2;
	Fri,  4 Dec 2026 12:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386725;
	bh=yCbVRz5xkb6bArZEeA3xB3pr6Ym0sAqmz5WqsVOtxnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XVA3BRG0bJbB+HIvkADvySZ7rldhJh++bI6rlQ9fClLLPlKL5NLK/YSBBKuO411Nm
	 URBZ2WoVq3xDYTBnIpbjf2mTK4DSuIiCEnzA8M91U0HSnrgTonSHtNIQhmy8yEU14m
	 Dz7QFJ+H1Qwz572IHbJvH/QfPDIOveIChScLFnyg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1070/1167] PPC32: Fix hard_irq_disable to follow tracing and lockdep state
Date: Fri,  4 Dec 2026 19:08:17 +0900
Message-ID: <20261204100730.068536212@linuxfoundation.org>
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

From: Shrikanth Hegde <sshegde@linux.ibm.com>

commit 2672bdcc7857073722c4772831a24b14832ee88a upstream.

On PPC32, the code for hard_irq_disable has diverged and it doesn't
do lockdep/tracing anymore, leading to use of both local_irq_disable
and hard_irq_disable on PPC32 to overcome those.

That is un-necessary, instead simply calling local_irq_disable is
enough. It disables EE bit and does lockdep tracking.

Subsequent patch uses this API in KVM code to avoid the warnings.
Wider use of it is possible, but it will be taken subsequently.

Cc: stable@vger.kernel.org # v7.2+
Suggested-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Reviewed-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261118051419.783878-2-sshegde@linux.ibm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/include/asm/hw_irq.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/powerpc/include/asm/hw_irq.h
+++ b/arch/powerpc/include/asm/hw_irq.h
@@ -464,7 +464,7 @@ static inline bool arch_irqs_disabled(vo
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
 
-#define hard_irq_disable()		arch_local_irq_disable()
+#define hard_irq_disable()		local_irq_disable()
 
 static inline bool arch_irq_disabled_regs(struct pt_regs *regs)
 {


